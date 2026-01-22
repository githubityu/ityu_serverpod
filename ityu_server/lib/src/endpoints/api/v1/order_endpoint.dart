// lib/src/endpoints/api/v1/order_endpoint.dart

import 'package:serverpod/serverpod.dart' hide Order;
import '../../../generated/protocol.dart';
import '../../../services/service_extensions.dart'; // 导入 session.order 扩展
import '../../../utils/app_error.dart';
import 'base_api_endpoint.dart';

class OrderEndpoint extends BaseApiEndpoint {

  /// 1. 用户下单接口
  Future<Order> createOrder(Session session, Order order) async {
    // A. 深度身份校验：确保用户不仅有 JWT，且账号未被禁用
    final user = await getAuthenticatedUser(session);

    // B. 安全绑定：强制将订单关联到当前登录用户的 ID
    // 严禁信任前端传来的 order.userId，防止“代人下单”漏洞
    order.userId = user.id!;

    // C. 转发给 Service 执行核心业务逻辑
    return await session.order.createOrder(order);
  }

  /// 2. 用户取消订单接口
  Future<Order> cancelOrder(Session session, String uuid) async {
    // A. 身份校验
    final currentUser = await getAuthenticatedUser(session);

    // B. 逻辑处理：先查询订单（建议在 Service 中增加 findByUuid 方法）
    // 这里我们先在 Endpoint 简单演示
    final order = await Order.db.findFirstRow(
      session,
      where: (t) => t.uuid.equals(uuid),
      include: Order.include(user: AppUser.include()), // 连表查出所有者
    );

    // C. 越权检查：确保只能取消自己的订单
    // 利用基类的 ensureOwner 方法，比较的是业务 UUID
    AppError.notFound.require(order, msg: '订单不存在');
    await ensureOwner(session, order!.user?.uuid ?? '');

    // D. 状态变更：调用 Service 的 updateStatus
    // 注意：Service 内部已经处理了“已支付订单不可取消”的状态机逻辑
    return await session.order.updateStatus(uuid, OrderStatus.cancelled);
  }

  /// 3. 获取我的订单列表 (新增)
  Future<List<Order>> getMyOrders(Session session, {int limit = 20, int offset = 0}) async {
    final user = await getAuthenticatedUser(session);

    return await Order.db.find(
      session,
      where: (t) => t.userId.equals(user.id!),
      limit: limit,
      offset: offset,
      orderBy: (t) => t.createdAt,
      orderDescending: true,
    );
  }
}