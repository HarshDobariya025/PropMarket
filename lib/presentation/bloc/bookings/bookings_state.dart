import 'package:equatable/equatable.dart';

class BookingsState extends Equatable {
  final List<String> bookingIds;
  final bool isLoading;

  const BookingsState({
    this.bookingIds = const [],
    this.isLoading = false,
  });

  bool isBooked(String propertyId) => bookingIds.contains(propertyId);

  BookingsState copyWith({
    List<String>? bookingIds,
    bool? isLoading,
  }) {
    return BookingsState(
      bookingIds: bookingIds ?? this.bookingIds,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [bookingIds, isLoading];
}
