# ASprite::ASprite(const char*) C2/C1 (nonmatching)

- Symbols: `_ZN7ASpriteC2EPKc` 0x364870 and `_ZN7ASpriteC1EPKc` 0x364b28,
  696 bytes each (identical bodies), area rendering. Adapted from WCH
  ASprite.cpp.
- Flags: `-fstack-protector`.
- Attempts: 4 of 6. Best: 700/696 bytes each, diff_bytes=396,
  non_reloc_diff=292. The structure matches; only register allocation in the
  texture-name tail differs.
- Miami behaviour:
  - first opens `<name>` and falls back to `<base>_hi.bsprite` when the
    first stream is empty;
  - allocates with `CustomAlloc(size, __FILE__, 274, 2)` and drops the
    stream;
  - the texture is a `boost::intrusive_ptr<ITexture>` at +12.
  - Only the bmp assignment is inlined. png/tga/psd call the out-of-line
    weak `intrusive_ptr::operator=` (0x363e24). The draft declares
    operator= without a body and writes the bmp copy-and-swap explicitly.
  - When the stream is null, retail jumps straight into the png fallback
    with uninitialised indices. The draft keeps the index variables
    outside the `if (stream)` block to get the same layout.
- Remaining differences:
  - Retail keeps `textureName` (sp+292) live in r4 and the indices
    ext+1/+2/+3 in r5/sl/fp, with ext+4 spilled to sp+4. It also spills
    `&texture` and the temporary's address to sp+12 and sp+8.
  - The draft rematerialises `sp+292`, puts ext+1 in fp, and spills
    ext+2/ext+3.
  - Reversing the declaration order of the index locals only changed spill
    slots.
