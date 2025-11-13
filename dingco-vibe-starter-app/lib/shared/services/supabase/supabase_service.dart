import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/config/supabase_config.dart';
import '../../../core/utils/logger.dart';

/// Supabase 서비스
/// 
/// Supabase와의 모든 상호작용을 관리하는 서비스
class SupabaseService {
  SupabaseService._();

  static SupabaseClient? _client;
  static SupabaseClient get client {
    if (_client == null) {
      throw Exception('Supabase가 초기화되지 않았습니다. initSupabase()를 먼저 호출하세요.');
    }
    return _client!;
  }

  /// Supabase 초기화
  static Future<void> initialize() async {
    try {
      await Supabase.initialize(
        url: SupabaseConfig.supabaseUrl,
        anonKey: SupabaseConfig.supabaseAnonKey,
        authOptions: const FlutterAuthClientOptions(
          authFlowType: AuthFlowType.pkce,
          autoRefreshToken: SupabaseConfig.enableAutoRefresh,
        ),
        realtimeClientOptions: const RealtimeClientOptions(
          logLevel: kDebugMode ? RealtimeLogLevel.debug : RealtimeLogLevel.error,
        ),
        storageOptions: const StorageClientOptions(
          retryAttempts: 3,
        ),
      );
      
      _client = Supabase.instance.client;
      Logger.info('Supabase 초기화 완료');
    } catch (e) {
      Logger.error('Supabase 초기화 실패', error: e);
      rethrow;
    }
  }

  /// 현재 사용자 정보
  static User? get currentUser => client.auth.currentUser;
  
  /// 로그인 여부
  static bool get isAuthenticated => currentUser != null;
  
  /// 현재 세션
  static Session? get currentSession => client.auth.currentSession;

  // ===== 인증 관련 메서드 =====

  /// 이메일로 회원가입
  static Future<AuthResponse> signUpWithEmail({
    required String email,
    required String password,
    Map<String, dynamic>? metadata,
  }) async {
    try {
      final response = await client.auth.signUp(
        email: email,
        password: password,
        data: metadata,
      );
      
      if (response.user != null) {
        Logger.info('회원가입 성공: ${response.user!.email}');
      }
      
      return response;
    } catch (e) {
      Logger.error('회원가입 실패', error: e);
      rethrow;
    }
  }

  /// 이메일로 로그인
  static Future<AuthResponse> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final response = await client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      
      if (response.user != null) {
        Logger.info('로그인 성공: ${response.user!.email}');
      }
      
