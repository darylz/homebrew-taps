import unittest
from pathlib import Path
from unittest.mock import patch

import update


class ReleaseTests(unittest.TestCase):
    def setUp(self):
        self.verify = patch("update.verify").start()
        self.addCleanup(patch.stopall)

    def release(self, token, version="99.10.0"):
        return dict(tag_name="v" + version, draft=False, prerelease=False, assets=[
            dict(name=name.format(version), digest="sha256:" + str(i) * 64)
            for i, name in enumerate(sorted(set(update.RELEASES[token][1].values())))
        ])

    def test_all_targets_and_idempotence(self):
        for token in update.RELEASES:
            source = Path("Casks", token + ".rb").read_text()
            release = self.release(token)
            changed = update.render(token, source, release)
            self.assertIn('version "99.10.0"', changed)
            self.assertEqual(self.verify.call_count, len(release["assets"]))
            for asset in release["assets"]:
                self.assertIn(asset["digest"][7:], changed)
            self.assertEqual(update.render(token, changed, release), changed)
            release["assets"][0]["digest"] = "sha256:" + "f" * 64
            with self.assertRaises(ValueError):
                update.render(token, changed, release)
            self.verify.reset_mock()

    def test_openbot_platform_checksums(self):
        source = Path("Casks/openbot.rb").read_text()
        release = self.release("openbot")
        assets = {asset["name"]: asset["digest"][7:] for asset in release["assets"]}
        result = update.render("openbot", source, release)
        for key, suffix in [("arm", "arm64.dmg"), ("intel", "x64.dmg"),
                            ("arm64_linux", "arm64.AppImage"), ("x86_64_linux", "x86_64.AppImage")]:
            digest = assets["OpenBot-99.10.0-" + suffix]
            self.assertRegex(result, rf'\b{key}: +"{digest}"')

    def test_invalid_releases(self):
        source = Path("Casks/solomd.rb").read_text()
        for change in [dict(draft=True), dict(prerelease=True), dict(tag_name="v6.0.0-beta"),
                       dict(tag_name="v0.0.1"), dict(assets=[])]:
            with self.assertRaises(ValueError):
                update.render("solomd", source, {**self.release("solomd"), **change})
        release = self.release("solomd")
        release["assets"][1]["digest"] = None
        with self.assertRaises(ValueError):
            update.render("solomd", source, release)
        self.verify.assert_not_called()
