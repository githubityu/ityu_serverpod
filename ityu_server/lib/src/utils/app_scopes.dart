// lib/src/utils/app_scopes.dart
import 'package:serverpod/server.dart';


abstract class AppScopes {
  static const admin = Scope('admin'); // 值为 'serverpod.admin'
  static final user = Scope('user');
  static final editor = Scope('editor');



  /// 核心优化：将数据库中的 role 字符串统一转换为 Scope 集合
  static Set<Scope> fromRole(String? role) {
    if (role == 'admin') return {admin};
    if (role == 'editor') return {editor};
    return {user}; // 默认权限
  }

  /// 获取对应的权限名称集合（用于存储到 AuthUser 表）
  static Set<String> namesFromRole(String? role) {
    return fromRole(role).map((s) => s.name??'').toSet();
  }
}