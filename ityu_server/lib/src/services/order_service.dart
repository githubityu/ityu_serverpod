import 'package:serverpod/serverpod.dart' hide Order;
import '../generated/protocol.dart';
import '../utils/app_error.dart';
import '../utils/app_scopes.dart';
import 'base_service.dart';

class OrderService extends BaseService {
  OrderService(super.session);

  /// ---------------------------------------------------------
  /// 1. 权限定义
  /// ---------------------------------------------------------
  @override
  Set<Scope>? getRequiredScopes(String methodName) {
    return switch (methodName) {
      'create' => {}, // 登录用户即可创建
      'updateStatus' => {AppScopes.admin}, // 只有管理员能强改订单状态
      'listMyOrders' => {},
      _ => {AppScopes.admin},
    };
  }

  /// ---------------------------------------------------------
  /// 2. 通用分发器 (增强了类型转换)
  /// ---------------------------------------------------------
  @override
  Future<dynamic> call(String methodName, Map<String, dynamic> args) async {
    return switch (methodName) {
      'create' => await createOrder(args['order']),
      'updateStatus' => await updateStatus(
        args['uuid']?.toString() ?? '',
        // 适配微信小程序传来的字符串或数字索引
        _parseStatus(args['status']),
      ),
      _ => throw AppException(message: 'OrderService 不支持方法: $methodName', code: 400),
    };
  }

  /// ---------------------------------------------------------
  /// 3. 业务逻辑
  /// ---------------------------------------------------------

  /// 创建订单
  Future<Order> createOrder(Order order) async {
    return await executeWithLog(
      actionName: '创建订单: 金额[${order.amount}]',
      action: () async {
        // A. 业务校验
        AppError.paramsError.assertIt(order.amount > 0, msg: '订单金额必须大于 0');

        // B. 身份补全：强制关联当前登录用户的 ID，防止前端伪造 userId
        final authInfo = await session.authenticated;
        AppError.unauthorized.require(authInfo);

        // 注意：这里需要确保你的 Order 表中有 userId 字段且为 int
        // 如果没有，请根据你之前的模型定义调整
        // order.userId = int.parse(authInfo!.userIdentifier);

        // C. 初始化系统字段
        final now = DateTime.now().toUtc();
        order.uuid = const Uuid().v4();
        order.createdAt = now;
        order.updatedAt = now;
        order.status = OrderStatus.pending;

        return await Order.db.insertRow(session, order);
      },
    );
  }

  /// 更新订单状态 (含状态机逻辑)
  Future<Order> updateStatus(String uuid, OrderStatus newStatus) async {
    return await executeWithLog(
      actionName: '更新订单状态: $uuid -> ${newStatus.name}',
      action: () async {
        // 1. 获取并确保订单存在
        final order = await _findOrThrow(uuid);

        // 2. 【核心优化】：状态机校验
        // 示例逻辑：如果订单已经【已取消】或【已支付】，则不允许再修改状态（防止重复支付或误操作）
        if (order.status == OrderStatus.cancelled || order.status == OrderStatus.paid) {
          AppError.forbidden.throwIt(msg: '订单已终结（${order.status.name}），无法修改状态');
        }

        // 3. 修改并保存
        order.status = newStatus;
        order.updatedAt = DateTime.now().toUtc();

        return await Order.db.updateRow(session, order);
      },
    );
  }

  /// ---------------------------------------------------------
  /// 4. 内部助手方法
  /// ---------------------------------------------------------

  Future<Order> _findOrThrow(String uuid) async {
    AppError.paramsError.requireNotBlank(uuid, msg: '缺少订单唯一标识');
    final order = await Order.db.findFirstRow(
        session,
        where: (t) => t.uuid.equals(uuid)
    );
    return AppError.notFound.require(order, msg: '订单不存在');
  }

  /// 处理从 REST 网关传来的各种格式的枚举
  OrderStatus _parseStatus(dynamic input) {
    if (input is OrderStatus) return input;
    if (input is int) return OrderStatus.values[input];
    if (input is String) {
      return OrderStatus.values.firstWhere(
            (e) => e.name == input,
        orElse: () => AppError.paramsError.throwIt(msg: '无效的状态值: $input'),
      );
    }
    throw AppError.paramsError.throwIt(msg: '无法识别的状态类型');
  }
}