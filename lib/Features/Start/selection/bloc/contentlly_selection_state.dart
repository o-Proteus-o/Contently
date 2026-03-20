import 'package:contently/Features/Start/selection/Widgets/selection_model.dart';
import 'package:equatable/equatable.dart';

// part of 'content_type_bloc.dart';
abstract class ContentTypeState extends Equatable {
  const ContentTypeState();

  @override
  List<Object?> get props => [];
}

class ContentTypeInitial extends ContentTypeState {}

class ContentTypeLoaded extends ContentTypeState {
  final List<ContentType> types;
  const ContentTypeLoaded(this.types);

  @override
  List<Object?> get props => [types];
}
