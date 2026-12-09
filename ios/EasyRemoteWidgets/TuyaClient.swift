import CryptoKit
import Foundation

// MARK: - Tuya cloud OpenAPI client (docs/home_widgets_contract.md, "er_backend = tuya")

enum TuyaError: Error {
  case notConfigured
  case unreachable
  case invalidResponse(Int)
  case api(code: Int, msg: String)
}

/// Signed requests to Tuya's cloud OpenAPI with the project keys from `er_tuya`. The project
/// token is cached in `er_tuya_token` (App Group) so the intents share it between runs.
final class TuyaClient {
  private let creds: TuyaCredentials
  private let session: URLSession

  static let tokenExpiredCodes: Set<Int> = [1010, 1011]

  init() throws {
    guard let creds = WidgetStore.tuyaCredentials() else { throw TuyaError.notConfigured }
    self.creds = creds
    let config = URLSessionConfiguration.ephemeral
    config.timeoutIntervalForRequest = 8
    config.timeoutIntervalForResource = 20
    config.waitsForConnectivity = false
    config.requestCachePolicy = .reloadIgnoringLocalCacheData
    session = URLSession(configuration: config)
  }

  // MARK: Signing (must match Dart `TuyaApi.sign` / `TuyaApi.pathWithQuery`)

  /// The path and its query, keys sorted, values unencoded: the form both sent and signed.
  static func pathWithQuery(_ path: String, _ query: [String: String]?) -> String {
    guard let query, !query.isEmpty else { return path }
    return path + "?" + query.keys.sorted().map { "\($0)=\(query[$0]!)" }.joined(separator: "&")
  }

  static func hex(_ bytes: some Sequence<UInt8>) -> String {
    bytes.map { String(format: "%02x", $0) }.joined()
  }

  /// Uppercase hex HMAC-SHA256(secret, accessId + accessToken + t + stringToSign), where
  /// stringToSign = METHOD \n sha256(body) \n \n url.
  static func sign(
    accessId: String, secret: String, accessToken: String, t: Int64, method: String,
    body: Data, url: String
  ) -> String {
    let bodyHash = hex(SHA256.hash(data: body))
    let stringToSign = "\(method)\n\(bodyHash)\n\n\(url)"
    let message = "\(accessId)\(accessToken)\(t)\(stringToSign)"
    let mac = HMAC<SHA256>.authenticationCode(
      for: Data(message.utf8), using: SymmetricKey(data: Data(secret.utf8)))
    return hex(mac).uppercased()
  }

  // MARK: Transport

  /// One signed request; returns `result` or throws `TuyaError.api` when `success` is false.
  private func send(
    _ method: String, _ path: String, query: [String: String]? = nil, body: Data? = nil,
    accessToken: String
  ) async throws -> Any? {
    let url = Self.pathWithQuery(path, query)
    guard let full = URL(string: creds.baseUrl + url) else { throw TuyaError.notConfigured }
    let payload = body ?? Data()
    let t = Int64((Date().timeIntervalSince1970 * 1000).rounded())
    var req = URLRequest(url: full, timeoutInterval: 8)
    req.httpMethod = method
    req.setValue(creds.accessId, forHTTPHeaderField: "client_id")
    req.setValue(
      Self.sign(
        accessId: creds.accessId, secret: creds.accessSecret, accessToken: accessToken, t: t,
        method: method, body: payload, url: url),
      forHTTPHeaderField: "sign")
    req.setValue("HMAC-SHA256", forHTTPHeaderField: "sign_method")
    req.setValue("\(t)", forHTTPHeaderField: "t")
    req.setValue(accessToken, forHTTPHeaderField: "access_token")
    req.setValue("en", forHTTPHeaderField: "lang")
    req.setValue("application/json", forHTTPHeaderField: "Content-Type")
    if !payload.isEmpty { req.httpBody = payload }

    let data: Data
    let response: URLResponse
    do {
      (data, response) = try await session.data(for: req)
    } catch {
      throw TuyaError.unreachable
    }
    let status = (response as? HTTPURLResponse)?.statusCode ?? -1
    guard let obj = (try? JSONSerialization.jsonObject(with: data)) as? [String: Any] else {
      throw TuyaError.invalidResponse(status)
    }
    guard obj["success"] as? Bool == true else {
      let code = (obj["code"] as? NSNumber)?.intValue ?? -1
      throw TuyaError.api(code: code, msg: "\(obj["msg"] ?? "")")
    }
    return obj["result"]
  }

