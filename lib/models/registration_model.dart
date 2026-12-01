class RegistrationModel {
  final String message;
  final bool status;
  final Map? data;

  RegistrationModel({
    required this.message,
    required this.status,
    required this.data,
  });

  factory RegistrationModel.fromJson(Map<String, dynamic> json) {
    return RegistrationModel(
      message: json["message"],
      status: json["status"],
      data: json["data"],
    );
  }
}
