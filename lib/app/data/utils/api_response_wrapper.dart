class ApiResponse<T> {
  final T? data;
  final String? error;
  final int? code;

  ApiResponse.success(this.data, {this.code}) : error = null;
  ApiResponse.failure(this.error, {this.code}) : data = null;

  bool get isSuccess => error == null;
}
