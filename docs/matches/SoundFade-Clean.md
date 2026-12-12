# SoundFade::Clean

The Thumb entry at `0x36b315` covers 36 bytes beginning at `0x36b314`.
The 28 bytes of instructions delete the gain array when the pointer is
non-null, then clear the pointer on both paths. Two literal words follow.

The isolated declaration follows `src/game/vehicles/CarSounds.cpp` from
West Coast Hustle revision `69988911f45f44aa0abe5305ed57be7161e1d984`.
The float element type and static method declaration follow that source.
The Miami instructions alone cannot establish the element type or full
class layout. Each translation unit uses its own partial declaration.

## Original-address link

The first GCC 4.4.0 object agrees on all 24 bytes outside its three
four-byte REL sites. GNU ld resolves the call at offset 16 directly to
the native Thumb array delete helper `_ZdaPv` at `0x281419`. The GOT
base literal at offset 28 uses PC `0x36b31e` to reach `0x673b88`.
The index at offset 32 selects slot `0x675b44`. Its RELATIVE relocation
points to the four-byte `s_fadeGains` pointer at `0xaa944c` in writable
retail NOBITS. The link uses absolute metadata for this storage and the
helper. Neither dependency contributes code or data credit.

All 36 linked bytes match retail SHA-256
`82dd1bcdde050c798ee1f3c2aeb4fcadf6b21fb143fdf1afb1eda72a0eb74db0`.
Raw Objdiff reported unsupported implicit ARM relocation 25 and produced
no score. The linked diagnostic comparison scored 100% on both sides
across 15 identical rows, including both literal words. The extracted
view is only for comparison. Loader and ownership checks use the intact
normal link and its map.

The preliminary view controller stopped because it expected five empty-load
warnings and received four. Independent full-container review accepted the
retained comparison view, and a separate CLI-only run preserved that stopped
receipt. Fresh production compilation, recording, rebuild and retail-free
replay subsequently reproduced all 36 selected bytes and the complete products.
See [cohort 191 validation](../MATCHES.md#cohort-191-local-record-and-focused-comparison).
