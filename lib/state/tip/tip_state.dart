part of 'tip_bloc.dart';

class TipState extends Equatable {
  final String? scannedUserKeycloakId;
  final int? forceReload;
  late final DataObject<User?> scannedUser;
  final bool isSubmitting;
  final double rating;
  final double tipAmount;
  late final TextEditingController reviewController;
  late final PagingController<int, Tip> serviceProviderTipPagingController;
  late final PagingController<int, Tip> tipperTipPagingController;

  TipState({
    this.scannedUserKeycloakId,
    this.forceReload,
    DataObject<User?>? scannedUser,
    this.isSubmitting = false,
    this.rating = 0,
    this.tipAmount = 10,
    TextEditingController? reviewController,
    PagingController<int, Tip>? serviceProviderTipPagingController,
    PagingController<int, Tip>? tipperTipPagingController,
  }) {
    this.scannedUser = scannedUser ?? DataObject<User?>(null);
    this.reviewController = reviewController ?? TextEditingController();
    this.serviceProviderTipPagingController = serviceProviderTipPagingController ?? PagingController(firstPageKey: 1);
    this.tipperTipPagingController = tipperTipPagingController ?? PagingController(firstPageKey: 1);
  }

  TipState copyWith({
    String? scannedUserKeycloakId,
    int? forceReload,
    DataObject<User?>? scannedUser,
    bool? isSubmitting,
    double? rating,
    double? tipAmount,
    TextEditingController? reviewController,
    PagingController<int, Tip>? serviceProviderTipPagingController,
    PagingController<int, Tip>? tipperTipPagingController,
  }) =>
      TipState(
        scannedUserKeycloakId: scannedUserKeycloakId ?? this.scannedUserKeycloakId,
        forceReload: forceReload ?? this.forceReload,
        scannedUser: scannedUser ?? this.scannedUser,
        isSubmitting: isSubmitting ?? this.isSubmitting,
        rating: rating ?? this.rating,
        tipAmount: tipAmount ?? this.tipAmount,
        reviewController: reviewController ?? this.reviewController,
        serviceProviderTipPagingController: serviceProviderTipPagingController ?? this.serviceProviderTipPagingController,
        tipperTipPagingController: tipperTipPagingController ?? this.tipperTipPagingController,
      );

  @override
  List get props => [scannedUserKeycloakId, forceReload, scannedUser, isSubmitting, rating, tipAmount, reviewController, serviceProviderTipPagingController, tipperTipPagingController];
}
