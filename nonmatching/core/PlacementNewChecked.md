# operator new(unsigned, void*, unsigned) (_ZnwjPvj, 0x510908, 64 B): exact, blocked by a TU rule

Source: `PlacementNewChecked.cpp`. The retail file is thread.cpp (STT_FILE #38254). No credit.

The function is exact after linking. On 2026-12-24 a trial unit `tu-thread` passed tryunit:

    EXACT tu-thread _ZnwjPvj size=64 sha256=7e74249ba6896f5e10913caa674b66a62ad2a34fa35dc3ebb1ac6da5e23f8b43

Its settings were `miami_tu_v1` with the flags of `tu-vox`, `kept_weak` for the function,
`external_functions` for `glf::Assert` (0x515a9d), GOT slot 0x674068 for the flag, `.rodata.str1.4` at
0x5e0720 (72 B) and the extra definition `_ZZnwjPvjE14isIgnoreAssert`.

`check_repository` refuses the unit:

    tu-thread: extra _ZZnwjPvjE14isIgnoreAssert belongs to MemoryProfiler.cpp#38238, not thread.cpp#38254

The flag is a WEAK byte in `.bss` at 0xae0185. `config/tu-data.tsv` gives MemoryProfiler.cpp the run
0xae0178..0xae0188, which reaches from that file's `vHalf` (12 bytes) to the next local anchor
(console.cpp). WEAK bytes carry no file marker, so the last four bytes of the run, 0xae0184 (the flag of
`glf::ThreadMgr::Add`) and 0xae0185 among them, have no evidence of their own. thread.cpp is the likely
owner, because the linker kept its copy of the function.

`foreign_comdats` would be the other way to declare the byte, but `check_comdat_copy` in
`tools/got_generic.py` refuses NOBITS objects, and the exception list may only shrink.

Needed: a tool or table rule for WEAK `.bss` bytes that no anchor owns, or NOBITS support in
`foreign_comdats`. The source needs no change.

Attempts: 1 form (the trial unit used the same function).
