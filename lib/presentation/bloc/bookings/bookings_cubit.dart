import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/datasources/local_storage_service.dart';
import 'bookings_state.dart';

class BookingsCubit extends Cubit<BookingsState> {
  final LocalStorageService _storage;

  BookingsCubit(this._storage) : super(const BookingsState()) {
    _loadBookings();
  }

  Future<void> _loadBookings() async {
    emit(state.copyWith(isLoading: true));
    final bookings = await _storage.getBookings();
    emit(BookingsState(bookingIds: bookings, isLoading: false));
  }

  Future<void> toggleBooking(String propertyId) async {
    if (state.isBooked(propertyId)) {
      await _removeBooking(propertyId);
    } else {
      await _addBooking(propertyId);
    }
  }

  Future<void> addBooking(String propertyId) async {
    if (!state.isBooked(propertyId)) {
       await _addBooking(propertyId);
    }
  }

  Future<void> _addBooking(String propertyId) async {
    final updatedBookings = List<String>.from(state.bookingIds)
      ..add(propertyId);
    emit(state.copyWith(bookingIds: updatedBookings));
    await _storage.addBooking(propertyId);
  }

  Future<void> _removeBooking(String propertyId) async {
    final updatedBookings = List<String>.from(state.bookingIds)
      ..remove(propertyId);
    emit(state.copyWith(bookingIds: updatedBookings));
    await _storage.removeBooking(propertyId);
  }
}
