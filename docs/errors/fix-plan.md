# GitHub Actions Workflow - Fix Plan

**Date:** 2026-07-14  
**Project:** Katariya Jewellery Native Flutter  
**Status:** Issues Identified and Documented

## Issues Found

### 1. **CRITICAL: APK Upload Path Mismatch**
- **Problem:** Workflow looks for APK at `build/app/outputs/release/app-release.apk`
- **Actual Location:** `build/app/outputs/flutter-apk/app-release.apk`
- **Impact:** Artifact upload fails silently
- **Status:** ⚠️ BLOCKS artifact and release creation

### 2. **WARNING: Gradle Version Outdated**
- **Current:** 8.12.0
- **Required:** ≥8.14.0
- **Location:** `android/gradle/wrapper/gradle-wrapper.properties`
- **Status:** ⚠️ Will be dropped from Flutter support soon

### 3. **WARNING: Android Gradle Plugin Outdated**
- **Current:** 8.9.1
- **Required:** ≥8.11.1
- **Location:** `android/settings.gradle` (plugins block)
- **Status:** ⚠️ Will be dropped from Flutter support soon

### 4. **WARNING: Kotlin Version Outdated**
- **Current:** 2.1.0
- **Required:** ≥2.2.20
- **Location:** `android/settings.gradle` (org.jetbrains.kotlin.android plugin)
- **Status:** ⚠️ Will be dropped from Flutter support soon

### 5. **DEPRECATION: Node.js 20**
- **Problem:** GitHub Actions deprecated Node 20, running on Node 24
- **Actions affected:** actions/checkout@v4, actions/setup-java@v4, actions/upload-artifact@v4
- **Status:** ℹ️ Warnings only, still works but should update

---

## Fix Tasks

### Task 1: Fix APK Upload Path in Workflow
**File:** `.github/workflows/build-android-apk.yml`

Change artifact upload path from:
```yaml
path: build/app/outputs/release/app-release.apk
```

To:
```yaml
path: build/app/outputs/flutter-apk/app-release.apk
```

**Result:** APK artifacts will upload successfully.

---

### Task 2: Update Gradle Wrapper Version
**File:** `android/gradle/wrapper/gradle-wrapper.properties`

Current:
```properties
distributionUrl=https\://services.gradle.org/distributions/gradle-8.12.0-all.zip
```

Update to:
```properties
distributionUrl=https\://services.gradle.org/distributions/gradle-8.14.0-all.zip
```

**Result:** Removes Gradle version warning.

---

### Task 3: Update Android Gradle Plugin Version
**File:** `android/settings.gradle`

Find the plugins block:
```gradle
plugins {
    id "com.android.application" version "8.9.1" apply false
    id "org.jetbrains.kotlin.android" version "..." apply false
}
```

Change to:
```gradle
plugins {
    id "com.android.application" version "8.11.1" apply false
    id "org.jetbrains.kotlin.android" version "..." apply false
}
```

**Result:** Removes Android Gradle Plugin version warning.

---

### Task 4: Update Kotlin Version
**File:** `android/settings.gradle`

In the plugins block, update Kotlin version:
```gradle
id "org.jetbrains.kotlin.android" version "2.1.0" apply false
```

To:
```gradle
id "org.jetbrains.kotlin.android" version "2.2.20" apply false
```

**Result:** Removes Kotlin version warning.

---

### Task 5: Update GitHub Actions to Use Node 24 Compatible Versions
**File:** `.github/workflows/build-android-apk.yml`

Update action versions to latest Node 24 compatible releases:

**Option A: Update to latest versions (recommended)**
- `actions/checkout@v4` → `actions/checkout@v5` (if available)
- `actions/setup-java@v4` → `actions/setup-java@v5` (if available)
- `actions/upload-artifact@v4` → `actions/upload-artifact@v5` (if available)

**Option B: Keep current but add environment variable**
Add to workflow:
```yaml
env:
  ACTIONS_ALLOW_USE_UNSECURE_NODE_VERSION: true
```

**Recommendation:** Use Option A (update to latest versions).

---

## Expected Results After Fixes

✅ APK uploads successfully to artifacts  
✅ GitHub Releases created with APK attached  
✅ No Gradle deprecation warnings  
✅ No Kotlin deprecation warnings  
✅ No Node.js deprecation warnings  
✅ Workflow fully compatible with current GitHub Actions runners  

---

## Testing Verification

After applying all fixes:
1. Push to `master` → Build job should complete with green checkmarks
2. Artifact "katariya-jewellery-release" should appear in Artifacts section
3. Push version tag (e.g., `v1.0.0`) → Release job creates GitHub Release with APK
4. No warnings in workflow logs (except Node 24 deprecation notices which are informational)

---

## Priority

| Priority | Issue | Impact |
|----------|-------|--------|
| 🔴 CRITICAL | APK path mismatch | Blocks artifact upload |
| 🟡 HIGH | Gradle version | Will be unsupported soon |
| 🟡 HIGH | AGP version | Will be unsupported soon |
| 🟡 HIGH | Kotlin version | Will be unsupported soon |
| 🟢 LOW | Node.js 20 | Deprecated but works |

---

## Summary

**Total Fixes Needed:** 5  
**Estimated Effort:** 30 minutes  
**Complexity:** Low (all are dependency version updates)  
**Risk Level:** Low (no breaking changes, all updates are backward compatible)

Ready to proceed with fixes?
