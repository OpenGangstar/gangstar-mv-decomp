import unittest

from tools.build import check_bytes
from tools.project import digest


class BuildDiagnosticsTests(unittest.TestCase):
    def setUp(self):
        self.expected = bytes.fromhex("01207047")
        self.record = {"size": len(self.expected), "sha256": digest(self.expected)}

    def test_retail_mismatch_reports_first_byte_and_sizes(self):
        with self.assertRaisesRegex(
            ValueError, r"test: compiled bytes differ from retail at \+0x1: expected 0x20, got 0x21"
        ):
            check_bytes("test", "compiled", bytes.fromhex("0121ff47"), self.record,
                        lambda: self.expected)

    def test_truncated_equal_prefix_reports_size(self):
        with self.assertRaisesRegex(ValueError, "expected size 4, actual size 3"):
            check_bytes("test", "linked", self.expected[:3], self.record,
                        lambda: self.expected)

    def test_hash_only_ci_reports_hashes(self):
        changed = bytes.fromhex("02207047")
        with self.assertRaisesRegex(ValueError, f"{self.record['sha256']}.*{digest(changed)}"):
            check_bytes("test", "compiled", changed, self.record)
