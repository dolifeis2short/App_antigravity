# App_antigravity

Google Antigravity 웹앱(`https://antigravity.google.com`)을 모바일에서 앱처럼 편리하게 사용할 수 있도록 만든 Flutter 기반 Android / iOS 래퍼 앱입니다.

## 주요 기능

- **Chrome Custom Tabs 자동 실행 (기본 모드)**: 앱을 실행하면 `https://antigravity.google.com` 을 Chrome Custom Tabs(iOS는 SFSafariViewController)로 자동 실행합니다. Google 계정 로그인, 패스키, 2단계 인증, 당겨서 새로고침, 파일 업로드 등이 브라우저와 동일하게 100% 정상 동작합니다.
- **내장 WebView 모드 전환 지원**: 필요 시 앱 내부 WebView 브라우저로 전환할 수 있으며, 최상단 당겨서 새로고침(Pull-to-Refresh), 뒤로/앞으로/홈/새로고침 툴바, 원탭 Chrome Custom Tabs 전환 버튼을 제공합니다.
- **빠른 실행 메뉴**: 외부 브라우저 열기(Chrome에서 PWA 홈 화면 추가 등 활용), 공식 문서(`antigravity.google/docs/getting-started`) 바로가기를 제공합니다.
- **시스템 테마 지원**: 기기 설정에 맞춰 Material 3 라이트/다크 테마를 자동 적용합니다.

## 프로젝트 구조

```text
App_antigravity/
├── lib/
│   ├── main.dart                              # 앱 진입점 및 테마 설정
│   ├── config/
│   │   └── app_config.dart                    # antigravity.google.com URL 및 설정
│   ├── screens/
│   │   ├── antigravity_home_screen.dart       # Chrome Custom Tabs 자동 실행 및 런처 화면
│   │   └── antigravity_webview_screen.dart    # 내장 WebView 모드 화면
│   └── widgets/
│       ├── browser_bottom_bar.dart            # 하단 브라우저 네비게이션 바
│       ├── pull_to_refresh_container.dart     # WebView 당겨서 새로고침 래퍼
│       └── web_error_view.dart                # 로드 오류 대체 화면
├── deploy/
│   └── app-antigravity-release.apk            # 빌드된 Android 릴리즈 APK
├── test/
│   └── widget_test.dart                       # 위젯 및 설정 테스트
├── android/                                   # Android 설정 (INTERNET 및 CustomTabsService 쿼리 포함)
├── ios/                                       # iOS 설정 (Info.plist)
└── pubspec.yaml
```

## 실행 및 빌드 방법

```bash
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```
