/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i1;
import 'package:serverpod_client/serverpod_client.dart' as _i2;
import 'dart:async' as _i3;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i4;
import 'package:ityu_client/src/protocol/entities/api_key.dart' as _i5;
import 'package:ityu_client/src/protocol/entities/app_user.dart' as _i6;
import 'package:ityu_client/src/protocol/entities/order.dart' as _i7;
import 'package:ityu_client/src/protocol/dtos/video_item.dart' as _i8;
import 'package:ityu_client/src/protocol/dtos/login_response.dart' as _i9;
import 'dart:typed_data' as _i10;
import 'package:ityu_client/src/protocol/greetings/greeting.dart' as _i11;
import 'protocol.dart' as _i12;

/// By extending [EmailIdpBaseEndpoint], the email identity provider endpoints
/// are made available on the server and enable the corresponding sign-in widget
/// on the client.
/// {@category Endpoint}
class EndpointEmailIdp extends _i1.EndpointEmailIdpBase {
  EndpointEmailIdp(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _i3.Future<_i4.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_i4.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Always returns a account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  @override
  _i3.Future<_i2.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_i2.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _i3.Future<String> verifyRegistrationCode({
    required _i2.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _i3.Future<_i4.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_i4.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _i3.Future<_i2.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_i2.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _i3.Future<String> verifyPasswordResetCode({
    required _i2.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _i3.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );
}

/// {@category Endpoint}
class EndpointJwtRefresh extends _i4.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  @override
  _i3.Future<_i4.AuthSuccess> refreshAccessToken({
    required String refreshToken,
  }) => caller.callServerEndpoint<_i4.AuthSuccess>(
    'jwtRefresh',
    'refreshAccessToken',
    {'refreshToken': refreshToken},
  );
}

/// {@category Endpoint}
class EndpointApiKey extends EndpointBaseAdmin {
  EndpointApiKey(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'apiKey';

  /// 获取列表
  _i3.Future<List<_i5.ApiKey>> getAll() =>
      caller.callServerEndpoint<List<_i5.ApiKey>>(
        'apiKey',
        'getAll',
        {},
      );

  /// 创建 Key
  _i3.Future<_i5.ApiKey> createKey(
    String clientName, {
    String? customKey,
  }) => caller.callServerEndpoint<_i5.ApiKey>(
    'apiKey',
    'createKey',
    {
      'clientName': clientName,
      'customKey': customKey,
    },
  );

  /// 删除 Key
  _i3.Future<void> deleteKey(String uuid) => caller.callServerEndpoint<void>(
    'apiKey',
    'deleteKey',
    {'uuid': uuid},
  );

  /// 切换状态
  _i3.Future<bool> toggleKeyStatus(String uuid) =>
      caller.callServerEndpoint<bool>(
        'apiKey',
        'toggleKeyStatus',
        {'uuid': uuid},
      );

  /// 获取并深度校验当前管理员对象
  /// 解决 JWT 没过期但管理员已被封禁或降权的问题
  @override
  _i3.Future<_i6.AppUser> getAuthenticatedAdmin() =>
      caller.callServerEndpoint<_i6.AppUser>(
        'apiKey',
        'getAuthenticatedAdmin',
        {},
      );
}

/// {@category Endpoint}
abstract class EndpointBaseAdmin extends _i2.EndpointRef {
  EndpointBaseAdmin(_i2.EndpointCaller caller) : super(caller);

  /// 获取并深度校验当前管理员对象
  /// 解决 JWT 没过期但管理员已被封禁或降权的问题
  _i3.Future<_i6.AppUser> getAuthenticatedAdmin();
}

/// {@category Endpoint}
class EndpointUserAdmin extends EndpointBaseAdmin {
  EndpointUserAdmin(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'userAdmin';

  /// 获取列表
  _i3.Future<List<_i6.AppUser>> getAllUsers({
    String? query,
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<List<_i6.AppUser>>(
    'userAdmin',
    'getAllUsers',
    {
      'query': query,
      'limit': limit,
      'offset': offset,
    },
  );

  /// 创建
  /// 更新
  _i3.Future<_i6.AppUser?> updateUser(
    _i6.AppUser user, {
    String? newPassword,
  }) => caller.callServerEndpoint<_i6.AppUser?>(
    'userAdmin',
    'updateUser',
    {
      'user': user,
      'newPassword': newPassword,
    },
  );

  /// 禁用/启用
  _i3.Future<bool> toggleUserActive(int userId) =>
      caller.callServerEndpoint<bool>(
        'userAdmin',
        'toggleUserActive',
        {'userId': userId},
      );

  /// 获取并深度校验当前管理员对象
  /// 解决 JWT 没过期但管理员已被封禁或降权的问题
  @override
  _i3.Future<_i6.AppUser> getAuthenticatedAdmin() =>
      caller.callServerEndpoint<_i6.AppUser>(
        'userAdmin',
        'getAuthenticatedAdmin',
        {},
      );
}

/// {@category Endpoint}
class EndpointAccount extends EndpointBaseApi {
  EndpointAccount(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'account';

  /// 获取个人资料
  _i3.Future<_i6.AppUser> getMyProfile() =>
      caller.callServerEndpoint<_i6.AppUser>(
        'account',
        'getMyProfile',
        {},
      );

  /// 更新个人资料（示例）
  _i3.Future<_i6.AppUser> updateMyBio(String bio) =>
      caller.callServerEndpoint<_i6.AppUser>(
        'account',
        'updateMyBio',
        {'bio': bio},
      );

  /// 安全校验：越权检查 (防止 A 修改 B 的数据)
  @override
  _i3.Future<void> ensureOwner(String? resourceOwnerUuid) =>
      caller.callServerEndpoint<void>(
        'account',
        'ensureOwner',
        {'resourceOwnerUuid': resourceOwnerUuid},
      );

  /// 获取当前活跃的 AppUser 完整对象 (含禁用拦截)
  @override
  _i3.Future<_i6.AppUser> getAuthenticatedUser() =>
      caller.callServerEndpoint<_i6.AppUser>(
        'account',
        'getAuthenticatedUser',
        {},
      );
}

/// {@category Endpoint}
abstract class EndpointBaseApi extends _i2.EndpointRef {
  EndpointBaseApi(_i2.EndpointCaller caller) : super(caller);

  /// 安全校验：越权检查 (防止 A 修改 B 的数据)
  _i3.Future<void> ensureOwner(String? resourceOwnerUuid);

  /// 获取当前活跃的 AppUser 完整对象 (含禁用拦截)
  _i3.Future<_i6.AppUser> getAuthenticatedUser();
}

/// {@category Endpoint}
class EndpointOrder extends EndpointBaseApi {
  EndpointOrder(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'order';

  /// 1. 用户下单接口
  _i3.Future<_i7.Order> createOrder(_i7.Order order) =>
      caller.callServerEndpoint<_i7.Order>(
        'order',
        'createOrder',
        {'order': order},
      );

  /// 2. 用户取消订单接口
  _i3.Future<_i7.Order> cancelOrder(String uuid) =>
      caller.callServerEndpoint<_i7.Order>(
        'order',
        'cancelOrder',
        {'uuid': uuid},
      );

  /// 3. 获取我的订单列表 (新增)
  _i3.Future<List<_i7.Order>> getMyOrders({
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<List<_i7.Order>>(
    'order',
    'getMyOrders',
    {
      'limit': limit,
      'offset': offset,
    },
  );

  /// 安全校验：越权检查 (防止 A 修改 B 的数据)
  @override
  _i3.Future<void> ensureOwner(String? resourceOwnerUuid) =>
      caller.callServerEndpoint<void>(
        'order',
        'ensureOwner',
        {'resourceOwnerUuid': resourceOwnerUuid},
      );

  /// 获取当前活跃的 AppUser 完整对象 (含禁用拦截)
  @override
  _i3.Future<_i6.AppUser> getAuthenticatedUser() =>
      caller.callServerEndpoint<_i6.AppUser>(
        'order',
        'getAuthenticatedUser',
        {},
      );
}

/// {@category Endpoint}
class EndpointVideo extends _i2.EndpointRef {
  EndpointVideo(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'video';

  /// 方案 1：通用代理接口 (解决 Web 跨域请求文本数据)
  /// 客户端调用：client.video.proxy(url: "https://api.thirdparty.com/data")
  _i3.Future<String> proxy(String? url) => caller.callServerEndpoint<String>(
    'video',
    'proxy',
    {'url': url},
  );

  /// 方案 2：特定业务代理 (你之前的逻辑，直接返回解析好的模型)
  _i3.Future<List<_i8.VideoItem>> parse(String? url) =>
      caller.callServerEndpoint<List<_i8.VideoItem>>(
        'video',
        'parse',
        {'url': url},
      );
}

/// {@category Endpoint}
class EndpointAuth extends _i2.EndpointRef {
  EndpointAuth(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'auth';

  /// 登录
  _i3.Future<_i4.AuthSuccess?> login(
    String identifier, {
    String? password,
    String? verificationCode,
  }) => caller.callServerEndpoint<_i4.AuthSuccess?>(
    'auth',
    'login',
    {
      'identifier': identifier,
      'password': password,
      'verificationCode': verificationCode,
    },
  );

  _i3.Future<_i9.LoginResponse?> loginApp(
    String identifier, {
    String? password,
    String? verificationCode,
  }) => caller.callServerEndpoint<_i9.LoginResponse?>(
    'auth',
    'loginApp',
    {
      'identifier': identifier,
      'password': password,
      'verificationCode': verificationCode,
    },
  );

  _i3.Future<_i4.AuthSuccess?> register(
    String? username,
    String? phoneNumber,
    String password, {
    String? fullName,
    String? email,
    String? role,
  }) => caller.callServerEndpoint<_i4.AuthSuccess?>(
    'auth',
    'register',
    {
      'username': username,
      'phoneNumber': phoneNumber,
      'password': password,
      'fullName': fullName,
      'email': email,
      'role': role,
    },
  );

  _i3.Future<_i9.LoginResponse?> registerApp(
    String? username,
    String? phoneNumber,
    String password, {
    String? fullName,
    String? email,
    String? role,
  }) => caller.callServerEndpoint<_i9.LoginResponse?>(
    'auth',
    'registerApp',
    {
      'username': username,
      'phoneNumber': phoneNumber,
      'password': password,
      'fullName': fullName,
      'email': email,
      'role': role,
    },
  );

  /// 注销设备
  _i3.Future<bool> signOutDevice({String? authId}) =>
      caller.callServerEndpoint<bool>(
        'auth',
        'signOutDevice',
        {'authId': authId},
      );
}

/// {@category Endpoint}
class EndpointUpload extends _i2.EndpointRef {
  EndpointUpload(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'upload';

  _i3.Future<List<String>> upload(
    List<_i10.ByteData> files,
    List<String> names,
  ) => caller.callServerEndpoint<List<String>>(
    'upload',
    'upload',
    {
      'files': files,
      'names': names,
    },
  );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _i2.EndpointRef {
  EndpointGreeting(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _i3.Future<_i11.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i11.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) {
    serverpod_auth_idp = _i1.Caller(client);
    serverpod_auth_core = _i4.Caller(client);
  }

  late final _i1.Caller serverpod_auth_idp;

  late final _i4.Caller serverpod_auth_core;
}

class Client extends _i2.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    @Deprecated(
      'Use authKeyProvider instead. This will be removed in future releases.',
    )
    super.authenticationKeyManager,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _i2.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_i2.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
  }) : super(
         host,
         _i12.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
       ) {
    emailIdp = EndpointEmailIdp(this);
    jwtRefresh = EndpointJwtRefresh(this);
    apiKey = EndpointApiKey(this);
    userAdmin = EndpointUserAdmin(this);
    account = EndpointAccount(this);
    order = EndpointOrder(this);
    video = EndpointVideo(this);
    auth = EndpointAuth(this);
    upload = EndpointUpload(this);
    greeting = EndpointGreeting(this);
    modules = Modules(this);
  }

  late final EndpointEmailIdp emailIdp;

  late final EndpointJwtRefresh jwtRefresh;

  late final EndpointApiKey apiKey;

  late final EndpointUserAdmin userAdmin;

  late final EndpointAccount account;

  late final EndpointOrder order;

  late final EndpointVideo video;

  late final EndpointAuth auth;

  late final EndpointUpload upload;

  late final EndpointGreeting greeting;

  late final Modules modules;

  @override
  Map<String, _i2.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'apiKey': apiKey,
    'userAdmin': userAdmin,
    'account': account,
    'order': order,
    'video': video,
    'auth': auth,
    'upload': upload,
    'greeting': greeting,
  };

  @override
  Map<String, _i2.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
