part of 'home_bloc.dart';

class HomeState extends Equatable {
  final bool loading;
  final String? error;

  final List<SystemEntity> systems;
  final List<StageEntity> stages;
  final List<ClassroomEntity> classrooms;
  final List<TermEntity> terms;
  final List<PathEntity> paths;

  final SystemEntity? selectedSystem;
  final StageEntity? selectedStage;
  final ClassroomEntity? selectedClassroom;
  final TermEntity? selectedTerm;
  final PathEntity? selectedPath;

  const HomeState({
    this.loading = false,
    this.error,
    this.systems = const [],
    this.stages = const [],
    this.classrooms = const [],
    this.terms = const [],
    this.paths = const [],
    this.selectedSystem,
    this.selectedStage,
    this.selectedClassroom,
    this.selectedTerm,
    this.selectedPath,
  });

  HomeState copyWith({
    bool? loading,
    String? error,
    List<SystemEntity>? systems,
    List<StageEntity>? stages,
    List<ClassroomEntity>? classrooms,
    List<TermEntity>? terms,
    List<PathEntity>? paths,
    SystemEntity? selectedSystem,
    StageEntity? selectedStage,
    ClassroomEntity? selectedClassroom,
    TermEntity? selectedTerm,
    PathEntity? selectedPath,
  }) {
    return HomeState(
      loading: loading ?? this.loading,
      error: error,
      systems: systems ?? this.systems,
      stages: stages ?? this.stages,
      classrooms: classrooms ?? this.classrooms,
      terms: terms ?? this.terms,
      paths: paths ?? this.paths,
      selectedSystem: selectedSystem ?? this.selectedSystem,
      selectedStage: selectedStage ?? this.selectedStage,
      selectedClassroom: selectedClassroom ?? this.selectedClassroom,
      selectedTerm: selectedTerm ?? this.selectedTerm,
      selectedPath: selectedPath ?? this.selectedPath,
    );
  }

  @override
  List<Object?> get props => [
    loading,
    error,
    systems,
    stages,
    classrooms,
    terms,
    paths,
    selectedSystem,
    selectedStage,
    selectedClassroom,
    selectedTerm,
    selectedPath,
  ];
}
