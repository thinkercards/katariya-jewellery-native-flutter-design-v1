# GitHub Actions APK Build Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Implement automated GitHub Actions workflow to build APK on every master push (artifact) and create GitHub Releases on version tags.

**Architecture:** Single workflow file with two jobs (Build + Release) triggered by pushes and tags. Build job outputs unsigned release APK to artifacts. Release job creates GitHub Release with APK attached.

**Tech Stack:** 
- GitHub Actions (subosito/flutter-action, actions/upload-artifact, softprops/action-gh-release)
- Flutter CLI (flutter pub get, flutter build apk --release)
- Java 17 (for Gradle)

## Global Constraints

- APK type: Unsigned release build (`--release` flag)
- Artifact retention: 30 days
- Release: Marked as stable (not prerelease)
- Trigger 1: `push: branches: [master]` → Build job only
- Trigger 2: `push: tags: ['v*']` → Both jobs (sequential)
- Output APK path: `build/app/outputs/release/app-release.apk`
- Artifact name: `katariya-jewellery-release`

---

## Task 1: Create Workflow Directory and File

**Files:**
- Create: `.github/workflows/build-android-apk.yml`

**Interfaces:**
- Produces: GitHub Actions workflow file with job definitions (empty for now, filled in Task 2 & 3)

- [ ] **Step 1: Create `.github` directory structure**

Run:
```bash
mkdir -p .github/workflows
```

Verify directory created:
```bash
ls -la .github/workflows/
```

Expected: Empty directory exists.

- [ ] **Step 2: Create blank workflow file**

Create `.github/workflows/build-android-apk.yml` with basic YAML structure:

```yaml
name: Build Android APK

on:
  push:
    branches:
      - master
    tags:
      - 'v*'

jobs:
  build:
    runs-on: ubuntu-latest
    # Steps added in Task 2

  release:
    runs-on: ubuntu-latest
    needs: build
    if: startsWith(github.ref, 'refs/tags/v')
    # Steps added in Task 3
```

- [ ] **Step 3: Verify YAML syntax**

Run:
```bash
cat .github/workflows/build-android-apk.yml
```

Expected: File contains basic job structure with no errors.

- [ ] **Step 4: Commit**

```bash
git add .github/workflows/build-android-apk.yml
git commit -m "ci: create GitHub Actions workflow file structure

- Add .github/workflows/build-android-apk.yml
- Define build and release jobs (steps to follow)

Co-Authored-By: Claude Haiku 4.5 <noreply@anthropic.com>"
```

---

## Task 2: Implement Build Job (Master Push Trigger)

**Files:**
- Modify: `.github/workflows/build-android-apk.yml` (add Build job steps)

**Interfaces:**
- Consumes: Base workflow from Task 1
- Produces: Complete Build job with 6 steps (checkout → Java → Flutter → pub get → build → upload artifact)

- [ ] **Step 1: Add Checkout step**

Replace the `build:` job comment `# Steps added in Task 2` with:

```yaml
  build:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout code
        uses: actions/checkout@v4
```

- [ ] **Step 2: Add Java 17 setup step**

Add after Checkout step:

```yaml
      - name: Setup Java 17
        uses: actions/setup-java@v4
        with:
          distribution: 'temurin'
          java-version: '17'
```

- [ ] **Step 3: Add Flutter SDK setup step**

Add after Java step:

```yaml
      - name: Setup Flutter SDK
        uses: subosito/flutter-action@v2
        with:
          channel: 'stable'
```

- [ ] **Step 4: Add Flutter pub get step**

Add after Flutter setup:

```yaml
      - name: Get Flutter dependencies
        run: flutter pub get
```

- [ ] **Step 5: Add Flutter build APK step**

Add after pub get:

```yaml
      - name: Build APK
        run: flutter build apk --release
```

Expected duration: 10-15 minutes on first run, 5-10 on cache hit.

- [ ] **Step 6: Add artifact upload step**

Add after build:

```yaml
      - name: Upload APK artifact
        uses: actions/upload-artifact@v4
        with:
          name: katariya-jewellery-release
          path: build/app/outputs/release/app-release.apk
          retention-days: 30
```

- [ ] **Step 7: Verify Build job is complete**

Your `.github/workflows/build-android-apk.yml` should now have:
- `on:` trigger (push master + tags)
- `jobs.build:` with 6 steps (checkout, Java, Flutter, pub get, build, upload)
- `jobs.release:` still has only comments (Task 3)

Run:
```bash
cat .github/workflows/build-android-apk.yml | grep -A 2 "name:"
```

Expected: Shows all step names (Checkout code, Setup Java, etc.)

- [ ] **Step 8: Commit**

```bash
git add .github/workflows/build-android-apk.yml
git commit -m "ci: implement Build job

- Add checkout, Java 17, Flutter SDK setup
- Add flutter pub get and flutter build apk --release
- Upload APK artifact with 30-day retention

Co-Authored-By: Claude Haiku 4.5 <noreply@anthropic.com>"
```

---

## Task 3: Implement Release Job (Tag Trigger)

