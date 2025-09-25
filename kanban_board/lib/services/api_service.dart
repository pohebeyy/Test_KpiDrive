import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/task_model.dart';

class ApiService {
  static const String baseUrl = 'https://api.dev.kpi-drive.ru/_api';
  static const String bearerToken = '5c3964b8e3ee4755f2cc0febb851e2f8';
  static const int authUserId = 40;
  static const int requestedMoId = 42;

  Map<String, String> get headers => {
    'Authorization': 'Bearer $bearerToken',
    'Content-Type': 'application/x-www-form-urlencoded',
  };

  Future<List<KanbanTask>> getTasks() async {
  try {
    final url = Uri.parse('$baseUrl/indicators/get_mo_indicators');

    final body = {
      'period_start': '2025-08-01',
      'period_end': '2025-08-31',
      'period_key': 'month',
      'requested_mo_id': requestedMoId.toString(),
      'behaviour_key': 'task,kpi_task',
      'with_result': 'false',
      'response_fields': 'name,indicator_to_mo_id,parent_id,order',
      'auth_user_id': authUserId.toString(),
    };

    

    final response = await http.post(
      url,
      headers: headers,
      body: body,
    );


    if (response.statusCode == 200) {
      try {
        final data = json.decode(response.body);
        print('📊 Парсинг JSON успешен');

        if (data is Map && data['DATA'] != null && data['DATA']['rows'] != null) {
          final List<dynamic> tasksList = data['DATA']['rows'];
         
          
          final tasks = tasksList.map((taskJson) {
          
            return KanbanTask.fromJson(taskJson);
          }).toList();
          
          
          return tasks;
        } else {
          
          print('${data['MESSAGES']}');
          return [];
        }
      } catch (jsonError) {
       
        return [];
      }
    } else {
      print('${response.statusCode}');
      
      return [];
    }
  } catch (e) {
    
    return [];
  }
}


  Future<bool> updateTask({
    required String indicatorToMoId,
    String? parentId,
    int? order,
  }) async {
    try {
      final url = Uri.parse('$baseUrl/indicators/save_indicator_instance_field');

      Map<String, String> body = {
        'period_start': '2025-08-01',
        'period_end': '2025-08-31',
        'period_key': 'month',
        'indicator_to_mo_id': indicatorToMoId,
        'auth_user_id': authUserId.toString(),
      };

      if (parentId != null) {
        body['field_name'] = 'parent_id';
        body['field_value'] = parentId;
      }

      if (order != null) {
        body['field_name'] = 'order';
        body['field_value'] = order.toString();
      }


      final response = await http.post(
        url,
        headers: headers,
        body: body,
      );

      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  Future<bool> moveTask({
    required String indicatorToMoId,
    required String newParentId,
    required int newOrder,
  }) async {
    try {
      print('🔄 Перемещение задачи $indicatorToMoId в колонку $newParentId с порядком $newOrder');
      
      bool parentUpdated = await updateTask(
        indicatorToMoId: indicatorToMoId,
        parentId: newParentId,
      );

      if (!parentUpdated) {
        return false;
      }

      bool orderUpdated = await updateTask(
        indicatorToMoId: indicatorToMoId,
        order: newOrder,
      );

      if (!orderUpdated) {

        return false;
      }


      return true;
    } catch (e) {

      return false;
    }
  }
}
