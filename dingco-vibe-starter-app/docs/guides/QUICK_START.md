# 🚀 바이브코딩 스타터 킷 - 빠른 시작 가이드

> 이 가이드를 따라하면 30분 안에 앱을 실행할 수 있습니다!

## 📋 필수 준비사항

- Flutter 3.0 이상 설치
- VS Code 또는 Android Studio
- iOS 개발: Mac + Xcode
- Android 개발: Android Studio

## 🎯 1단계: 프로젝트 설정 (5분)

### 1.1 프로젝트 클론
```bash
git clone https://github.com/your-repo/vibecoding-starter-kit.git
cd vibecoding-starter-kit
```

### 1.2 의존성 설치
```bash
flutter pub get
```

### 1.3 코드 생성
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## 🔐 2단계: Supabase 설정 (10분)

### 2.1 프로젝트 생성
1. [Supabase](https://supabase.com) 가입
2. "New Project" 클릭
3. 프로젝트 정보 입력

### 2.2 설정 복사
프로젝트 설정 > API에서:
- **URL**: `https://xxxxx.supabase.co`
- **Anon Key**: `eyJhbGciOiJ...`

### 2.3 코드에 적용
```dart
// lib/core/config/supabase_config.dart
static const String supabaseUrl = 'https://your-project.supabase.co';
static const String supabaseAnonKey = 'your-anon-key';
```

### 2.4 테이블 생성
SQL Editor에서 실행:
```sql
-- 사용자 프로필
CREATE TABLE profiles (
  id UUID REFERENCES auth.users PRIMARY KEY,
  username TEXT UNIQUE,
  full_name TEXT,
  avatar_url TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- RLS 활성화
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;

-- 정책 추가
CREATE POLICY "프로필 조회" ON profiles FOR SELECT USING (true);
CREATE POLICY "본인 프로필 수정" ON profiles FOR UPDATE USING (auth.uid() = id);
```

## 📱 3단계: 소셜 로그인 설정 (10분)

### 3.1 카카오 로그인

1. [Kakao Developers](https://developers.kakao.com) 접속
2. 애플리케이션 생성
3. 플랫폼 등록 (Android/iOS/Web)
4. 카카오 로그인 활성화
5. 키 복사:
```dart
// lib/core/config/kakao_config.dart
static String get nativeAppKey => 'your_native_app_key';
```

### 3.2 구글 로그인

1. [Firebase Console](https://console.firebase.google.com) 접속
2. 프로젝트 생성
3. 앱 추가 (Android/iOS)
4. 구성 파일 다운로드:
   - Android: `google-services.json` → `android/app/`
   - iOS: `GoogleService-Info.plist` → `ios/Runner/`

## 💰 4단계: AdMob 설정 (5분)

### 4.1 AdMob 계정
1. [AdMob](https://admob.google.com) 가입
2. 앱 등록
3. 광고 단위 생성

### 4.2 테스트 모드
```dart
// lib/core/config/admob_config.dart
static const bool useTestIds = true; // 개발 중에는 true
```

## 🏃‍♂️ 5단계: 앱 실행

### iOS 실행
```bash
cd ios && pod install && cd ..
flutter run
```

### Android 실행
```bash
flutter run
```

### 웹 실행
```bash
flutter run -d chrome
```

## ✅ 확인사항

### 정상 작동 확인
- [ ] 스플래시 화면 표시
- [ ] 로그인 화면 이동
- [ ] 이메일 회원가입/로그인
- [ ] 홈 화면 접근
- [ ] 프로필 수정
- [ ] 광고 표시 (테스트 광고)

### 일반적인 오류 해결

**빌드 오류**
```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

**iOS 오류**
```bash
cd ios
pod deintegrate
pod install
cd ..
```

**Android 오류**
- minSdkVersion 21 이상 확인
- Multidex 활성화 확인

## 🎉 완료!

축하합니다! 이제 바이브코딩 스타터 킷이 실행됩니다.

### 다음 단계
1. 환경 변수 설정 (`.env` 파일)
2. 실제 API 키로 교체
3. 추가 기능 구현
4. 앱 스토어 배포

### 도움말
- [상세 문서](../README.md)
- [Supabase 설정](./SUPABASE_SETUP.md)
- [인증 설정](./AUTH_SETUP.md)
- [AdMob 설정](./ADMOB_SETUP.md)

## 💡 팁

### 개발 효율성
- Hot Reload: `r` 키
- Hot Restart: `R` 키
- 디버그 콘솔: `p` 키

### VS Code 확장
- Flutter
- Dart
- Error Lens
- Flutter Widget Snippets

### 유용한 명령어
```bash
# 패키지 업데이트
flutter pub upgrade

# 아이콘 생성
flutter pub run flutter_launcher_icons

# 스플래시 화면 생성
flutter pub run flutter_native_splash:create

# 코드 분석
flutter analyze
```

---

문제가 있나요? [이슈 등록](https://github.com/your-repo/issues)에서 도움을 요청하세요!