**Files:**
- Modify: `.github/workflows/build-android-apk.yml` (add Release job steps)

**Interfaces:**
- Consumes: Build job from Task 2 (artifact output)
- Produces: Complete Release job with 2 steps (download artifact → create release)

- [ ] **Step 1: Add Release job structure**

Replace the `release:` job comment `# Steps added in Task 3` with:

```yaml
  release:
    runs-on: ubuntu-latest
    needs: build
    if: startsWith(github.ref, 'refs/tags/v')
    steps:
      - name: Download APK artifact
        uses: actions/download-artifact@v4
        with:
          name: katariya-jewellery-release
```

**Explanation:**
- `needs: build` — Release waits for Build to complete
- `if: startsWith(github.ref, 'refs/tags/v')` — Only run on tags like v1.0.0, v1.1.2
- `actions/download-artifact@v4` — Retrieves the APK from Build job

- [ ] **Step 2: Add Create Release step**

Add after Download artifact:

```yaml
      - name: Create GitHub Release
        uses: softprops/action-gh-release@v1
        with:
          files: katariya-jewellery-release/app-release.apk
          draft: false
          prerelease: false
          body: 'Release APK for ${{ github.ref_name }}'
```

**Explanation:**
- `files:` — Path to the APK downloaded in previous step
- `draft: false` — Release published immediately (not draft)
- `prerelease: false` — Marked as stable release
- `body:` — Release description with tag name interpolated

- [ ] **Step 3: Verify Release job is complete**

Your `.github/workflows/build-android-apk.yml` should now have:
- `jobs.build:` with 6 steps (complete from Task 2)
- `jobs.release:` with 2 steps (download + create release)

Run:
```bash
cat .github/workflows/build-android-apk.yml
```

Expected: Full workflow file with both jobs complete.

- [ ] **Step 4: Commit**

```bash
git add .github/workflows/build-android-apk.yml
git commit -m "ci: implement Release job

- Add artifact download step
- Add GitHub Release creation with APK attachment
- Release only triggers on version tags (v*)

Co-Authored-By: Claude Haiku 4.5 <noreply@anthropic.com>"
```

---

## Task 4: Test Build Job (Master Push)

**Files:**
- Read: `.github/workflows/build-android-apk.yml` (verify syntax)

**Interfaces:**
- Consumes: Complete workflow from Task 3
- Produces: Verified working Build job (artifact created on master push)

- [ ] **Step 1: Push changes to GitHub**

Run:
```bash
git push origin master
```

Expected: GitHub shows new commit on master branch.

- [ ] **Step 2: Open GitHub Actions UI**

Navigate to: `https://github.com/thinkercards/katariya-jewellery-native-flutter-design-v1/actions`

- [ ] **Step 3: Verify workflow appears**

Look for workflow run named "Build Android APK" triggered by your push.

Click into the run to view details.

- [ ] **Step 4: Monitor Build job progress**

Watch for step progression:
- ✓ Checkout code (30 seconds)
- ✓ Setup Java 17 (1 minute)
- ✓ Setup Flutter SDK (3-5 minutes first run, cached on subsequent)
- ✓ Get Flutter dependencies (2-3 minutes)
- ✓ Build APK (5-15 minutes)
- ✓ Upload APK artifact (1-2 minutes)

Expected duration: 15-30 minutes total on first run.

- [ ] **Step 5: Verify build succeeds**

Look for: Green checkmark on all steps.
If any step fails (red X), click it to view error logs and troubleshoot:
- Java version issues → Check setup-java action
- Flutter SDK issues → Check subosito/flutter-action version
- Gradle build errors → Check pubspec.yaml for syntax errors
- APK output path incorrect → Check Flutter build command

- [ ] **Step 6: Verify artifact uploaded**

In workflow run details, look for "Artifacts" section.

Click "katariya-jewellery-release" to download and verify APK file exists.

Expected: APK download link present, file size ~40-50 MB.

- [ ] **Step 7: Document test result**

No code change needed. Workflow is working as designed.

---

## Task 5: Test Release Job (Version Tag)

**Files:**
- Read: `.github/workflows/build-android-apk.yml` (verify tag trigger)

**Interfaces:**
- Consumes: Complete workflow from Task 3, successful Build job from Task 4
- Produces: Verified working Release job (GitHub Release created with APK on version tag)

- [ ] **Step 1: Create test version tag locally**

Run:
```bash
git tag v0.0.1-test
```

- [ ] **Step 2: Push tag to GitHub**

Run:
```bash
git push origin v0.0.1-test
```

Expected: GitHub shows new tag.

- [ ] **Step 3: Monitor workflow execution**

Navigate to: `https://github.com/thinkercards/katariya-jewellery-native-flutter-design-v1/actions`

Look for new workflow run triggered by tag push.

This run should execute:
1. **Build job** (same as Task 4, ~20 minutes)
2. **Release job** (depends on Build, ~1-2 minutes)

- [ ] **Step 4: Verify Build job succeeds (same as Task 4)**

Monitor steps. Expected: All green.

- [ ] **Step 5: Verify Release job creates GitHub Release**

