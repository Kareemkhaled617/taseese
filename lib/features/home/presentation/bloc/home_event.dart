part of 'home_bloc.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();
  @override
  List<Object?> get props => [];
}

class LoadSystems extends HomeEvent {}

class SelectSystem extends HomeEvent {
  final SystemEntity system;
  const SelectSystem(this.system);
  @override
  List<Object?> get props => [system];
}

class SelectStage extends HomeEvent {
  final StageEntity stage;
  const SelectStage(this.stage);
  @override
  List<Object?> get props => [stage];
}

class SelectClassroom extends HomeEvent {
  final ClassroomEntity classroom;
  const SelectClassroom(this.classroom);
  @override
  List<Object?> get props => [classroom];
}

class SelectTerm extends HomeEvent {
  final TermEntity term;
  final int classroomId;
  const SelectTerm(this.term, this.classroomId);
  @override
  List<Object?> get props => [term, classroomId];
}

class SelectPath extends HomeEvent {
  final PathEntity path;
  const SelectPath(this.path);
  @override
  List<Object?> get props => [path];
}

class StepBack extends HomeEvent {}
