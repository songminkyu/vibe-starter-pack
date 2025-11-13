# 🔧 Supabase 설정 값 가져오기

## Supabase Dashboard에서 설정 값 찾기

### 1. Supabase 프로젝트 접속
1. [Supabase Dashboard](https://app.supabase.com) 로그인
2. 프로젝트 선택

### 2. API 설정 찾기
1. 왼쪽 메뉴에서 **Settings** (설정) 클릭
2. **API** 섹션 클릭

### 3. 필요한 값 복사

#### Project URL
```
https://xxxxxxxxxxxxx.supabase.co
```
- "Project URL" 섹션에서 복사

#### Anon Key (public)
```
eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```
- "Project API keys" 섹션에서 `anon` `public` 키 복사

### 4. 프로젝트에 적용

#### 방법 1: 직접 코드에 입력
```dart
// lib/core/config/supabase_config.dart
class SupabaseConfig {
  static const String supabaseUrl = 'https://your-project-id.supabase.co';
  static const String supabaseAnonKey = 'your-anon-key-here';
}
```

#### 방법 2: .env 파일 사용 (권장)
1. `.env` 파일 생성
```bash
cp .env.example .env
```

2. `.env` 파일 편집
```env
SUPABASE_URL=https://your-project-id.supabase.co
SUPABASE_ANON_KEY=your-anon-key-here
```

3. SupabaseConfig 수정
```dart
import 'package:flutter_dotenv/flutter_dotenv.dart';

class SupabaseConfig {
  static String get supabaseUrl => 
      dotenv.env['SUPABASE_URL'] ?? 'https://your-project.supabase.co';
  
  static String get supabaseAnonKey => 
      dotenv.env['SUPABASE_ANON_KEY'] ?? 'your-anon-key';
}
```

## 보안 주의사항

⚠️ **중요**: 
- `anon` 키는 공개되어도 안전하지만, `service_role` 키는 절대 클라이언트 앱에 포함하면 안 됩니다!
- `.env` 파일은 `.gitignore`에 추가하여 Git에 커밋되지 않도록 하세요

## 테스트

설정이 완료되면 앱을 실행하여 Supabase 연결을 테스트하세요:

```bash
flutter run
```

콘솔에 "Supabase 초기화 완료" 메시지가 표시되면 성공입니다!