// part of 'content_type_bloc.dart';

import 'package:contently/Features/Start/selection/Widgets/selection_model.dart';
import 'package:equatable/equatable.dart';

abstract class ContentTypeEvent extends Equatable {
  const ContentTypeEvent();

  @override
  List<Object?> get props => [];
}

class LoadContentTypes extends ContentTypeEvent {}

class ToggleContentTypeSelection extends ContentTypeEvent {
  final ContentType type;
  const ToggleContentTypeSelection(this.type);

  @override
  List<Object?> get props => [type];
}
