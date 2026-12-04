import unittest
from pathlib import Path


class TestVersion(unittest.TestCase):

    def test_version(self):
        version = Path("VERSION").read_text().strip()
        html = Path("app/index.html").read_text()

        self.assertIn(
            f"<h2>Versão {version}</h2>",
            html,
            "A versão do HTML não corresponde ao arquivo VERSION"
        )


if __name__ == "__main__":
    unittest.main()

