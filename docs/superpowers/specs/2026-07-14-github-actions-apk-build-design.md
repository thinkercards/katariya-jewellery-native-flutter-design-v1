# GitHub Actions APK Build Workflow Design

**Date:** 2026-07-14  
**Project:** Katariya Jewellery Native Flutter  
**Status:** Design Complete

## Overview

Automated GitHub Actions workflow to build release APK on every `master` push and create GitHub Releases with APK artifacts on version tags.

## Goals

- Provide developers instant unsigned release APK for testing (via workflow artifacts)
- Create formal GitHub Releases for versioned releases (via tags)
- Automate build process to reduce manual overhead
- Maintain clean separation between development builds and release artifacts

## Approach

Single workflow file with two jobs:
1. **Build Job** — runs on every `master` push
2. **Release Job** — runs on version tags, depends on Build Job

This enables fast developer feedback while preparing for eventual Play Store distribution.

## Architecture

### Workflow File: `.github/workflows/build-android-apk.yml`

**Trigger Events:**
- `push: branches: [master]` → Build job only
- `push: tags: ['v*']` → Both Build and Release jobs (sequential)

### Job 1: Build (Runs on `ubuntu-latest`)

**Steps:**

1. **Checkout Code**
   - Action: `actions/checkout@v4`
   - Purpose: Clone repo into runner

2. **Setup Java 17**
   - Action: `actions/setup-java@v4`
   - Version: 17 (required by Gradle for Android builds)
   - Purpose: Gradle dependency

3. **Setup Flutter SDK**
   - Action: `subosito/flutter-action@v2`
   - Channel: `stable`
   - Purpose: Install Flutter toolchain

4. **Get Dependencies**
   - Command: `flutter pub get`
   - Purpose: Fetch pub packages

5. **Build Release APK**
   - Command: `flutter build apk --release`
   - Flags: `--release` for optimized unsigned APK
   - Output: `build/app/outputs/release/app-release.apk`
   - Duration: ~10-15 minutes

6. **Upload Artifact**
   - Action: `actions/upload-artifact@v4`
   - Artifact name: `katariya-jewellery-release`
   - Path: `build/app/outputs/release/app-release.apk`
   - Retention: 30 days (GitHub default)
   - Purpose: Make APK downloadable from workflow run

**Error Handling:**
- If any step fails (e.g., Gradle error, Flutter build error), workflow stops and marks as failed
- Error logs visible in workflow run details
- Artifact not uploaded on failure
- Developers notified via email/GitHub UI

**Artifact Lifecycle:**
- Created on every successful `master` push
- Downloadable from "Artifacts" section in workflow run
- Auto-deleted after 30 days
- Useful for testing, not long-term storage

### Job 2: Release (Runs on `ubuntu-latest`, depends on Build)

**Triggers Only On:**
- `push: tags: ['v*']` (e.g., `v1.0.0`, `v1.1.2`)

**Steps:**

1. **Download Build Artifact**
   - Action: `actions/download-artifact@v4`
   - Download the APK created by Build job
   - Purpose: Retrieve built APK for release

2. **Create GitHub Release**
   - Action: `softprops/action-gh-release@v1`
   - Tag: Extracted from git tag (e.g., `v1.0.0`)
   - Release name: Same as tag (e.g., `v1.0.0`)
   - Body: Auto-generated message (e.g., "Release APK for v1.0.0")
   - Files: APK artifact attached
   - Draft: `false` (published immediately)
   - Prerelease: `false` (marked as stable release)
   - Purpose: Create downloadable release for end users

**Result:**
- Release appears on GitHub Releases page
- APK downloadable by link
- Automatically discoverable in GitHub API
- Permanent storage (does not auto-delete)

## Workflow: How Developers Use It

### For Development (Every Commit)

1. Push to `master`: `git push origin master`
2. GitHub Actions automatically builds APK
3. Workflow run appears in Actions tab
4. Download APK artifact from workflow run
5. Install on device: `adb install path/to/apk`

### For Release (New Version)

1. Bump version (optional, for semantic versioning)
2. Create git tag: `git tag v1.0.0`
3. Push tag: `git push origin v1.0.0`
4. GitHub Actions builds APK + creates Release
5. Release appears on GitHub Releases page
6. Share release link with stakeholders/users

## Configuration Details

### APK Type: Unsigned Release Build

- **Unsigned:** No production certificate (can be added later via secrets)
- **Release build:** Optimized, minified, smaller file size (~40-50MB typically)
- **Suitable for:** Testing, distribution preparation
- **Not suitable for:** Play Store submission (requires signing)

**Future signing:** When ready for Play Store:
- Add keystore file to GitHub Secrets
- Add signing configuration to workflow
- APK will be signed automatically

### Retention Policies

- **Development artifacts (master builds):** 30 days (auto-delete)
  - Reason: Frequent, short-term testing
- **Release artifacts (tag builds):** Permanent (GitHub Releases)
  - Reason: Versioned, long-term reference

## Success Criteria

✓ Build completes in <20 minutes  
✓ APK artifact downloadable from workflow run  
✓ Release created automatically on version tags  
✓ Release contains APK and tag information  
✓ Failure notifications work (email/UI)  
✓ No manual intervention required after push  

## Dependencies

- Flutter SDK (handled by action)
- Java 17 (handled by action)
- Gradle (bundled in Flutter)
- GitHub Actions secrets (none required for unsigned build)

## Future Extensions

- **APK signing:** Add keystore to secrets, configure signing in workflow
- **Automatic versioning:** Bump version from tag automatically
- **Release notes:** Auto-generate from commit messages
- **Multiple architectures:** Build ARM64, ARM32, x86 separately
- **App Bundle:** Add `flutter build appbundle` for Play Store submission
- **Testing:** Add `flutter test` step before building

## Scope: Out of Scope

- Play Store submission (requires signed APK + metadata)
- Automated version bumping (manual for now)
- Slack/email notifications (can add via workflow)
- iOS build (separate workflow if needed)
- Web build (separate workflow if needed)

## File Structure (Post-Implementation)

```
.github/
└── workflows/
    └── build-android-apk.yml    ← New: GitHub Actions workflow

build/
└── app/
    └── outputs/
        └── release/
            └── app-release.apk  ← Generated artifact

docs/
└── superpowers/
    └── specs/
        └── 2026-07-14-github-actions-apk-build-design.md  ← This doc
```

## Implementation Steps

1. Create `.github/workflows/build-android-apk.yml`
2. Add workflow YAML (see Section 3 below)
3. Commit and push to `master`
4. Verify first build in Actions tab
5. Test by pushing a tag (e.g., `v1.0.0`)
6. Verify Release created with APK

## Testing the Workflow

**Before release:**
1. Push to `master` and confirm artifact uploads
2. Download artifact, test on device
3. Create test tag: `git tag v0.0.1-test`
4. Push tag: `git push origin v0.0.1-test`
5. Confirm Release created with APK
6. Delete test tag: `git tag -d v0.0.1-test && git push --delete origin v0.0.1-test`

---

## Next Steps

1. **Spec Review:** User reviews this document
2. **Implementation Plan:** Write detailed implementation steps
3. **Execution:** Create workflow file and push to GitHub
4. **Verification:** Confirm first build and release work
