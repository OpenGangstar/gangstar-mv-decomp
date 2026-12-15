# GS3DStuff::SetDebugDataVisible checkpoint (C1, blocked)

- Symbol: `_ZN9GS3DStuff19SetDebugDataVisibleEPN6glitch5scene10ISceneNodeEi`,
  retail 0x28e851 (Thumb), 40 bytes. Static; recursive over the child list at node+0xf4
  (child hook at +4, null-checked container_of). The visibility update is compiled out.
- Flags: standard Miami Thumb set, GCC 4.4.0.

## Attempt 1

`tryunit.py` refuses it: "relocation touches symbol ... ARM type 10 ... unsupported by
this verifier". The function calls itself, and a call that targets the selected symbol
can be neither verified nor bound as an external_functions entry.

Object diff (diagnostic only): ours tests `it != head` before entering the loop
(`cmp r4, r5; beq`), while retail branches straight to the bottom test (`b.n`). Our
body is otherwise identical: 42 bytes with padding, against 40.

## Next hypothesis

The verifier needs self-call support. For the loop shape, try a `while` loop whose
`it` is advanced through a temporary, or a `goto` into the test, so that the loop is
not header-copied.
