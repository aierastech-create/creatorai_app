class AuthResponseModel {
  final String status;
  final String accessToken;
  final String tokenType;

  AuthResponseModel({
    required this.status,
    required this.accessToken,
    required this.tokenType,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      status: json['status'] ?? '',
      accessToken: json['access_token'] ?? '',
      tokenType: json['token_type'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'access_token': accessToken,
      'token_type': tokenType,
    };
  }
}
