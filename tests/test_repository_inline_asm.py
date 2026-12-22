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
