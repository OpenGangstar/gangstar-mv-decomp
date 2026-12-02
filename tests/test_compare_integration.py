"""Run the full comparison CLI on original synthetic ARM libraries."""

import importlib.util
import json
import os
import shutil
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

from tools.project import digest

PREFIX = os.environ.get("ARM_PREFIX", "arm-eabi-")
READY = (all(shutil.which(PREFIX + name) for name in ("as", "ld", "c++filt"))
         and importlib.util.find_spec("capstone") is not None)

FIXTURE = """\
.syntax unified
.thumb
.text
.local fixture_dependency
.type fixture_dependency, %function
.thumb_func
fixture_dependency:
    bx lr
.size fixture_dependency, .-fixture_dependency
.space {padding}
.global fixture_branch
.type fixture_branch, %function
.thumb_func
fixture_branch:
    push {{lr}}
    bl fixture_dependency
    pop {{pc}}
.size fixture_branch, .-fixture_branch
.global fixture_shape
.type fixture_shape, %function
.thumb_func
fixture_shape:
    movs r0, #{value}
    b 1f
    movs r1, #1
1:
    movs r2, #2
    movs r3, #3
    movs r4, #4
    movs r5, #5
    bx lr
.size fixture_shape, .-fixture_shape
"""


@unittest.skipUnless(READY or os.environ.get("REQUIRE_ARM_COMPARE_FIXTURE") == "1",
                     "needs ARM binutils and Capstone")
class CompareIntegrationTests(unittest.TestCase):
    def test_real_elf_cli_compares_branch_and_shape(self):
        self.assertTrue(READY, "ARM binutils and Capstone must be available")
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)

            def build(name, padding, value):
                asm = root / f"{name}.s"
                asm.write_text(FIXTURE.format(padding=padding, value=value), encoding="ascii")
                obj = asm.with_suffix(".o")
                image = asm.with_suffix(".so")
                subprocess.run([PREFIX + "as", "-march=armv5te", "-o", obj, asm], check=True)
                subprocess.run([PREFIX + "ld", "-shared", "-o", image, obj], check=True)
                return image

            source = build("source", 2, 17)
            target = build("target", 6, 83)
            report_path = root / "report.json"
            subprocess.run([
                sys.executable, "-m", "tools.compare_elf", source, target,
                "--source-sha256", digest(source.read_bytes()),
                "--target-sha256", digest(target.read_bytes()),
                "--normalize-branches", "--instruction-shape",
                "--demangler", PREFIX + "c++filt", "--output", report_path,
            ], check=True, capture_output=True)
            report = json.loads(report_path.read_bytes())

        by_name = {name: row for row in report["comparisons"]
                   for name in report["target_functions"][row["target"]]["symbols"]}
        branch = by_name["fixture_branch"]
        self.assertEqual(branch["classification"], "branch_normalized")
        edges = report["target_functions"][branch["target"]]["branch_edges"]
        self.assertEqual([edge["aliases"] for edge in edges], [["fixture_dependency"]])
        shape = by_name["fixture_shape"]
        self.assertEqual(shape["classification"], "shape")
        self.assertEqual(shape["instruction_shape"]["similarity"], 1.0)
        self.assertEqual(by_name["fixture_dependency"]["classification"], "exact")
