/// Tuya's data centers. The cloud project must sit in the same one as the
/// Smart Life account, or the account's devices are not visible.
enum TuyaRegion {
  centralEurope('eu', 'https://openapi.tuyaeu.com'),
  westernEurope('we', 'https://openapi-weaz.tuyaeu.com'),
  westernAmerica('us', 'https://openapi.tuyaus.com'),
  easternAmerica('ue', 'https://openapi-ueaz.tuyaus.com'),
  india('in', 'https://openapi.tuyain.com'),
  singapore('sg', 'https://openapi-sg.iotbing.com'),
  china('cn', 'https://openapi.tuyacn.com')
  ;

  final String code;
  final String baseUrl;

  const TuyaRegion(this.code, this.baseUrl);

  static TuyaRegion fromBaseUrl(String url) =>
      values.firstWhere((r) => r.baseUrl == url, orElse: () => centralEurope);
}
