import subprocess
import sys
import unittest
from pathlib import Path

import yaml

CONVERTER = Path(__file__).with_name("kitty_to_yaml.py")


class KittyToYamlTests(unittest.TestCase):
    def test_preserves_distinct_link_and_underline_colors(self) -> None:
        result = subprocess.run(
            [sys.executable, str(CONVERTER)],
            input="foreground #112233\nunderline_color #27408a\nurl_color #0087bd\n",
            capture_output=True,
            text=True,
        )
        self.assertEqual(result.returncode, 0, msg=result.stderr)
        self.assertEqual(
            yaml.safe_load(result.stdout),
            {"foreground": "#112233", "underline": "#27408a", "link": "#0087bd"},
        )
        self.assertEqual(result.stderr, "")


if __name__ == "__main__":
    unittest.main()
