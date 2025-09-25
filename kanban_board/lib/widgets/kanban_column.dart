
import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../widgets/task_card.dart';
import '../utils/theme.dart';

class KanbanColumnWidget extends StatelessWidget {
  final KanbanColumn column;
  final Function(KanbanTask, String, int) onTaskMoved;
  final Function(KanbanTask) onTaskTap;

  const KanbanColumnWidget({
    Key? key,
    required this.column,
    required this.onTaskMoved,
    required this.onTaskTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Container(
      width: 300,
      margin: EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: isDarkMode ? KPIColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDarkMode ? KPIColors.darkBorder : KPIColors.mediumGray,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDarkMode 
                  ? KPIColors.darkSurface 
                  : KPIColors.lightGray,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    column.name,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: KPIColors.primaryBlue,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${column.tasks.length}',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          
          Expanded(
            child: DragTarget<Map<String, dynamic>>(
              onWillAccept: (data) => data != null,
              onAccept: (data) {
                final task = data['task'] as KanbanTask;
                final sourceColumnId = data['sourceColumnId'] as String;

                if (sourceColumnId != column.id) {
                  onTaskMoved(task, column.id, column.tasks.length);
                }
              },
              builder: (context, candidateData, rejectedData) {
                return Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: candidateData.isNotEmpty
                        ? KPIColors.primaryBlue.withOpacity(0.1)
                        : Colors.transparent,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(12),
                      bottomRight: Radius.circular(12),
                    ),
                  ),
                  child: column.tasks.isEmpty
                      ? Center(
                          child: Container(
                            padding: EdgeInsets.all(24),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.inbox_outlined,
                                  size: 48,
                                  color: theme.textTheme.bodyMedium?.color?.withOpacity(0.3),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Перетащите задачи сюда',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: theme.textTheme.bodyMedium?.color?.withOpacity(0.5),
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        )
                      : ListView.builder(
                          itemCount: column.tasks.length,
                          itemBuilder: (context, index) {
                            final task = column.tasks[index];
                            return Draggable<Map<String, dynamic>>(
                              data: {
                                'task': task,
                                'sourceColumnId': column.id,
                                'sourceIndex': index,
                              },
                              feedback: Material(
                                color: Colors.transparent,
                                child: Container(
                                  width: 280,
                                  child: TaskCard(
                                    task: task,
                                    isDragging: true,
                                  ),
                                ),
                              ),
                              childWhenDragging: Opacity(
                                opacity: 0.3,
                                child: TaskCard(task: task),
                              ),
                              child: DragTarget<Map<String, dynamic>>(
                                onWillAccept: (data) => data != null,
                                onAccept: (data) {
                                  final draggedTask = data['task'] as KanbanTask;
                                  final sourceColumnId = data['sourceColumnId'] as String;

                                  if (sourceColumnId == column.id) {
                                    
                                    final sourceIndex = data['sourceIndex'] as int;
                                    if (sourceIndex != index) {
                                      onTaskMoved(draggedTask, column.id, index);
                                    }
                                  } else {
                                  
                                    onTaskMoved(draggedTask, column.id, index);
                                  }
                                },
                                builder: (context, candidateData, rejectedData) {
                                  return Container(
                                    decoration: BoxDecoration(
                                      border: candidateData.isNotEmpty
                                          ? Border.all(
                                              color: KPIColors.primaryBlue,
                                              width: 2,
                                            )
                                          : null,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: TaskCard(
                                      task: task,
                                      onTap: () => onTaskTap(task),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
