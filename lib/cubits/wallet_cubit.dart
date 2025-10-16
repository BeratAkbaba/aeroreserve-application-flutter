import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/wallet.dart';
import '../services/wallet_service.dart';

abstract class WalletState {}

class WalletInitial extends WalletState {}

class WalletLoading extends WalletState {}

class WalletLoaded extends WalletState {
  final Wallet wallet;
  WalletLoaded(this.wallet);
}

class WalletError extends WalletState {
  final String message;
  WalletError(this.message);
}

class WalletCubit extends Cubit<WalletState> {
  final WalletService _walletService;

  WalletCubit(this._walletService) : super(WalletInitial());

  Future<void> loadWallet(String userId) async {
    try {
      emit(WalletLoading());
      final wallet = await _walletService.getWallet(userId);
      emit(WalletLoaded(wallet));
    } catch (e) {
      emit(WalletError(e.toString()));
    }
  }

  void reset() {
    emit(WalletInitial());
  }
}