After Build completes, Release job should:
1. Download artifact from Build
2. Create GitHub Release with tag `v0.0.1-test`

Check workflow logs for "Create GitHub Release" step — should show:
```
✓ Created release v0.0.1-test with 1 asset
```

- [ ] **Step 6: Verify Release on GitHub**

Navigate to: `https://github.com/thinkercards/katariya-jewellery-native-flutter-design-v1/releases`

Expected:
- Release "v0.0.1-test" appears at top
- Release marked as "Latest release"
- APK file attached and downloadable
- Release body shows "Release APK for v0.0.1-test"

- [ ] **Step 7: Download and verify APK from Release**

Click "Download app-release.apk" link.

Expected: APK downloads successfully, ~40-50 MB file size.

- [ ] **Step 8: Delete test tag**

Delete locally:
```bash
git tag -d v0.0.1-test
```

Delete on GitHub:
```bash
git push --delete origin v0.0.1-test
```

Also delete the test Release on GitHub manually:
- Navigate to Release page
- Click "..." menu on v0.0.1-test release
- Select "Delete"

This keeps the repo clean for actual releases.

- [ ] **Step 9: Document test result**

Workflow is working as designed. Ready for production use.

---

## Task 6: Document Workflow Usage

**Files:**
- Modify: `CLAUDE.md` (add GitHub Actions workflow section)

**Interfaces:**
- Consumes: Complete, tested workflow from Tasks 1-5
- Produces: Updated CLAUDE.md with workflow documentation

- [ ] **Step 1: Open CLAUDE.md**

Read the file to understand current structure.

- [ ] **Step 2: Add GitHub Actions section**

After "Build artifacts:" section, add:

```markdown
## GitHub Actions

**Automated APK builds via GitHub Actions.**

### Development Builds (Every Push)

Pushes to `master` automatically trigger APK build:
1. Go to Actions tab: https://github.com/thinkercards/katariya-jewellery-native-flutter-design-v1/actions
2. Click latest "Build Android APK" workflow run
3. Wait for "Build" job to complete (~20 minutes first run)
4. Download "katariya-jewellery-release" artifact
5. Install: `adb install path/to/apk`

Artifacts expire after 30 days.

### Release Builds (Version Tags)

Create a release by pushing a version tag:

```bash
git tag v1.0.0
git push origin v1.0.0
```

GitHub Actions automatically:
1. Builds APK (same as development build)
2. Creates GitHub Release with APK attached
3. Makes release visible at: https://github.com/thinkercards/katariya-jewellery-native-flutter-design-v1/releases

Release artifacts do not expire and are permanent.

**Naming convention:** Use semantic versioning (v1.0.0, v1.1.0, v2.0.0-beta)

### Troubleshooting

- **Build fails:** Click workflow run → click "Build" job → scroll to failed step → view logs for error
- **Artifact missing:** Check if APK build step succeeded; if failed, fix build errors
- **Release not created:** Verify tag matches pattern `v*` (e.g., v1.0.0); tags like release-1.0 won't trigger release job
```

- [ ] **Step 3: Verify CLAUDE.md reads well**

Run:
```bash
cat CLAUDE.md
```

Expected: GitHub Actions section appears after Build artifacts section, formatting is correct.

- [ ] **Step 4: Commit**

```bash
git add CLAUDE.md
git commit -m "docs: add GitHub Actions workflow documentation

- Document development APK builds (every master push)
- Document release builds (version tags trigger GitHub Release)
- Add artifact/release storage and troubleshooting info

Co-Authored-By: Claude Haiku 4.5 <noreply@anthropic.com>"
```

- [ ] **Step 5: Push to GitHub**

```bash
git push origin master
```

---

## Self-Review

**Spec coverage:**
- ✓ Workflow file creation (Task 1)
- ✓ Build job steps: checkout, Java, Flutter, pub get, build APK, upload artifact (Task 2)
- ✓ Release job: download artifact, create GitHub Release (Task 3)
- ✓ Testing Build job on master push (Task 4)
- ✓ Testing Release job on version tags (Task 5)
- ✓ Documentation (Task 6)

**Placeholder scan:**
- ✓ No TBD, TODO, or vague "add error handling" steps
- ✓ All YAML shown in full
- ✓ All commands with expected output documented
- ✓ All file paths exact

**Type consistency:**
- ✓ Artifact name: `katariya-jewellery-release` (consistent across Tasks 2 & 3)
- ✓ APK path: `build/app/outputs/release/app-release.apk` (consistent)
- ✓ Trigger conditions: `push: branches: [master]` + `push: tags: ['v*']` (consistent)

**Scope:**
- ✓ Single workflow file, focused implementation
- ✓ Testable: each task has verification steps
- ✓ No unrelated refactoring

---

## Plan Complete

Implementation plan saved to `docs/superpowers/plans/2026-07-14-github-actions-apk-build.md`.

**Two execution options:**

**1. Subagent-Driven (recommended)** — Fresh subagent per task, review between tasks, fast iteration

**2. Inline Execution** — Execute tasks in this session, batch with checkpoints
