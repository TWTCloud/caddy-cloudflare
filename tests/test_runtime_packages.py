"""Exercise the Dockerfile's runtime guard without Docker, APK, or network access."""
import os
from pathlib import Path
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
PACKAGES = ("busybox", "busybox-binsh", "ssl_client", "libcrypto3", "libssl3")


def runtime_upgrade():
    runtime = (ROOT / "Dockerfile").read_text().rsplit("\nFROM ", 1)[1]
    lines = iter(runtime.splitlines())
    for line in lines:
        if line.startswith("RUN "):
            command = line[4:]
            while command.endswith("\\"):
                command = command[:-1] + next(lines)
            if "apk upgrade" in command:
                return command
    raise AssertionError("runtime upgrade instruction is missing")


class RuntimePackageTests(unittest.TestCase):
    def run_guard(self, mode="fixed", package=""):
        with tempfile.TemporaryDirectory() as directory:
            apk = Path(directory) / "apk"
            apk.write_text(r"""#!/bin/sh
case "$1" in
  upgrade) [ "$CADDY_FIXTURE_MODE" != upgrade-failed ] ;;
  info)
    [ "$#" = 2 ] && [ "$2" = -v ] || exit 2
    [ "$CADDY_FIXTURE_MODE" != info-failed ] || exit 2
    for package in busybox busybox-binsh ssl_client libcrypto3 libssl3; do
      case "$package" in
        busybox|busybox-binsh|ssl_client) version=1.37.0-r32 ;;
        libcrypto3|libssl3) version=3.5.10-r0 ;;
      esac
      [ "$CADDY_FIXTURE_MODE" != newer ] || version=99.0.0
      if [ "$CADDY_FIXTURE_PACKAGE" = "$package" ]; then
        case "$CADDY_FIXTURE_MODE" in
          missing) continue ;;
          old) version=0.1.0 ;;
        esac
      fi
      printf '%s-%s\n' "$package" "$version"
    done
    ;;
  version)
    [ "$CADDY_FIXTURE_MODE" != compare-failed ] || exit 2
    case "$3" in
      0.1.0) printf '<\n' ;;
      99.0.0) printf '>\n' ;;
      *) [ "$3" = "$4" ] || exit 2; printf '=\n' ;;
    esac
    ;;
  *) exit 2 ;;
esac
""")
            apk.chmod(0o755)
            return subprocess.run(
                ["/bin/sh", "-c", runtime_upgrade()],
                env={
                    **os.environ,
                    "PATH": f"{directory}:{os.environ['PATH']}",
                    "CADDY_FIXTURE_MODE": mode,
                    "CADDY_FIXTURE_PACKAGE": package,
                },
                capture_output=True,
                text=True,
                timeout=5,
            )

    def test_fixed_and_newer_versions_are_accepted(self):
        for mode in ("fixed", "newer"):
            with self.subTest(mode=mode):
                result = self.run_guard(mode)
                self.assertEqual(result.returncode, 0, result.stderr)
                self.assertEqual(result.stdout.count("Version APK vérifiée"), 5)

    def test_each_outdated_package_is_rejected(self):
        for package in PACKAGES:
            with self.subTest(package=package):
                result = self.run_guard("old", package)
                self.assertNotEqual(result.returncode, 0)
                self.assertIn(f"Version APK refusée : {package} ", result.stderr)

    def test_each_missing_package_is_rejected(self):
        for package in PACKAGES:
            with self.subTest(package=package):
                self.assertNotEqual(self.run_guard("missing", package).returncode, 0)

    def test_upgrade_or_version_lookup_failure_is_rejected(self):
        for mode in ("upgrade-failed", "info-failed", "compare-failed"):
            with self.subTest(mode=mode):
                self.assertNotEqual(self.run_guard(mode).returncode, 0)


if __name__ == "__main__":
    unittest.main()
