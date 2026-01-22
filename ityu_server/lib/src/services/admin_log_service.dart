import 'package:serverpod/server.dart';

import '../generated/entities/admin_log.dart';
import '../generated/exceptions/app_exception.dart';
import '../utils/app_scopes.dart';
import '../utils/web_utils.dart';
import 'base_service.dart';

class AdminLogService extends BaseService {
  AdminLogService(super.session);

  @override
  Set<Scope>? getRequiredScopes(String methodName) => {AppScopes.admin};

  @override
  Future call(String methodName, Map<String, dynamic> args) async {
    return switch (methodName) {
      'getLogs' => await getLogs(
        limit: int.tryParse(args['limit']?.toString() ?? '50') ?? 50,
        offset: int.tryParse(args['offset']?.toString() ?? '0') ?? 0,
      ),
      _ => throw AppException(message: '不支持的方法', code: 400),
    };
  }

  Future<ResponseData> getLogs({int limit = 50, int offset = 0}) async {
    final logs = await AdminLog.db.find(
      session,
      limit: limit,
      offset: offset,
      orderBy: (t) => t.createdAt,
      orderDescending: true,
    );
    final total = await AdminLog.db.count(session);

    // 使用包装方法，方便 AntD Table 等组件直接显示分页
    return ResponseData(
      success: true,
      data: logs,
      msg: 'ok',
      code: 0,
      total: total,
    );
  }
}
