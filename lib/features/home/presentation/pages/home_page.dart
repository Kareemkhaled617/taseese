import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/app_button.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../domain/entities/classroom_entity.dart';
import '../../domain/entities/path_entity.dart';
import '../../domain/entities/stage_entity.dart';
import '../../domain/entities/system_entity.dart';
import '../../domain/entities/term_entity.dart';
import '../bloc/home_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        context.read<HomeBloc>().add(StepBack());
        return false; // stop default pop, let Bloc handle back navigation
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text("التسلسل التعليمي"),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              tooltip: "تسجيل الخروج",
              onPressed: () {
                context.read<AuthBloc>().add(LogoutRequested());
                Navigator.pushReplacementNamed(context, "/login");
              },
            ),
          ],
        ),
        body: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            if (state.loading && state.systems.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }

            return RefreshIndicator(
              onRefresh: () async =>
                  context.read<HomeBloc>().add(LoadSystems()),
              child: SafeArea(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    if (state.error != null)
                      Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.red.shade50,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          state.error!,
                          style: const TextStyle(color: Colors.red),
                        ),
                      ),

                    /// Systems
                    _Section<SystemEntity>(
                      title: "١) النظام التعليمي",
                      items: state.systems,
                      selected: state.selectedSystem,
                      enabled: true,
                      loading: state.loading && state.systems.isEmpty,
                      onTap: (item) =>
                          context.read<HomeBloc>().add(SelectSystem(item)),
                    ),

                    /// Stages
                    _Section<StageEntity>(
                      title: "٢) المرحلة الدراسية",
                      items: state.stages,
                      selected: state.selectedStage,
                      enabled: state.selectedSystem != null,
                      loading:
                          state.loading &&
                          state.stages.isEmpty &&
                          state.selectedSystem != null,
                      onTap: (item) =>
                          context.read<HomeBloc>().add(SelectStage(item)),
                    ),

                    /// Classrooms
                    _Section<ClassroomEntity>(
                      title: "٣) الصف الدراسي",
                      items: state.classrooms,
                      selected: state.selectedClassroom,
                      enabled: state.selectedStage != null,
                      loading:
                          state.loading &&
                          state.classrooms.isEmpty &&
                          state.selectedStage != null,
                      onTap: (item) =>
                          context.read<HomeBloc>().add(SelectClassroom(item)),
                    ),

                    /// Terms
                    _Section<TermEntity>(
                      title: "٤) الفصل الدراسي",
                      items: state.terms,
                      selected: state.selectedTerm,
                      enabled: state.selectedClassroom != null,
                      loading:
                          state.loading &&
                          state.terms.isEmpty &&
                          state.selectedClassroom != null,
                      onTap: (item) => context.read<HomeBloc>().add(
                        SelectTerm(item, state.selectedClassroom!.id),
                      ),
                    ),

                    /// Paths (only if secondary & has tracks)
                    if ((state.selectedTerm?.pathsCount ?? 0) > 0)
                      _Section<PathEntity>(
                        title: "٥) المسار (للثانوي فقط)",
                        items: state.paths,
                        selected: state.selectedPath,
                        enabled: state.selectedTerm != null,
                        loading:
                            state.loading &&
                            state.paths.isEmpty &&
                            state.selectedTerm != null,
                        onTap: (item) =>
                            context.read<HomeBloc>().add(SelectPath(item)),
                      ),

                    const SizedBox(height: 24),

                    /// Continue button
                    if (state.selectedSystem != null &&
                        state.selectedStage != null &&
                        state.selectedClassroom != null &&
                        state.selectedTerm != null)
                      AppButton(
                        label: "متابعة للمواد",
                        onPressed: () {
                          final termId = state.selectedTerm!.id;
                          final pathId = state.selectedPath?.id;
                          debugPrint(
                            "Navigate to Subjects with termId=$termId pathId=$pathId",
                          );
                          // Navigator.pushNamed(context, "/subjects", arguments: {...});
                        },
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Generic reusable Section widget
class _Section<T> extends StatelessWidget {
  final String title;
  final List<T> items;
  final T? selected;
  final void Function(T item) onTap;
  final bool enabled;
  final bool loading;

  const _Section({
    required this.title,
    required this.items,
    required this.onTap,
    this.selected,
    this.enabled = false,
    this.loading = false,
  });

  String _displayTitle(T item) {
    if (item is SystemEntity) return item.name;
    if (item is StageEntity) return item.name;
    if (item is ClassroomEntity) return item.name;
    if (item is TermEntity) return item.name;
    if (item is PathEntity) return item.name;
    return item.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: enabled ? 1 : .5,
      child: Card(
        margin: const EdgeInsets.only(bottom: 16),
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              if (loading) const LinearProgressIndicator(),
              if (selected != null)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text(
                    "المحدد: ${_displayTitle(selected as T)}",
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.blue,
                    ),
                  ),
                ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: items
                    .map(
                      (e) => ChoiceChip(
                        label: Text(
                          _displayTitle(e),
                          style: TextStyle(
                            fontWeight: selected == e
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                        selected: selected == e,
                        selectedColor: Colors.blue.shade100,
                        onSelected: enabled ? (_) => onTap(e) : null,
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
