class Constants {

  Constants.name();

  //current user key stored in flutter secure storage
  static const String currentUserKey = 'current_user';
  static const String BASE_URL = String.fromEnvironment(
    'API_URL',
    defaultValue: 'http://localhost:8080/v1',
  );
}