import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kpidrive_test/src/features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'package:kpidrive_test/src/features/dashboard/presentation/view/widgets/kanban_board_widget.dart';
import 'package:kpidrive_test/src/common/extensions/context_extensions.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetIt.I<DashboardBloc>()..add(const DashboardEvent.loadTasks()),
      child: const DashboardView(),
    );
  }
}

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: context.colorExt.primaryBackgroundColor,
      body: SafeArea(
        child: BlocBuilder<DashboardBloc, DashboardState>(
          builder: (context, state) {
            return state.when(
              initial: () => const SizedBox.shrink(),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (message) => _buildError(message, context),
              loaded: (tasks) => KanbanBoardWidget(tasks: tasks),
            );
          },
        ),
      ),
    );
  }

  Widget _buildError(String message, BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.cloud_off_rounded, size: 48, color: context.colorExt.accentColor),
          const SizedBox(height: 16),
          Text(
            'Не удалось загрузить задачи',
            style: context.textExt.interSemibold17.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 4),
          Text(
            message,
            textAlign: TextAlign.center,
            style: context.textExt.interRegular13.copyWith(
              color: context.textExt.interRegular13.color?.withOpacity(0.6),
            ),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: () => context.read<DashboardBloc>().add(const DashboardEvent.loadTasks()),
            icon: const Icon(Icons.refresh, size: 18),
            label: const Text('Попробовать снова'),
            style: FilledButton.styleFrom(
              backgroundColor: context.colorExt.accentColor,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }
}