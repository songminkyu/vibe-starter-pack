# 🔐 인증 시스템 설정 가이드

## 📌 개요

바이브코딩 스타터 킷은 다양한 인증 방법을 지원합니다:
- 이메일/비밀번호 로그인
- 구글 로그인
- 카카오 로그인
- 애플 로그인

## 🎯 빠른 시작

### 1. 이메일 인증 (가장 간단!)

Supabase 대시보드에서 이메일 인증을 활성화하면 바로 사용 가능합니다.

```dart
// 회원가입
await authService.signUpWithEmail(
  email: 'user@example.com',
  password: 'password123',
);

// 로그인
await authService.signInWithEmail(
  email: 'user@example.com',
  password: 'password123',
);
```

## 📱 소셜 로그인 설정

### 🟨 카카오 로그인

#### 1. Kakao Developers 설정

1. [Kakao Developers](https://developers.kakao.com) 접속
2. "내 애플리케이션" → "애플리케이션 추가하기"
3. 앱 정보 입력:
   - 앱 이름: 바이브코딩 앱
   - 회사명: (선택사항)

#### 2. 플랫폼 등록

**Android 설정:**
1. "플랫폼" → "Android 플랫폼 등록"
2. 패키지명: `com.vibecoding.starter`
3. 키 해시 등록:
```bash
# 디버그 키 해시 생성
keytool -exportcert -alias androiddebugkey -keystore ~/.android/debug.keystore -storepass android -keypass android | openssl sha1 -binary | openssl base64
```

**iOS 설정:**
1. "플랫폼" → "iOS 플랫폼 등록"
2. 번들 ID: `com.vibecoding.starter`

**Web 설정:**
1. "플랫폼" → "Web 플랫폼 등록"
2. 사이트 도메인: `localhost:3000` (개발용)

#### 3. 카카오 로그인 활성화

1. "제품 설정" → "카카오 로그인"
2. 활성화 설정: ON
3. Redirect URI 추가:
   - `https://your-project.supabase.co/auth/v1/callback`
   - `com.vibecoding.starter://oauth`

#### 4. 앱 키 복사

"요약 정보"에서 키 복사:
- Native App Key
- JavaScript Key

#### 5. 앱에 설정

```dart
// lib/core/config/kakao_config.dart
static String get nativeAppKey => 'your_native_app_key';
static String get javascriptKey => 'your_javascript_key';
```

또는 `.env` 파일:
```env
KAKAO_NATIVE_APP_KEY=your_native_app_key
KAKAO_JAVASCRIPT_KEY=your_javascript_key
```

#### 6. Android 설정

```xml
<!-- android/app/src/main/AndroidManifest.xml -->
<manifest>
  <application>
    <!-- 카카오 로그인 커스텀 URL 스킴 -->
    <activity 
        android:name="com.kakao.sdk.flutter.AuthCodeCustomTabsActivity"
        android:exported="true">
      <intent-filter android:label="flutter_web_auth">
        <action android:name="android.intent.action.VIEW" />
        <category android:name="android.intent.category.DEFAULT" />
        <category android:name="android.intent.category.BROWSABLE" />
        
        <!-- "kakao{NATIVE_APP_KEY}://oauth" 형식 -->
        <data android:scheme="kakao{your_native_app_key}" android:host="oauth"/>
      </intent-filter>
    </activity>
  </application>
</manifest>
```

#### 7. iOS 설정

```xml
<!-- ios/Runner/Info.plist -->
<key>CFBundleURLTypes</key>
<array>
  <dict>
    <key>CFBundleURLSchemes</key>
    <array>
      <!-- "kakao{NATIVE_APP_KEY}" 형식 -->
      <string>kakao{your_native_app_key}</string>
    </array>
  </dict>
</array>

<!-- 카카오톡으로 로그인 -->
<key>LSApplicationQueriesSchemes</key>
<array>
  <string>kakaokompassauth</string>
  <string>storykompassauth</string>
  <string>kakaolink</string>
</array>
```

### 🔵 구글 로그인

#### 1. Firebase 프로젝트 생성

1. [Firebase Console](https://console.firebase.google.com) 접속
2. "프로젝트 만들기"
3. Google Analytics 설정 (선택사항)

#### 2. 앱 추가

**Android:**
1. Android 아이콘 클릭
2. 패키지명: `com.vibecoding.starter`
3. SHA-1 지문 등록:
```bash
keytool -list -v -alias androiddebugkey -keystore ~/.android/debug.keystore -storepass android
```
4. `google-services.json` 다운로드
5. `android/app/` 폴더에 복사

**iOS:**
1. iOS 아이콘 클릭
2. 번들 ID: `com.vibecoding.starter`
3. `GoogleService-Info.plist` 다운로드
4. Xcode에서 `Runner` 폴더에 추가

#### 3. Google Sign-In 설정

1. "Authentication" → "Sign-in method"
2. "Google" 활성화
3. 프로젝트 공개 이름 설정
4. 지원 이메일 선택

#### 4. OAuth 2.0 클라이언트 ID

1. [Google Cloud Console](https://console.cloud.google.com) 접속
2. Firebase 프로젝트 선택
3. "API 및 서비스" → "사용자 인증 정보"
4. OAuth 2.0 클라이언트 ID 확인

#### 5. Supabase 설정

1. Supabase 대시보드 → Authentication → Providers
2. Google 활성화
3. Client ID와 Secret 입력
4. Authorized Client IDs에 앱 클라이언트 ID 추가

### 🍎 애플 로그인

#### 1. Apple Developer 설정

1. [Apple Developer](https://developer.apple.com) 접속
2. "Certificates, Identifiers & Profiles"

#### 2. App ID 설정

1. "Identifiers" → "App IDs" → 앱 선택
2. "Sign In with Apple" 체크
3. Save

#### 3. Service ID 생성 (웹용)

1. "Identifiers" → "Services IDs" → "+"
2. Description: "VibeCoding Web"
3. Identifier: `com.vibecoding.starter.web`
4. "Sign In with Apple" 활성화
5. Return URLs 추가:
   - `https://your-project.supabase.co/auth/v1/callback`

#### 4. Key 생성

1. "Keys" → "+"
2. "Sign In with Apple" 체크
3. Configure → 앱 선택
4. Key 다운로드 (한 번만 가능!)

#### 5. Supabase 설정

1. Supabase 대시보드 → Authentication → Providers
2. Apple 활성화
3. 설정 입력:
   - Service ID
   - Team ID
   - Key ID
   - Private Key (다운로드한 .p8 파일 내용)

#### 6. iOS 설정

```ruby
# ios/Podfile
target 'Runner' do
  use_frameworks!
  use_modular_headers!
  
  # 기존 설정...
  
  # Sign in with Apple
  pod 'sign_in_with_apple'
end
```

Xcode에서:
1. Runner → Signing & Capabilities
2. "+ Capability" → "Sign In with Apple" 추가

## 🧪 테스트

### 1. 카카오 로그인 테스트

```dart
try {
  final success = await authService.signInWithKakao();
  if (success) {
    print('카카오 로그인 성공!');
  }
} catch (e) {
  print('카카오 로그인 실패: $e');
}
```

### 2. 구글 로그인 테스트

```dart
try {
  final success = await authService.signInWithGoogle();
  if (success) {
    print('구글 로그인 성공!');
  }
} catch (e) {
  print('구글 로그인 실패: $e');
}
```

### 3. 애플 로그인 테스트

```dart
try {
  final success = await authService.signInWithApple();
  if (success) {
    print('애플 로그인 성공!');
  }
} catch (e) {
  print('애플 로그인 실패: $e');
}
```

## 🚨 일반적인 문제 해결

### 카카오 로그인

**"KakaoSdk is not initialized" 오류:**
- `main.dart`에서 KakaoSdk.init() 호출 확인
- 앱 키가 올바른지 확인

**"redirect_uri_mismatch" 오류:**
- Kakao Developers에서 Redirect URI 확인
- URL이 정확히 일치하는지 확인

### 구글 로그인

**"SIGN_IN_FAILED" 오류:**
- SHA-1 지문이 Firebase에 등록되었는지 확인
- `google-services.json` 파일이 올바른 위치에 있는지 확인

**"12501" 오류 (취소됨):**
- 사용자가 로그인을 취소한 경우
- 정상적인 동작

### 애플 로그인

**"Sign in with Apple" 버튼이 안 보임:**
- iOS 13.0 이상인지 확인
- Capability가 추가되었는지 확인

**"invalid_grant" 오류:**
- Service ID와 Bundle ID 확인
- Return URL이 정확한지 확인

## 📱 플랫폼별 주의사항

### Android
- 최소 SDK 21 이상
- ProGuard 규칙 추가 필요할 수 있음

### iOS
- 최소 iOS 12.0 이상 (애플 로그인은 13.0+)
- Info.plist에 URL Scheme 추가 필수

### Web
- HTTPS 환경에서만 작동 (localhost 제외)
- CORS 설정 필요할 수 있음

## 💡 추가 팁

1. **개발/운영 환경 분리**: 각 환경별로 별도의 OAuth 앱 생성
2. **보안**: 클라이언트 시크릿은 절대 앱에 포함하지 마세요
3. **사용자 경험**: 소셜 로그인 실패 시 대체 방법 제공
4. **프로필 동기화**: 소셜 로그인 후 추가 정보 수집 고려

## 📚 참고 자료

- [Kakao Developers 문서](https://developers.kakao.com/docs)
- [Google Sign-In Flutter](https://pub.dev/packages/google_sign_in)
- [Sign in with Apple](https://developer.apple.com/sign-in-with-apple/)
- [Supabase Auth 문서](https://supabase.com/docs/guides/auth)