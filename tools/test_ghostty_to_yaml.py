import subprocess
import sys
import unittest
from pathlib import Path

import yaml

CONVERTER = Path(__file__).with_name("ghostty_to_yaml.py")


def convert(config: str) -> subprocess.CompletedProcess[str]:
    return subprocess.run(
        [sys.executable, str(CONVERTER)], input=config, capture_output=True, text=True
    )


class GhosttyToYamlTests(unittest.TestCase):
    def test_optional_whitespace_preserves_colors_and_palette_indices(self) -> None:
        for sep in (" = ", "= ", "=", "  = ", "=\t"):
            with self.subTest(separator=sep):
                result = convert(
                    f"background{sep}#112233\n"
                    f"palette{sep}0=#445566\n"
                    f"palette{sep}15=#abcdef\n"
                )
                self.assertEqual(result.returncode, 0, msg=result.stderr)
                self.assertEqual(
                    yaml.safe_load(result.stdout),
                    {"background": "#112233", "color_01": "#445566", "color_16": "#abcdef"},
                )

    def test_incomplete_palette_does_not_drop_later_colors(self) -> None:
        result = convert("palette=bad\nforeground=#abcdef\n")
        self.assertEqual(result.returncode, 0, msg=result.stderr)
        self.assertIn("palette", result.stderr)
        self.assertEqual(yaml.safe_load(result.stdout), {"foreground": "#abcdef"})


if __name__ == "__main__":
    unittest.main()
