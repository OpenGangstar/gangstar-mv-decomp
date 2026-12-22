import unittest

from tools import check_repository as c


class RepositoryInlineAssemblyTests(unittest.TestCase):
    """Inline assembly is rejected in every source, whatever its verification mode."""

    def test_asm_statements_are_rejected(self):
        for text in ('void f() { __asm__("bx lr"); }\n',
                     'void f() { asm volatile("nop"); }\n',
                     '__asm__(".thumb\\nbx lr");\n',
                     'typedef char t[sizeof("/*")]; void f(){ __asm__("bx lr"); } char u[] = "*/";\n'):
            with self.subTest(text=text), self.assertRaises(SystemExit):
                c.check_inline_assembly("src/game/x.cpp", text)

    def test_function_declaration_labels_pass(self):
        c.check_inline_assembly("src/game/x.cpp", 'int helper(int) __asm__("_Z6helperi.clone.1");\n')

    def test_variable_label_needs_allowlist(self):
        text = ('extern int x\n    __asm__("_ZL18s_billboardFactory") '
                '__attribute__((visibility("hidden")));\n')
        c.check_inline_assembly("src/game/meta/ItemSetupSceneNode.cpp", text)
        with self.assertRaises(SystemExit):
            c.check_inline_assembly("src/game/other.cpp", text)


if __name__ == "__main__":
    unittest.main()


class UnitSourceCheckTests(unittest.TestCase):
    """build.check_unit_source runs for every verification mode."""

    def fake_tool(self, expanded, deps="x.o: src/game/x.cpp\n"):
        class Result:
            def __init__(self, stdout):
                self.stdout = stdout

        def tool(*args, **kwargs):
            return Result(expanded if "-E" in args else deps)
        return tool

    def spec(self, flags=("-O2", "-mthumb")):
        return {"source": "src/game/x.cpp", "flags": list(flags)}

    def test_token_pasted_asm_is_caught_after_preprocessing(self):
        from tools import build
        with self.assertRaises(SystemExit):
            build.check_unit_source(self.spec(), self.fake_tool('void f(){ __asm__("bx lr"); }\n'))

    def test_pch_dependency_is_rejected(self):
        from tools import build
        with self.assertRaisesRegex(ValueError, "precompiled"):
            build.check_unit_source(self.spec(), self.fake_tool("int f();\n", "x.o: src/game/foo.h.gch\n"))

    def test_flags_are_checked_in_every_mode(self):
        from tools import build
        build.check_unit_source(self.spec(("-O2", "--param", "max-grow-copy-bb-insns=5", "-x", "c++")),
                                self.fake_tool("int f();\n"))
        for flags in (("-fdirectives-only",), ("--param", "x"), ("-x", "assembler")):
            with self.subTest(flags=flags), self.assertRaises(ValueError):
                build.check_unit_source(self.spec(flags), self.fake_tool("int f();\n"))

    def test_loose_allowlist_cannot_hide_a_second_label(self):
        text = ('extern int x __asm__("_ZL18s_billboardFactory") '
                '__attribute__((visibility("hidden"))), y __asm__("evil") __attribute__((used));\n')
        with self.assertRaises(SystemExit):
            c.check_inline_assembly("src/game/meta/ItemSetupSceneNode.cpp", text)
