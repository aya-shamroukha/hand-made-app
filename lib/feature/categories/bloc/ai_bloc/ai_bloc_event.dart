import 'package:hand_made_app/core/domin/model/ai_model/ai_model.dart';

class AiBlocEvent {}

class AiEventSuccess extends AiBlocEvent {
  final AiModel aiModel;

  AiEventSuccess({required this.aiModel});
}

class AIVaseEventSuccess extends AiBlocEvent {
  final VaseTableModel vaseModel;

  AIVaseEventSuccess({required this.vaseModel});
}

class DownloadImageEvent extends AiBlocEvent {
  // final String craftImageUrl;
  // DownloadImageEvent({required this.craftImageUrl});
}

class AiEventInitial extends AiBlocEvent {}