      return response;
    } catch (e) {
      Logger.error('로그인 실패', error: e);
      rethrow;
    }
  }

  /// OAuth 로그인 (구글, 카카오 등)
  static Future<bool> signInWithOAuth(OAuthProvider provider) async {
    try {
      await client.auth.signInWithOAuth(
        provider,
        redirectTo: kIsWeb ? null : 'com.dingco.vibecoding://login-callback',
      );
      
      Logger.info('OAuth 로그인 시도: ${provider.name}');
      
      // OAuth 로그인은 외부 브라우저를 통해 처리되므로 
      // 여기서는 단순히 true를 반환합니다.
      // 실제 성공/실패는 redirect callback에서 처리됩니다.
      return true;
    } catch (e) {
      Logger.error('OAuth 로그인 실패', error: e);
      return false;
    }
  }

  /// 로그아웃
  static Future<void> signOut() async {
    try {
      await client.auth.signOut();
      Logger.info('로그아웃 완료');
    } catch (e) {
      Logger.error('로그아웃 실패', error: e);
      rethrow;
    }
  }

  /// 비밀번호 재설정 이메일 전송
  static Future<void> resetPassword(String email) async {
    try {
      await client.auth.resetPasswordForEmail(
        email,
        redirectTo: kIsWeb ? null : 'com.dingco.vibecoding://reset-password',
      );
      Logger.info('비밀번호 재설정 이메일 전송: $email');
    } catch (e) {
      Logger.error('비밀번호 재설정 이메일 전송 실패', error: e);
      rethrow;
    }
  }

  // ===== 데이터베이스 관련 메서드 =====

  /// 데이터 조회 (단일)
  static Future<Map<String, dynamic>?> getOne({
    required String table,
    required String id,
    String? select,
  }) async {
    try {
      final response = await client
          .from(table)
          .select(select ?? '*')
          .eq('id', id)
          .maybeSingle();
      
      return response;
    } catch (e) {
      Logger.error('데이터 조회 실패: $table/$id', error: e);
      rethrow;
    }
  }

  /// 데이터 조회 (목록)
  static Future<List<Map<String, dynamic>>> getList({
    required String table,
    String? select,
    Map<String, dynamic>? filters,
    String? orderBy,
    bool ascending = true,
    int? limit,
    int? offset,
  }) async {
    try {
      // 기본 쿼리 시작
      var query = client.from(table).select(select ?? '*');
      
      // 필터 적용
      filters?.forEach((key, value) {
        if (value != null) {
          query = query.eq(key, value);
        }
      });
      
      // 정렬, 페이지네이션 적용 후 실행
      if (orderBy != null && limit != null && offset != null) {
        final response = await query
            .order(orderBy, ascending: ascending)
            .range(offset, offset + limit - 1);
        return List<Map<String, dynamic>>.from(response);
      } else if (orderBy != null && limit != null) {
        final response = await query
            .order(orderBy, ascending: ascending)
            .limit(limit);
        return List<Map<String, dynamic>>.from(response);
      } else if (orderBy != null) {
        final response = await query
            .order(orderBy, ascending: ascending);
        return List<Map<String, dynamic>>.from(response);
      } else if (limit != null && offset != null) {
        final response = await query
            .range(offset, offset + limit - 1);
        return List<Map<String, dynamic>>.from(response);
      } else if (limit != null) {
        final response = await query.limit(limit);
        return List<Map<String, dynamic>>.from(response);
      } else {
        final response = await query;
        return List<Map<String, dynamic>>.from(response);
      }
    } catch (e) {
      Logger.error('데이터 목록 조회 실패: $table', error: e);
      rethrow;
    }
  }

  /// 데이터 추가
  static Future<Map<String, dynamic>> insert({
    required String table,
    required Map<String, dynamic> data,
    String? select,
  }) async {
    try {
      final response = await client
          .from(table)
          .insert(data)
          .select(select ?? '*')
          .single();
      
      Logger.info('데이터 추가 성공: $table');
      return response;
    } catch (e) {
      Logger.error('데이터 추가 실패: $table', error: e);
      rethrow;
    }
  }

  /// 데이터 수정
  static Future<Map<String, dynamic>> update({
    required String table,
    required String id,
    required Map<String, dynamic> data,
    String? select,
  }) async {
    try {
      final response = await client
          .from(table)
          .update(data)
          .eq('id', id)
          .select(select ?? '*')
          .single();
      
      Logger.info('데이터 수정 성공: $table/$id');
      return response;
    } catch (e) {
      Logger.error('데이터 수정 실패: $table/$id', error: e);
      rethrow;
    }
  }

  /// 데이터 삭제
  static Future<void> delete({
    required String table,
    required String id,
  }) async {
    try {
      await client
          .from(table)
          .delete()
          .eq('id', id);
      
      Logger.info('데이터 삭제 성공: $table/$id');
    } catch (e) {
      Logger.error('데이터 삭제 실패: $table/$id', error: e);
      rethrow;
    }
  }

  // ===== Storage 관련 메서드 =====

  /// 파일 업로드
  static Future<String> uploadFile({
    required String bucket,
    required String path,
    required File file,
    FileOptions? fileOptions,
  }) async {
    try {
      final bytes = await file.readAsBytes();
      final response = await client.storage
          .from(bucket)
          .uploadBinary(
            path, 
            bytes, 
            fileOptions: fileOptions ?? const FileOptions(),
          );
      
      Logger.info('파일 업로드 성공: $bucket/$path');
      return response;
    } catch (e) {
      Logger.error('파일 업로드 실패: $bucket/$path', error: e);
      rethrow;
    }
  }

  /// 파일 다운로드 URL 생성
  static String getPublicUrl({
    required String bucket,
    required String path,
  }) {
    return client.storage.from(bucket).getPublicUrl(path);
  }

  /// 파일 삭제
  static Future<void> deleteFile({
    required String bucket,
    required String path,
  }) async {
    try {
      await client.storage.from(bucket).remove([path]);
      Logger.info('파일 삭제 성공: $bucket/$path');
    } catch (e) {
      Logger.error('파일 삭제 실패: $bucket/$path', error: e);
      rethrow;
    }
  }

  // ===== Realtime 관련 메서드 =====

  /// Realtime 구독
  static RealtimeChannel subscribe({
    required String channelName,
  }) {
    return client.channel(channelName);
  }

  /// 테이블 변경사항 구독
  static RealtimeChannel onTableChange({
    required String table,
    required void Function(PostgresChangePayload) callback,
    String? event,
    PostgresChangeFilter? filter,
  }) {
    final channel = client
        .channel('${table}_changes')
        .onPostgresChanges(
          event: _parsePostgresEvent(event),
          schema: 'public',
          table: table,
          filter: filter,
          callback: callback,
        )
        .subscribe();
    
    Logger.info('테이블 변경 구독 시작: $table');
    return channel;
  }

  static PostgresChangeEvent _parsePostgresEvent(String? event) {
    switch (event) {
      case 'INSERT':
        return PostgresChangeEvent.insert;
      case 'UPDATE':
        return PostgresChangeEvent.update;
      case 'DELETE':
        return PostgresChangeEvent.delete;
      default:
        return PostgresChangeEvent.all;
    }
  }

  /// 구독 해제
  static Future<void> unsubscribe(RealtimeChannel channel) async {
    try {
      await client.removeChannel(channel);
      Logger.info('구독 해제 완료');
    } catch (e) {
      Logger.error('구독 해제 실패', error: e);
    }
  }
}