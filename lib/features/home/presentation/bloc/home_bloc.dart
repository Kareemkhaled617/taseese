import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/classroom_entity.dart';
import '../../domain/entities/path_entity.dart';
import '../../domain/entities/stage_entity.dart';
import '../../domain/entities/system_entity.dart';
import '../../domain/entities/term_entity.dart';
import '../../domain/usecases/get_classrooms.dart';
import '../../domain/usecases/get_paths.dart';
import '../../domain/usecases/get_stages.dart';
import '../../domain/usecases/get_systems.dart';
import '../../domain/usecases/get_terms.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetSystems getSystems;
  final GetStages getStages;
  final GetClassrooms getClassrooms;
  final GetTerms getTerms;
  final GetPaths getPaths;

  HomeBloc({
    required this.getSystems,
    required this.getStages,
    required this.getClassrooms,
    required this.getTerms,
    required this.getPaths,
  }) : super(const HomeState()) {
    on<LoadSystems>(_onLoadSystems);
    on<SelectSystem>(_onSelectSystem);
    on<SelectStage>(_onSelectStage);
    on<SelectClassroom>(_onSelectClassroom);
    on<SelectTerm>(_onSelectTerm);
    on<SelectPath>(_onSelectPath);
    on<StepBack>(_onStepBack);
  }

  Future<void> _onLoadSystems(
    LoadSystems event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(loading: true, error: null));
    final res = await getSystems();
    res.fold(
      (f) =>
          emit(state.copyWith(loading: false, error: "Failed to load systems")),
      (list) => emit(
        state.copyWith(
          loading: false,
          systems: list,
          selectedSystem: null,
          selectedStage: null,
          selectedClassroom: null,
          selectedTerm: null,
          selectedPath: null,
          stages: const [],
          classrooms: const [],
          terms: const [],
          paths: const [],
        ),
      ),
    );
  }

  Future<void> _onSelectSystem(
    SelectSystem event,
    Emitter<HomeState> emit,
  ) async {
    emit(
      state.copyWith(
        selectedSystem: event.system,
        selectedStage: null,
        selectedClassroom: null,
        selectedTerm: null,
        selectedPath: null,
        stages: const [],
        classrooms: const [],
        terms: const [],
        paths: const [],
        loading: true,
        error: null,
      ),
    );
    final res = await getStages(event.system.id);
    res.fold(
      (f) =>
          emit(state.copyWith(loading: false, error: "Failed to load stages")),
      (list) => emit(state.copyWith(loading: false, stages: list)),
    );
  }

  Future<void> _onSelectStage(
    SelectStage event,
    Emitter<HomeState> emit,
  ) async {
    emit(
      state.copyWith(
        selectedStage: event.stage,
        selectedClassroom: null,
        selectedTerm: null,
        selectedPath: null,
        classrooms: const [],
        terms: const [],
        paths: const [],
        loading: true,
        error: null,
      ),
    );
    final res = await getClassrooms(event.stage.id);
    res.fold(
      (f) => emit(
        state.copyWith(loading: false, error: "Failed to load classrooms"),
      ),
      (list) => emit(state.copyWith(loading: false, classrooms: list)),
    );
  }

  Future<void> _onSelectClassroom(
    SelectClassroom event,
    Emitter<HomeState> emit,
  ) async {
    emit(
      state.copyWith(
        selectedClassroom: event.classroom,
        selectedTerm: null,
        selectedPath: null,
        terms: const [],
        paths: const [],
        loading: true,
        error: null,
      ),
    );
    final res = await getTerms(event.classroom.id);
    res.fold(
      (f) =>
          emit(state.copyWith(loading: false, error: "Failed to load terms")),
      (list) => emit(state.copyWith(loading: false, terms: list)),
    );
  }

  Future<void> _onSelectTerm(SelectTerm event, Emitter<HomeState> emit) async {
    emit(
      state.copyWith(
        selectedTerm: event.term,
        selectedPath: null,
        paths: const [],
        loading: event.term.pathsCount > 0,
        error: null,
      ),
    );
    if (event.term.pathsCount > 0) {
      final res = await getPaths(event.classroomId);
      res.fold(
        (f) => emit(
          state.copyWith(loading: false, error: "Failed to load tracks"),
        ),
        (list) => emit(state.copyWith(loading: false, paths: list)),
      );
    }
  }

  void _onSelectPath(SelectPath event, Emitter<HomeState> emit) {
    emit(state.copyWith(selectedPath: event.path));
  }

  void _onStepBack(StepBack event, Emitter<HomeState> emit) {
    if (state.selectedPath != null) {
      emit(state.copyWith(selectedPath: null));
    } else if (state.selectedTerm != null) {
      emit(state.copyWith(selectedTerm: null, paths: const []));
    } else if (state.selectedClassroom != null) {
      emit(
        state.copyWith(
          selectedClassroom: null,
          terms: const [],
          paths: const [],
        ),
      );
    } else if (state.selectedStage != null) {
      emit(
        state.copyWith(
          selectedStage: null,
          classrooms: const [],
          terms: const [],
          paths: const [],
        ),
      );
    } else if (state.selectedSystem != null) {
      emit(
        state.copyWith(
          selectedSystem: null,
          stages: const [],
          classrooms: const [],
          terms: const [],
          paths: const [],
        ),
      );
    }
  }
}
