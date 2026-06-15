# Publishing

This project is designed to publish source code on GitHub while shipping the
compiled mod as a GitHub Release asset.

Generated folders are ignored by Git:

- `build`
- `compiled`
- `parsed`
- `release`
- `.tools`
- `references`

## First-Time GitHub Publish

From the repository root:

```bat
git init
git branch -M main
git add .
git commit -m "Initial open-source release"
git remote add origin https://github.com/YOUR_USERNAME/ZombiesDirector.git
git push -u origin main
```

If you use GitHub CLI:

```bat
gh repo create YOUR_USERNAME/ZombiesDirector --public --source . --remote origin --push
```

## Build Release Asset

```bat
clean.ps1
package_release.bat
powershell -NoProfile -Command "Get-FileHash .\release\ZombiesDirector-1.0.0.zip -Algorithm SHA256"
```

## Create GitHub Release

With GitHub CLI:

```bat
gh release create v1.0.0 release\ZombiesDirector-1.0.0.zip --title "Zombies Director 1.0.0" --notes-file docs\GITHUB_RELEASE.md
```

Without GitHub CLI:

1. Push the repository to GitHub.
2. Open the repository in a browser.
3. Go to Releases.
4. Draft a new release.
5. Tag: `v1.0.0`.
6. Title: `Zombies Director 1.0.0`.
7. Upload `release\ZombiesDirector-1.0.0.zip`.
8. Paste the SHA-256 hash in the release notes.

## Update Existing Release

```bat
package_release.bat
gh release upload v1.0.0 release\ZombiesDirector-1.0.0.zip --clobber
```

## Pre-Push Check

```bat
verify_project.ps1
build.bat -BuildType Release
package_release.bat
git status --short
```
