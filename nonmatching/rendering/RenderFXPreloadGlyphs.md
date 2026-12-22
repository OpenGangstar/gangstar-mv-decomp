# RenderFX::PreloadGlyphs(unsigned short*, int, ...) (0x3b2cc0, 480 B), nonmatching

Source: `RenderFXPreloadGlyphs.cpp`, adapted from WCH menufx.cpp. Flag:
`-fstack-protector`. The harness was not run.

Local opcode diff: 219 against 219 instructions, 38 lines. Two causes
remain:
- **Spill slots.** The GOT base and the filter_info address swap slots:
  retail uses sp+12 and sp+16, ours sp+16 and sp+12. That accounts for 30
  lines.
- **Cold-block order.** The inline tu_string destructor's free_internal
  block comes before the blur conversion blocks in retail, and after them
  in ours. That accounts for 8 lines.

Layout facts that were needed:
- font is 136 bytes;
- tu_string is 20 bytes, which is what puts the frame locals at retail's
  offsets;
- the player pointer is loaded before `operator new`;
- the max blur is written as `!(x > y) ? y : x`.

Variants tried with no gain:
- `__builtin_expect` either way on the tu_string free and on the blur
  compare;
- if/else blur;
- a named temporary for the name;
- moving the bounds declaration;
- moving the context load.
