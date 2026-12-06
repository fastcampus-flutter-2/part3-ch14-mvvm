# Changelog

## 2026-12-06

### 1. SDK 최신화
- **Flutter SDK**: 3.50.1 (stable) 지원
- **Dart SDK**: `>=3.3.4 <4.0.0` → `^3.14.0`

### 2. 주요 패키지 업데이트 내역

| 패키지 | 기존 버전 | 변경 버전 |
| --- | --- | --- |
| `flutter_riverpod` | `^2.6.1` | `^3.5.0` |
| `riverpod_annotation` | `^2.6.1` | `^4.0.8` |
| `freezed_annotation` | `^3.0.0` | `^3.1.0` |
| `json_annotation` | `^4.9.0` | `^4.12.0` |
| `dio` | `^5.8.0+1` | `^5.11.1` |
| `freezed` (dev) | `^3.0.6` | `^4.0.3` |
| `json_serializable` (dev) | `^6.9.5` | `^6.15.2` |
| `build_runner` (dev) | `^2.5.3` | `^2.17.1` |
| `riverpod_generator` (dev) | `^2.6.5` | `^4.0.10` |
| `flutter_lints` (dev) | `^6.0.0` | `^6.0.0` |

### 3. 코드 마이그레이션 및 플랫폼 설정 업데이트
- **Riverpod 3.x / `riverpod_generator` 4.x 마이그레이션**:
  - `riverpod_annotation` 4.x에서 더 이상 `Provider`, `FutureProvider`, `AsyncNotifierProvider`, `AsyncNotifier`를 re-export하지 않으므로 `lib/service/post_service.dart` 및 `lib/view_model/post_view_model.dart`에 `package:flutter_riverpod/flutter_riverpod.dart` import 추가.
  - `riverpod_generator` 4.x의 네이밍 규칙 변경(`*Notifier` 접미사 제거)에 따라 `lib/main.dart`에서 `asyncPostsGenNotifierProvider` → `asyncPostsGenProvider`로 변경 및 불필요한 null-aware 연산자(`data?.length`, `data?[index]`) 정리.
  - `build_runner`로 `post_model.freezed.dart`, `post_model.g.dart`, `post_view_model.g.dart` 재생성.
- **코드 품질 및 테스트 개선**:
  - `lib/view_model/post_view_model.dart`: `getPosts()` 반환값 누락 경고 수정(`return null;`), `print` → `debugPrint` 변경, 반환 타입 누락 메서드(`add`, `plus`, `remove`, `_fetchPosts`)에 명시적 타입 추가.
  - `test/widget_test.dart`: 존재하지 않던 기본 템플릿(`MyApp`) 테스트를 `ProviderScope` 및 `asyncPostsGenProvider` override를 활용한 `MainApp` 위젯 테스트로 수정 (`flutter test` 통과 확인).
  - `analysis_options.yaml`: 빌드 및 플랫폼 디렉터리 제외 규칙 자동 반영.
- **Android 플랫폼 설정 최신화 (Flutter 3.50.1 기준)**:
  - `android/gradle/wrapper/gradle-wrapper.properties`: Gradle `8.12` → `9.5.0`
  - `android/settings.gradle.kts`: AGP `8.7.3` → `9.3.1`, Kotlin `2.1.0` → `2.4.20`
  - `android/app/build.gradle.kts`: AGP 9 내장 Kotlin 지원에 맞춰 `id("kotlin-android")` 제거, `JavaVersion.VERSION_17` 및 `kotlin { compilerOptions { jvmTarget = JvmTarget.JVM_17 } }` 적용.
  - iOS: `ios/Podfile` 미사용(네이티브 CocoaPods 의존성 없음) 확인.

### 4. 정적 분석 및 테스트 결과
- `flutter analyze`: **에러 0건, 경고 0건** (Flutter 3.47+ `package:flutter/material.dart` deprecated 안내 info 1건만 존재)
- `flutter test`: **1/1 통과**

## 2025-06-21
- Flutter 3.32 (stable) 기준 마이그레이션 및 빌드 확인
- Android, iOS 플랫폼 폴더 최신화
- `freezed` 3.0 마이그레이션
