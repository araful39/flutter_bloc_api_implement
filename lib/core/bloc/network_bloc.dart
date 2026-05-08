import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import '../network/network_info.dart';

// Events
abstract class NetworkEvent extends Equatable {
  const NetworkEvent();
  @override
  List<Object?> get props => [];
}

class NetworkObserve extends NetworkEvent {}

class NetworkNotify extends NetworkEvent {
  final bool isConnected;
  const NetworkNotify({required this.isConnected});
  @override
  List<Object?> get props => [isConnected];
}

// States
abstract class NetworkState extends Equatable {
  const NetworkState();
  @override
  List<Object?> get props => [];
}

class NetworkInitial extends NetworkState {}

class NetworkSuccess extends NetworkState {}

class NetworkFailure extends NetworkState {}

// Bloc
class NetworkBloc extends Bloc<NetworkEvent, NetworkState> {
  final NetworkInfo networkInfo;
  StreamSubscription? _subscription;

  NetworkBloc({required this.networkInfo}) : super(NetworkInitial()) {
    on<NetworkObserve>(_onObserve);
    on<NetworkNotify>(_onNotify);
  }

  void _onObserve(NetworkObserve event, Emitter<NetworkState> emit) {
    _subscription?.cancel();
    _subscription = networkInfo.onStatusChange.listen((status) {
      if (status == InternetStatus.connected) {
        add(const NetworkNotify(isConnected: true));
      } else {
        add(const NetworkNotify(isConnected: false));
      }
    });
  }

  void _onNotify(NetworkNotify event, Emitter<NetworkState> emit) {
    if (event.isConnected) {
      emit(NetworkSuccess());
    } else {
      emit(NetworkFailure());
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
