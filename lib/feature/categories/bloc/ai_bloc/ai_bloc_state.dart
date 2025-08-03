import 'package:equatable/equatable.dart';

abstract class AiBlocState extends Equatable {
  const AiBlocState();

  @override
  List<Object?> get props => [];
}

class AiBlocInitial extends AiBlocState {}

class AiLoadingState extends AiBlocState {}

class AiVaseLoadingState extends AiBlocState {}

abstract class AiSuccessStateBase extends AiBlocState {
  final String imageUrl;
  const AiSuccessStateBase({required this.imageUrl});

  @override
  List<Object?> get props => [imageUrl];
}

class AiSuccessState extends AiSuccessStateBase {
  const AiSuccessState({required super.imageUrl});
}

class AiVaseSuccessState extends AiSuccessStateBase {
  const AiVaseSuccessState({required super.imageUrl});
}

abstract class AiErrorStateBase extends AiBlocState {
  final String message;
  const AiErrorStateBase({required this.message});

  @override
  List<Object?> get props => [message];
}

class AiErrorState extends AiErrorStateBase {
  const AiErrorState({required super.message});
}

class AiVaseErrorState extends AiErrorStateBase {
  const AiVaseErrorState({required super.message});
}

class DownLoadImageSate extends AiBlocState {}
