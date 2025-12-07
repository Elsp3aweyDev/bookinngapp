part of 'booking_cubit.dart';

abstract class NewsBookingState {}

class GetBookingInitial extends NewsBookingState {}

class GetBookingLoading extends NewsBookingState {}

class GetBookingSuccess extends NewsBookingState {
  final List<BookingModel> bookingList;
  GetBookingSuccess(this.bookingList);
}

class GetBookingFailure extends NewsBookingState {
  final String errMessage;
  GetBookingFailure(this.errMessage);
}
class BookingMoreLoading extends NewsBookingState {
  final List<BookingModel> oldData;
  BookingMoreLoading(this.oldData);
}