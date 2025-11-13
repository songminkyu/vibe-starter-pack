# 🗄️ Supabase 설정 가이드

## 📌 개요

Supabase는 오픈소스 Firebase 대안으로, 실시간 데이터베이스, 인증, 스토리지 등을 제공합니다.

## 🚀 빠른 시작

### 1. Supabase 프로젝트 생성

1. [Supabase](https://supabase.com)에 가입
2. "New Project" 클릭
3. 프로젝트 정보 입력:
   - 프로젝트 이름: `vibecoding-app`
   - 데이터베이스 비밀번호: 안전한 비밀번호 생성
   - 지역: `Northeast Asia (Seoul)` 선택

### 2. 프로젝트 URL과 API 키 가져오기

1. 프로젝트 대시보드 > Settings > API
2. 다음 정보를 복사:
   - Project URL: `https://xxxxx.supabase.co`
   - anon/public key: `eyJhbGc...`

### 3. 앱에 설정하기

#### 방법 1: 직접 코드에 입력 (빠른 테스트용)

```dart
// lib/core/config/supabase_config.dart
static const String supabaseUrl = 'https://your-project.supabase.co';
static const String supabaseAnonKey = 'your-anon-key';
```

#### 방법 2: 환경 변수 사용 (권장)

1. `.env` 파일 생성:
```bash
cp .env.example .env
```

2. `.env` 파일 편집:
```
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_ANON_KEY=your-anon-key
```

3. 코드에서 사용:
```dart
// lib/core/config/supabase_config.dart
import 'package:flutter_dotenv/flutter_dotenv.dart';

static String get supabaseUrl => dotenv.env['SUPABASE_URL'] ?? '';
static String get supabaseAnonKey => dotenv.env['SUPABASE_ANON_KEY'] ?? '';
```

## 📊 데이터베이스 테이블 생성

### 1. SQL Editor 열기

Supabase 대시보드 > SQL Editor

### 2. 테이블 생성 SQL 실행

```sql
-- 사용자 프로필 테이블
CREATE TABLE profiles (
  id UUID REFERENCES auth.users ON DELETE CASCADE PRIMARY KEY,
  email TEXT UNIQUE NOT NULL,
  username TEXT UNIQUE,
  full_name TEXT,
  avatar_url TEXT,
  bio TEXT,
  is_premium BOOLEAN DEFAULT false,
  premium_expires_at TIMESTAMPTZ,
  total_projects INTEGER DEFAULT 0,
  completed_projects INTEGER DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ
);

-- 할일 테이블
CREATE TABLE todos (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES auth.users ON DELETE CASCADE NOT NULL,
  title TEXT NOT NULL,
  description TEXT,
  is_completed BOOLEAN DEFAULT false,
  completed_at TIMESTAMPTZ,
  due_date TIMESTAMPTZ,
  priority TEXT DEFAULT 'medium' CHECK (priority IN ('low', 'medium', 'high')),
  tags TEXT[] DEFAULT '{}',
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ,
  
  INDEX idx_todos_user_id (user_id),
  INDEX idx_todos_created_at (created_at)
);

-- Row Level Security (RLS) 활성화
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE todos ENABLE ROW LEVEL SECURITY;

-- 프로필 정책
CREATE POLICY "프로필 조회는 본인만" ON profiles
  FOR SELECT USING (auth.uid() = id);

CREATE POLICY "프로필 수정은 본인만" ON profiles
  FOR UPDATE USING (auth.uid() = id);

CREATE POLICY "프로필 생성은 본인만" ON profiles
  FOR INSERT WITH CHECK (auth.uid() = id);

-- 할일 정책
CREATE POLICY "할일은 본인 것만 조회" ON todos
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "할일 생성은 본인만" ON todos
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "할일 수정은 본인만" ON todos
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "할일 삭제는 본인만" ON todos
  FOR DELETE USING (auth.uid() = user_id);

-- 자동 업데이트 시간 함수
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- 트리거 생성
CREATE TRIGGER update_profiles_updated_at BEFORE UPDATE ON profiles
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_todos_updated_at BEFORE UPDATE ON todos
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
```

## 🔐 인증 설정

### 1. 이메일 인증 설정

1. Authentication > Providers > Email
2. "Enable Email provider" 활성화
3. 옵션 설정:
   - Confirm email: ON (이메일 인증 필요)
   - Secure email change: ON
   - Secure password change: ON

### 2. OAuth 제공자 설정

#### Google 로그인

1. [Google Cloud Console](https://console.cloud.google.com)에서 프로젝트 생성
2. OAuth 2.0 클라이언트 ID 생성
3. Supabase에 설정:
   - Authentication > Providers > Google
   - Client ID와 Secret 입력
   - Authorized redirect URI 복사해서 Google Console에 추가

#### Kakao 로그인

1. [Kakao Developers](https://developers.kakao.com)에서 앱 생성
2. 플랫폼 설정 (Web, Android, iOS)
3. Supabase에 설정:
   - Authentication > Providers > Kakao
   - REST API 키 입력
   - Redirect URI 설정

#### Apple 로그인

1. Apple Developer 계정 필요
2. App ID와 Service ID 생성
3. Sign in with Apple 활성화
4. Supabase에 설정 입력

## 🗂️ Storage 설정

### 1. 버킷 생성

1. Storage > New bucket
2. 버킷 생성:
   - `avatars`: 프로필 이미지용
   - `images`: 일반 이미지용
   - `documents`: 문서 파일용

### 2. 정책 설정

```sql
-- 아바타 버킷 정책
CREATE POLICY "아바타 조회는 모두 가능" ON storage.objects
  FOR SELECT USING (bucket_id = 'avatars');

CREATE POLICY "아바타 업로드는 본인만" ON storage.objects
  FOR INSERT WITH CHECK (
    bucket_id = 'avatars' AND 
    auth.uid()::text = (storage.foldername(name))[1]
  );

CREATE POLICY "아바타 수정은 본인만" ON storage.objects
  FOR UPDATE USING (
    bucket_id = 'avatars' AND 
    auth.uid()::text = (storage.foldername(name))[1]
  );

CREATE POLICY "아바타 삭제는 본인만" ON storage.objects
  FOR DELETE USING (
    bucket_id = 'avatars' AND 
    auth.uid()::text = (storage.foldername(name))[1]
  );
```

## 🔄 Realtime 설정

1. Database > Replication
2. 테이블 선택하고 "Enable Realtime" 활성화
3. 실시간 업데이트가 필요한 테이블만 선택 (예: todos)

## 🧪 테스트

### 1. 연결 테스트

```dart
// 임시 테스트 코드
void testSupabase() async {
  try {
    final response = await SupabaseService.client
        .from('profiles')
        .select()
        .limit(1);
    print('Supabase 연결 성공!');
  } catch (e) {
    print('Supabase 연결 실패: $e');
  }
}
```

### 2. 인증 테스트

```dart
// 회원가입 테스트
await SupabaseService.signUpWithEmail(
  email: 'test@example.com',
  password: 'testpassword123',
);

// 로그인 테스트
await SupabaseService.signInWithEmail(
  email: 'test@example.com',
  password: 'testpassword123',
);
```

## 📱 플랫폼별 설정

### Android

1. 최소 SDK 버전 확인:
```xml
<!-- android/app/build.gradle -->
minSdkVersion 21
```

2. 인터넷 권한 확인:
```xml
<!-- android/app/src/main/AndroidManifest.xml -->
<uses-permission android:name="android.permission.INTERNET"/>
```

### iOS

1. 최소 iOS 버전 확인:
```ruby
# ios/Podfile
platform :ios, '12.0'
```

2. URL Scheme 추가 (OAuth용):
```xml
<!-- ios/Runner/Info.plist -->
<key>CFBundleURLTypes</key>
<array>
    <dict>
        <key>CFBundleURLSchemes</key>
        <array>
            <string>com.vibecoding.starter</string>
        </array>
    </dict>
</array>
```

## 🚨 일반적인 문제 해결

### 1. "Invalid API key" 오류
- API 키가 올바른지 확인
- 프로젝트 URL이 정확한지 확인

### 2. RLS 정책 오류
- 테이블에 RLS가 활성화되어 있는지 확인
- 정책이 올바르게 설정되어 있는지 확인

### 3. OAuth 리다이렉트 오류
- Redirect URI가 정확히 일치하는지 확인
- URL Scheme이 올바르게 설정되어 있는지 확인

## 📚 추가 자료

- [Supabase 공식 문서](https://supabase.com/docs)
- [Flutter Supabase 패키지](https://pub.dev/packages/supabase_flutter)
- [Supabase YouTube 채널](https://www.youtube.com/c/Supabase)

## 💡 팁

1. **개발/운영 환경 분리**: 개발용과 운영용 Supabase 프로젝트를 별도로 만드세요
2. **백업**: 중요한 데이터는 정기적으로 백업하세요
3. **모니터링**: Supabase 대시보드에서 사용량을 모니터링하세요
4. **보안**: Row Level Security를 항상 활성화하세요