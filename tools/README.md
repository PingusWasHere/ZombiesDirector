# Tools

The main build does not depend on Python. `verify_project.ps1` performs
validation with native PowerShell, and `build.ps1` generates the SHA-256
manifest with .NET cryptography APIs.

The Python utilities are optional development helpers only. They are not called
by the build and are not distributed in the release package.

## Release Build

Use the native wrappers from the repository root:

```bat
build.bat -BuildType Release
package_release.bat
```

The generated ZIP is ignored by Git and should be uploaded as a GitHub Release
asset instead of being committed.
