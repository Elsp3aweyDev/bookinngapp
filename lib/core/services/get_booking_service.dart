import 'package:bookingapp/features/presentation/home/models/booking_model.dart';
import 'package:dio/dio.dart';

class GetBookingService {
  final Dio dio;
  GetBookingService(this.dio);
  Future<List<BookingModel>> getBookingDef({
    int page = 1,
    int limit = 10,
  }) async {
    try {
      Response response = await dio.get(
        "http://10.0.2.2:3000/main",
        // Pagnation
        queryParameters: {"page": page, "limit": limit},
      );
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> articles = jsonData["articles"];
      print(articles);
      List<BookingModel> bookingList = [];
      for (var booking in articles) {
        BookingModel bookingModel = BookingModel.fromjson(booking);
        // print(bookingModel.price);
        bookingList.add(bookingModel);
      }
      // print(bookingList);
      return bookingList;
    } catch (e) {
      return [];
    }
  }
}