  /// Signed request with the project token; on 1010/1011 drops the cache, refetches, retries once.
  @discardableResult
  func request(
    _ method: String, _ path: String, query: [String: String]? = nil, body: Data? = nil
  ) async throws -> Any? {
    let token = try await accessToken()
    do {
      return try await send(method, path, query: query, body: body, accessToken: token)
    } catch TuyaError.api(let code, _) where Self.tokenExpiredCodes.contains(code) {
      WidgetStore.clearTuyaToken()
      let fresh = try await accessToken()
      return try await send(method, path, query: query, body: body, accessToken: fresh)
    }
  }

  /// Cached token while more than 60 s remain, else `GET /v1.0/token?grant_type=1`.
  private func accessToken() async throws -> String {
    let now = Int64((Date().timeIntervalSince1970 * 1000).rounded())
    if let cached = WidgetStore.tuyaToken(), cached.expiresAtMs - now > 60_000 {
      return cached.accessToken
    }
    let result = try await send(
      "GET", "/v1.0/token", query: ["grant_type": "1"], accessToken: "")
    guard let obj = result as? [String: Any], let token = obj["access_token"] as? String,
      !token.isEmpty
    else { throw TuyaError.invalidResponse(200) }
    let expireSeconds = (obj["expire_time"] as? NSNumber)?.int64Value ?? 7200
    WidgetStore.setTuyaToken(
      TuyaToken(accessToken: token, expiresAtMs: now + expireSeconds * 1000))
    return token
  }

  private static func json(_ obj: Any) throws -> Data {
    try JSONSerialization.data(withJSONObject: obj, options: [.sortedKeys, .withoutEscapingSlashes])
  }

  // MARK: Actions

  /// `POST /v1.0/iot-03/devices/{id}/commands` body `{"commands":[{code, value}, …]}`.
  func sendCommands(deviceId: String, _ commands: [(code: String, value: Any)]) async throws {
    let body = try Self.json([
      "commands": commands.map { ["code": $0.code, "value": $0.value] }
    ])
    try await request(
      "POST", "/v1.0/iot-03/devices/\(HAClient.encodePath(deviceId))/commands", body: body)
  }

  /// `GET /v1.0/iot-03/devices/{id}/status` → `[code: value]`.
  func readStatus(deviceId: String) async throws -> [String: Any] {
    let result = try await request(
      "GET", "/v1.0/iot-03/devices/\(HAClient.encodePath(deviceId))/status")
    guard let list = result as? [[String: Any]] else { throw TuyaError.invalidResponse(200) }
    var out: [String: Any] = [:]
    for item in list {
      if let code = item["code"] as? String { out[code] = item["value"] ?? NSNull() }
    }
    return out
  }

  /// IR air conditioner power: `POST /v2.0/infrareds/{hub}/air-conditioners/{remote}/command`
  /// body `{"code":"power","value":1|0}` (one-way, no read-back).
  func sendIrPower(hubId: String, remoteId: String, on: Bool) async throws {
    let body = try Self.json(["code": "power", "value": on ? 1 : 0])
    try await request(
      "POST",
      "/v2.0/infrareds/\(HAClient.encodePath(hubId))/air-conditioners/\(HAClient.encodePath(remoteId))/command",
      body: body)
  }
}
