# 💰 AdMob 광고 시스템 설정 가이드

## 📌 개요

바이브코딩 스타터 킷은 AdMob을 통한 수익화를 지원합니다:
- 배너 광고
- 전면 광고
- 보상형 광고
- 네이티브 광고

## 🎯 빠른 시작

### 1. AdMob 계정 생성

1. [AdMob](https://admob.google.com) 접속
2. Google 계정으로 로그인
3. "시작하기" 클릭

### 2. 앱 등록

#### Android 앱 등록
1. "앱 추가" → "플랫폼 선택" → "Android"
2. 앱 정보 입력:
   - 앱 이름: 바이브코딩 앱
   - 패키지 이름: `com.vibecoding.starter`
3. "앱 추가" 클릭

#### iOS 앱 등록
1. "앱 추가" → "플랫폼 선택" → "iOS"
2. 앱 정보 입력:
   - 앱 이름: 바이브코딩 앱
   - 번들 ID: `com.vibecoding.starter`
3. "앱 추가" 클릭

### 3. 광고 단위 생성

각 플랫폼별로 다음 광고 단위를 생성하세요:

#### 배너 광고
1. "광고 단위" → "배너" 선택
2. 이름: "메인 배너"
3. 생성 후 광고 단위 ID 복사

#### 전면 광고
1. "광고 단위" → "전면" 선택
2. 이름: "화면 전환 전면"
3. 생성 후 광고 단위 ID 복사

#### 보상형 광고
1. "광고 단위" → "보상형" 선택
2. 이름: "포인트 보상"
3. 보상 설정:
   - 보상 금액: 10
   - 보상 아이템: 포인트
4. 생성 후 광고 단위 ID 복사

#### 네이티브 광고
1. "광고 단위" → "네이티브" 선택
2. 이름: "피드 네이티브"
3. 생성 후 광고 단위 ID 복사

## 📱 플랫폼별 설정

### Android 설정

#### 1. AndroidManifest.xml 수정

```xml
<!-- android/app/src/main/AndroidManifest.xml -->
<manifest>
    <application>
        <!-- AdMob App ID (필수!) -->
        <meta-data
            android:name="com.google.android.gms.ads.APPLICATION_ID"
            android:value="ca-app-pub-XXXXXXXXXXXXXXXX~YYYYYYYYYY"/>
    </application>
</manifest>
```

#### 2. build.gradle 설정

```gradle
// android/app/build.gradle
android {
    defaultConfig {
        minSdkVersion 21 // AdMob 최소 요구사항
    }
}
```

### iOS 설정

#### 1. Info.plist 수정

```xml
<!-- ios/Runner/Info.plist -->
<key>GADApplicationIdentifier</key>
<string>ca-app-pub-XXXXXXXXXXXXXXXX~YYYYYYYYYY</string>

<!-- iOS 14+ App Tracking Transparency -->
<key>NSUserTrackingUsageDescription</key>
<string>이 앱은 맞춤형 광고를 제공하기 위해 사용자의 광고 활동을 추적합니다.</string>

<!-- SKAdNetwork (선택사항) -->
<key>SKAdNetworkItems</key>
<array>
    <dict>
        <key>SKAdNetworkIdentifier</key>
        <string>cstr6suwn9.skadnetwork</string>
    </dict>
    <!-- 추가 네트워크 ID들... -->
</array>
```

#### 2. App Tracking Transparency (iOS 14+)

```dart
// iOS 14 이상에서 광고 추적 권한 요청
import 'package:app_tracking_transparency/app_tracking_transparency.dart';

Future<void> requestTrackingPermission() async {
  final status = await AppTrackingTransparency.trackingAuthorizationStatus;
  if (status == TrackingStatus.notDetermined) {
    await AppTrackingTransparency.requestTrackingAuthorization();
  }
}
```

## 🔧 광고 ID 설정

### 1. AdMobConfig 수정

```dart
// lib/core/config/admob_config.dart
class AdMobConfig {
  // 프로덕션 배포 시 false로 변경!
  static const bool useTestIds = false;

  // Android 광고 ID (실제 ID로 교체)
  static String get androidBannerAdId => useTestIds
      ? 'ca-app-pub-3940256099942544/6300978111'
      : 'ca-app-pub-XXXXXXXXXXXXXXXX/YYYYYYYYYY';
      
  // iOS 광고 ID (실제 ID로 교체)
  static String get iosBannerAdId => useTestIds
      ? 'ca-app-pub-3940256099942544/2934735716'
      : 'ca-app-pub-XXXXXXXXXXXXXXXX/YYYYYYYYYY';
}
```

## 💻 사용 방법

### 1. 광고 초기화

```dart
// main.dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // AdMob 초기화
  await AdService.initialize();
  
  runApp(MyApp());
}
```

### 2. 배너 광고 표시

```dart
import 'package:your_app/shared/widgets/ads/banner_ad_widget.dart';

// 화면 하단에 배너 광고 추가
Column(
  children: [
    Expanded(child: YourContent()),
    const BannerAdWidget(
      adSize: AdSize.banner,
      padding: EdgeInsets.only(bottom: 20),
    ),
  ],
)
```

### 3. 전면 광고 표시

```dart
// 화면 전환 시 전면 광고 표시
final adState = ref.read(adStateProvider.notifier);

// 특정 조건에서 전면 광고 표시 (예: 5번째 화면 전환)
if (screenTransitionCount % 5 == 0) {
  await adState.showInterstitialAd();
}
```

### 4. 보상형 광고 버튼

```dart
RewardedAdButton(
  text: '광고 보고 10 포인트 받기',
  rewardText: '포인트',
  onRewardEarned: () {
    // 보상 처리 로직
    print('10 포인트 획득!');
  },
)
```

### 5. 네이티브 광고

```dart
// 리스트나 피드에 자연스럽게 삽입
ListView.builder(
  itemBuilder: (context, index) {
    // 5개마다 네이티브 광고 삽입
    if (index % 5 == 4) {
      return const NativeAdWidget(
        height: 150,
        margin: EdgeInsets.symmetric(vertical: 10),
      );
    }
    
    return YourContentWidget();
  },
)
```

## 📊 광고 정책 및 모범 사례

### 사용자 경험 고려
1. **적절한 빈도**: 너무 자주 광고를 표시하지 마세요
2. **자연스러운 배치**: 콘텐츠 흐름을 방해하지 않도록 배치
3. **명확한 구분**: 광고와 콘텐츠를 명확히 구분

### AdMob 정책 준수
1. **클릭 유도 금지**: "광고를 클릭하세요" 등의 문구 사용 금지
2. **보상 명시**: 보상형 광고의 보상을 명확히 표시
3. **적절한 콘텐츠**: 광고가 표시되는 콘텐츠가 정책에 부합해야 함

### 수익 최적화
1. **광고 미디에이션**: 여러 광고 네트워크 활용
2. **A/B 테스트**: 광고 배치와 형식 테스트
3. **분석 활용**: AdMob 분석 도구로 성과 모니터링

## 🧪 테스트

### 테스트 광고 사용
개발 중에는 반드시 테스트 광고를 사용하세요:
- `useTestIds = true` 설정 유지
- 실제 광고 클릭 시 계정이 정지될 수 있음

### 테스트 기기 등록
```dart
// 특정 기기를 테스트 기기로 등록
MobileAds.instance.updateRequestConfiguration(
  RequestConfiguration(
    testDeviceIds: ['YOUR_DEVICE_ID'],
  ),
);
```

콘솔에서 기기 ID 확인:
```
I/Ads: Use RequestConfiguration.Builder().setTestDeviceIds(Arrays.asList("YOUR_DEVICE_ID"))
```

## 🚨 일반적인 문제 해결

### 광고가 표시되지 않음
1. **인터넷 연결 확인**
2. **광고 ID 확인**: 테스트 ID와 실제 ID 구분
3. **계정 상태 확인**: AdMob 계정이 정상인지 확인

### iOS 빌드 오류
1. **최소 iOS 버전**: iOS 12.0 이상 필요
2. **Info.plist**: GADApplicationIdentifier 필수
3. **CocoaPods 업데이트**: `pod repo update`

### Android 빌드 오류
1. **Multidex 활성화**: 메서드 수 제한 초과 시
2. **minSdkVersion**: 21 이상 필요
3. **AndroidManifest**: APPLICATION_ID 메타데이터 필수

## 💡 수익화 팁

### 광고 배치 전략
1. **자연스러운 전환점**: 레벨 완료, 콘텐츠 로딩 중
2. **보상형 우선**: 사용자가 선택할 수 있는 광고
3. **배너 최소화**: 사용자 경험을 해치지 않는 선에서

### 수익 극대화
1. **eCPM 모니터링**: 광고 단위별 수익성 분석
2. **지역별 최적화**: 고수익 지역 타겟팅
3. **시즌별 조정**: 특정 시기에 광고 빈도 조정

## 📚 추가 리소스

- [AdMob 공식 문서](https://developers.google.com/admob)
- [Flutter용 Google Mobile Ads SDK](https://pub.dev/packages/google_mobile_ads)
- [AdMob 정책 센터](https://support.google.com/admob/answer/6128543)
- [광고 구현 체크리스트](https://developers.google.com/admob/flutter/quick-start)