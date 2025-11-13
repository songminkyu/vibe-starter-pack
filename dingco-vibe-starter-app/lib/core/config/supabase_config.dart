/// Supabase 설정
/// 
/// Supabase 프로젝트 설정을 관리합니다.
class SupabaseConfig {
  SupabaseConfig._();

  // Supabase 프로젝트 정보
  static const String supabaseUrl = 'https://lbfueaolbeftaondkpdl.supabase.co';
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImxiZnVlYW9sYmVmdGFvbmRrcGRsIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTI0MTU2MzUsImV4cCI6MjA2Nzk5MTYzNX0.l9JIj8n9GSyk3_EQuaONq7_RAvJR97iFaSDFSO5W-jI';
  
  // 테이블 이름
  static const String usersTable = 'users';
  static const String profilesTable = 'profiles';
  static const String todosTable = 'todos';
  static const String notificationsTable = 'notifications';
  
  // Storage 버킷
  static const String avatarsBucket = 'avatars';
  static const String imagesBucket = 'images';
  static const String documentsBucket = 'documents';
  
  // Realtime 채널
  static const String publicChannel = 'public';
  static const String privateChannelPrefix = 'private:';
  
  // Auth 설정
  static const Duration sessionRefreshThreshold = Duration(minutes: 10);
  static const bool enableAutoRefresh = true;
  
  // 정책 설정
  static const int maxFileSize = 5 * 1024 * 1024; // 5MB
  static const List<String> allowedImageTypes = ['jpg', 'jpeg', 'png', 'gif'];
  static const List<String> allowedDocumentTypes = ['pdf', 'doc', 'docx'];
}