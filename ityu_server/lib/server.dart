import 'dart:io';

import 'package:ityu_server/src/auth/auth_handler.dart';
import 'package:ityu_server/src/web/router.dart';
import 'package:serverpod/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

import 'src/generated/endpoints.dart';


/// The starting point of the Serverpod server.
void run(List<String> args) async {
  // Initialize Serverpod and connect it with your generated code.
  final pod = Serverpod(args, Protocol(), Endpoints());

  final accessLife = Duration(
    seconds: int.tryParse(pod.getPassword('jwtAccessSeconds') ?? '7200') ?? 7200,
  );
  final refreshLife = Duration(
    seconds: int.tryParse(pod.getPassword('jwtRefreshSeconds') ?? '2592000') ?? 2592000,
  );
  pod.initializeAuthServices(
    tokenManagerBuilders: [JwtConfigFromPasswords(
      accessTokenLifetime: accessLife,
      refreshTokenLifetime: refreshLife,
    )],
    identityProviderBuilders: [
      EmailIdpConfigFromPasswords(
        sendRegistrationVerificationCode: _sendRegistrationCode,
        sendPasswordResetVerificationCode: _sendPasswordResetCode,
      ),
    ],
  );

  final systemHandler = pod.authenticationHandler!;

  // --- 【修正后的身份校验处理器】 ---
  pod.authenticationHandler = (session, token) async {
    // --- 1. RPC 接口 (Flutter管理后台/App) ---
    if (session is MethodCallSession) {
      // 8080 端口走原生的全套校验，直接返回结果
      return await JwtAuthHandler.verify(session, token);
    }
    // --- 2. Web 接口 (微信小程序/浏览器) ---
    if (session is WebCallSession) {
      return null;
    }

    return null;
  };

  WebRouter.register(pod);
  await pod.start();
}

void _sendRegistrationCode(
  Session session, {
  required String email,
  required UuidValue accountRequestId,
  required String verificationCode,
  required Transaction? transaction,
}) {
  // NOTE: Here you call your mail service to send the verification code to
  // the user. For testing, we will just log the verification code.
  session.log('[EmailIdp] Registration code ($email): $verificationCode');
}

void _sendPasswordResetCode(
  Session session, {
  required String email,
  required UuidValue passwordResetRequestId,
  required String verificationCode,
  required Transaction? transaction,
}) {
  // NOTE: Here you call your mail service to send the verification code to
  // the user. For testing, we will just log the verification code.
  session.log('[EmailIdp] Password reset code ($email): $verificationCode');
}
