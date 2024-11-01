part of 'tip_bloc.dart';

class TipState extends Equatable {
  final String? scannedUserKeycloakId;
  final int? forceReload;
  late final DataObject<User?> scannedUser;
  final bool isSubmitting;
  final double rating;
  final double tipAmount;
  late final TextEditingController reviewController; 

  TipState({this.scannedUserKeycloakId, this.forceReload, DataObject<User?>? scannedUser, this.isSubmitting = false, this.rating = 0, this.tipAmount = 10, TextEditingController? reviewController}) {
    this.scannedUser = scannedUser ?? DataObject<User?>(null);
    this.reviewController = reviewController ?? TextEditingController();
  }

  TipState copyWith({String? scannedUserKeycloakId, int? forceReload, DataObject<User?>? scannedUser, bool? isSubmitting, double? rating, double? tipAmount, TextEditingController? reviewController}) => TipState(
        scannedUserKeycloakId: scannedUserKeycloakId ?? this.scannedUserKeycloakId,
        forceReload: forceReload ?? this.forceReload,
        scannedUser: scannedUser ?? this.scannedUser,
        isSubmitting: isSubmitting ?? this.isSubmitting,
        rating: rating ?? this.rating,
        tipAmount: tipAmount ?? this.tipAmount,
        reviewController: reviewController ?? this.reviewController,
      );

  @override
  List get props => [scannedUserKeycloakId, forceReload, scannedUser, isSubmitting, rating, tipAmount, reviewController];
}
