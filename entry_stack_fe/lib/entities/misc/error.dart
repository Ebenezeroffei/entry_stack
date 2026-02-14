class CustomError {
  final int statusCode;
  final Map<String, dynamic> errors;

  CustomError(this.statusCode, this.errors);

  factory CustomError.fromJson(dynamic data) {
    return CustomError(data['status_code'], data['errors']);
  }
}
