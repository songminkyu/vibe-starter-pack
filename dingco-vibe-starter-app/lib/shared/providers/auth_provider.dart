import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../services/supabase/supabase_service.dart';
import '../models/user_profile.dart';
import '../../core/utils/logger.dart';

/// 인증 상태 Provider
final authStateProvider = StreamProvider<AuthState>((ref) {
  return SupabaseService.client.auth.onAuthStateChange;
});

/// 현재 사용자 Provider
final currentUserProvider = Provider<User?>((ref) {
  final authState = ref.watch(authStateProvider);
  return authState.when(
    data: (state) => state.session?.user,
    loading: () => null,
    error: (_, __) => null,
  );
});

/// 사용자 프로필 Provider
final userProfileProvider = FutureProvider<UserProfile?>((ref) async {
  final user = ref.watch(currentUserProvider);
  if (user == null) return null;

  try {
    final response = await SupabaseService.getOne(
      table: 'profiles',
      id: user.id,
    );
    
    if (response == null) return null;
    
    return UserProfile.fromJson(response);
  } catch (e) {
    Logger.error('프로필 조회 실패', error: e);
    return null;
  }
});

/// 인증 서비스 Provider
final authServiceProvider = Provider((ref) => AuthService(ref));

/// 인증 서비스
class AuthService {
  final Ref _ref;
  
  AuthService(this._ref);

  /// 이메일로 로그인
  Future<bool> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final response = await SupabaseService.signInWithEmail(
        email: email,
        password: password,
      );
      
      return response.user != null;
    } catch (e) {
      Logger.error('로그인 실패', error: e);
      rethrow;
    }
  }

  /// 이메일로 회원가입
  Future<bool> signUpWithEmail({
    required String email,
    required String password,
    String? username,
    String? fullName,
  }) async {
    try {
      // 1. Supabase Auth에 회원가입
      final authResponse = await SupabaseService.signUpWithEmail(
        email: email,
        password: password,
        metadata: {
          'username': username,
          'full_name': fullName,
        },
      );
      
      if (authResponse.user == null) {
        throw Exception('회원가입 실패');
      }
      
      // 2. 프로필 생성
      await SupabaseService.insert(
        table: 'profiles',
        data: {
          'id': authResponse.user!.id,
          'email': email,
          'username': username,
          'full_name': fullName,
          'created_at': DateTime.now().toIso8601String(),
        },
      );
      
      return true;
    } catch (e) {
      Logger.error('회원가입 실패', error: e);
      rethrow;
    }
  }

  /// OAuth 로그인 (구글)
  Future<bool> signInWithGoogle() async {
    try {
      return await SupabaseService.signInWithOAuth(OAuthProvider.google);
    } catch (e) {
      Logger.error('구글 로그인 실패', error: e);
      rethrow;
    }
  }

  /// OAuth 로그인 (카카오)
  Future<bool> signInWithKakao() async {
    try {
      return await SupabaseService.signInWithOAuth(OAuthProvider.kakao);
    } catch (e) {
      Logger.error('카카오 로그인 실패', error: e);
      rethrow;
    }
  }

  /// OAuth 로그인 (애플)
  Future<bool> signInWithApple() async {
    try {
      return await SupabaseService.signInWithOAuth(OAuthProvider.apple);
    } catch (e) {
      Logger.error('애플 로그인 실패', error: e);
      rethrow;
    }
  }

  /// 로그아웃
  Future<void> signOut() async {
    try {
      await SupabaseService.signOut();
    } catch (e) {
      Logger.error('로그아웃 실패', error: e);
      rethrow;
    }
  }

  /// 비밀번호 재설정
  Future<void> resetPassword(String email) async {
    try {
      await SupabaseService.resetPassword(email);
    } catch (e) {
      Logger.error('비밀번호 재설정 실패', error: e);
      rethrow;
    }
  }

  /// 프로필 업데이트
  Future<UserProfile> updateProfile({
    String? username,
    String? fullName,
    String? bio,
    String? avatarUrl,
  }) async {
    try {
      final user = _ref.read(currentUserProvider);
      if (user == null) {
        throw Exception('로그인이 필요합니다');
      }

      final updatedData = await SupabaseService.update(
        table: 'profiles',
        id: user.id,
        data: {
          if (username != null) 'username': username,
          if (fullName != null) 'full_name': fullName,
          if (bio != null) 'bio': bio,
          if (avatarUrl != null) 'avatar_url': avatarUrl,
          'updated_at': DateTime.now().toIso8601String(),
        },
      );

      return UserProfile.fromJson(updatedData);
    } catch (e) {
      Logger.error('프로필 업데이트 실패', error: e);
      rethrow;
    }
  }
}