import 'package:bloc/bloc.dart';
import 'package:bookingapp/core/services/get_booking_service.dart';
import 'package:bookingapp/features/presentation/home/models/booking_model.dart';

part 'booking_state.dart';

class BookingCubit extends Cubit<NewsBookingState> {
  final GetBookingService getBookingService;

  BookingCubit(this.getBookingService) : super(GetBookingInitial());

  /// تحميل جميع الحجوزات
  Future<void> loadBookings() async {
    emit(GetBookingLoading());

    try {
      final List<BookingModel> data = await getBookingService.getBookingDef();
      emit(GetBookingSuccess(data));
    } catch (e) {
      emit(GetBookingFailure(_formatError(e)));
    }
  }

  /// إعادة تحميل البيانات (مثلاً عند السحب لتحديث الصفحة)
  Future<void> refresh() async {
    try {
      final List<BookingModel> data = await getBookingService.getBookingDef();
      emit(GetBookingSuccess(data));
    } catch (e) {
      emit(GetBookingFailure(_formatError(e)));
    }
  }

  /// تنسيق الخطأ ليظهر بشكل مناسب
  String _formatError(e) {
    return "حدث خطأ أثناء تحميل البيانات: $e";
  }
}
