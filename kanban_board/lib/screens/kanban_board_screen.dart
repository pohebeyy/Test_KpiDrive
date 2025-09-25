
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task_model.dart';
import '../services/api_service.dart';
import '../widgets/kanban_column.dart';
import '../utils/theme_provider.dart';
import '../utils/theme.dart';

class KanbanBoardScreen extends StatefulWidget {
  @override
  _KanbanBoardScreenState createState() => _KanbanBoardScreenState();
}

class _KanbanBoardScreenState extends State<KanbanBoardScreen> {
  List<KanbanColumn> columns = [];
  bool isLoading = false;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final apiService = Provider.of<ApiService>(context, listen: false);
      final tasks = await apiService.getTasks();
      final groupedTasks = <String, List<KanbanTask>>{};

      for (final task in tasks) {
        if (!groupedTasks.containsKey(task.parentId)) {
          groupedTasks[task.parentId] = [];
        }
        groupedTasks[task.parentId]!.add(task);
      }
      groupedTasks.forEach((key, taskList) {
        taskList.sort((a, b) => a.order.compareTo(b.order));
      });
      final columnsList = <KanbanColumn>[];


      final columnNames = {
        '311841': 'К выполнению',
        '311842': 'В работе',
        '311843': 'Выполнено',
        '311844': 'Проверка',
        '311845': 'Архив',
      };

      groupedTasks.forEach((parentId, tasks) {
        final columnName = columnNames[parentId] ?? 'Колонка $parentId';
        columnsList.add(KanbanColumn(
          id: parentId,
          name: columnName,
          tasks: tasks,
        ));
      });

      columnNames.forEach((id, name) {
        if (!groupedTasks.containsKey(id)) {
          columnsList.add(KanbanColumn(
            id: id,
            name: name,
            tasks: [],
          ));
        }
      });

      columnsList.sort((a, b) => a.id.compareTo(b.id));

      setState(() {
        columns = columnsList;
        isLoading = false;
      });

    } catch (e) {
      setState(() {
        isLoading = false;
        errorMessage = 'Ошибка загрузки данных: $e';
      });
    }
  }

  Future<void> _moveTask(KanbanTask task, String newColumnId, int newIndex) async {
    if (newColumnId.isEmpty || newIndex < 0) {
      _showErrorSnackBar('Некорректные параметры перемещения');
      return;
    }
    setState(() {
    
      for (final column in columns) {
        column.tasks.removeWhere((t) => t.indicatorToMoId == task.indicatorToMoId);
      }

      final targetColumn = columns.firstWhere((col) => col.id == newColumnId);
      final updatedTask = task.copyWith(
        parentId: newColumnId,
        order: newIndex + 1,
      );

      if (newIndex >= targetColumn.tasks.length) {
        targetColumn.tasks.add(updatedTask);
      } else {
        targetColumn.tasks.insert(newIndex, updatedTask);
      }

      for (int i = 0; i < targetColumn.tasks.length; i++) {
        targetColumn.tasks[i] = targetColumn.tasks[i].copyWith(order: i + 1);
      }
    });

    try {
      final apiService = Provider.of<ApiService>(context, listen: false);
      final success = await apiService.moveTask(
        indicatorToMoId: task.indicatorToMoId,
        newParentId: newColumnId,
        newOrder: newIndex + 1,
      );

      if (!success) {
        _showErrorSnackBar('Не удалось переместить задачу на сервере');
     
        _loadTasks();
      } else {
        _showSuccessSnackBar('Задача успешно перемещена');
      }
    } catch (e) {
      _showErrorSnackBar('Ошибка при перемещении задачи: $e');
      _loadTasks();
    }
  }

  void _showTaskDetails(KanbanTask task) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Детали задачи'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Название: ${task.name}'),
            SizedBox(height: 8),
            Text('ID: ${task.indicatorToMoId}'),
            SizedBox(height: 8),
            Text('Родительская папка: ${task.parentId}'),
            SizedBox(height: 8),
            Text('Порядок: ${task.order}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Закрыть'),
          ),
        ],
      ),
    );
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: Duration(seconds: 3),
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: KPIColors.successGreen,
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('KPI-DRIVE Канбан'),
        actions: [
          IconButton(
            icon: Icon(
              themeProvider.isDarkMode ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: () => themeProvider.toggleTheme(),
            tooltip: 'Переключить тему',
          ),
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: _loadTasks,
            tooltip: 'Обновить',
          ),
        ],
      ),
      body: isLoading
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Загрузка задач...'),
                ],
              ),
            )
          : errorMessage != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 64,
                        color: Colors.red,
                      ),
                      SizedBox(height: 16),
                      Text(
                        errorMessage!,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyLarge,
                      ),
                      SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: _loadTasks,
                        child: Text('Повторить'),
                      ),
                    ],
                  ),
                )
              : Container(
                  padding: EdgeInsets.all(16),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: columns
                          .map((column) => KanbanColumnWidget(
                                column: column,
                                onTaskMoved: _moveTask,
                                onTaskTap: _showTaskDetails,
                              ))
                          .toList(),
                    ),
                  ),
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: _loadTasks,
        child: Icon(Icons.refresh),
        tooltip: 'Обновить данные',
      ),
    );
  }
}
