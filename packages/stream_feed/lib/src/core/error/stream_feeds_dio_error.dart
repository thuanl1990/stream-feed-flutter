import 'package:dio/dio.dart';
import 'package:stream_feed/src/core/error/stream_feeds_error.dart';

/// Error class specific to StreamFeed and Dio
class StreamFeedsDioError extends DioException {
  /// Initialize a stream feed dio error
  StreamFeedsDioError({
    required this.error,
    required RequestOptions requestOptions,
    Response? response,
    DioExceptionType type = DioExceptionType.unknown,
    Object? message,
  }) : super(
          requestOptions: requestOptions,
          response: response,
          type: type,
          message: message?.toString(),
        );

  @override
  final StreamFeedsNetworkError error;
}
