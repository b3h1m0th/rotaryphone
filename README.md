# rotary-phone

## Static APK decompilation

The repository includes `lxt.apk` and a small wrapper for running common static
Android decompilers. Install [JADX](https://github.com/skylot/jadx) and
[Apktool](https://github.com/iBotPeaches/Apktool) locally and make their
commands available on your `PATH`. The repository does not bundle third-party
executables.

From the repository root:

```bash
chmod +x tools/decompile-apk.sh
./tools/decompile-apk.sh
```

This runs both tools and writes results under `build/decompiled/jadx` and
`build/decompiled/apktool`. Run only one tool, choose another APK, or change
the output location with:

```bash
./tools/decompile-apk.sh jadx
./tools/decompile-apk.sh apktool --input path/to/app.apk --out /tmp/app-output
```

This performs static analysis; it does not install or run the APK. Treat APKs
and decompiled output as untrusted, and review generated files before sharing
or committing them. Generated output under `build/decompiled/` is ignored by
Git.
