import 'message.dart';
import 'dashboard_data.dart';

class DashboardResponse {
  const DashboardResponse({
    required this.messages,
    required this.data,
    required this.status,
  });

  final Message messages;
  final DashboardData data;
  final String status;
}