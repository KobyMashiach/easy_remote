/// Where a username + password sign-in ended up.
sealed class SignInResult {
  const SignInResult();
}

/// Signed in: a long-lived token was created and the server connected.
class SignInSucceeded extends SignInResult {
  const SignInSucceeded();
}

/// The account has two-factor authentication: the code from the
/// authenticator app is needed to finish.
class SignInNeedsCode extends SignInResult {
  final String flowId;

  const SignInNeedsCode(this.flowId);
}
