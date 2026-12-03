# Vehicle::debug

The Miami Thumb symbol `_ZN7Vehicle5debugEPN6glitch5video12IVideoDriverE`
at `0x3481d9` matches its full 220-byte selected extent after normal
linking. This includes 216 instruction bytes and the 50.0f literal at
offset +216. The literal is included in the selected code extent and
adds zero separate data credit.

Fresh Miami Ghidra memory matches the entire selected body. Ghidra
disassembles all 99 Thumb instructions and models all nine direct calls
and four register calls. The function is exported and has no modeled
direct caller. The full body, its literal references and the loaded
primary tables verify the consumed calls and operands.

The routine zero-initializes four 12-byte corner vectors and calls native
`Vehicle::getCollisionRect` with the vector array and margin 50.0f.
It then calls `LevelObject::GetPosition` independently for each corner.
Both Vehicle and LevelObject primary tables resolve slot +92 to the same
native getter. The Vehicle constructor installs the primary address point
eight bytes into its table. The getter receives hidden three-float result
storage in r0 and the node owner in r1. Each call's returned Z is added to
50.0f and stored in its respective corner. The native buffered line
helper takes two corner references in r0/r1 and the white color word
by value in r2. It receives the four edges in order: 0→1, 1→2,
2→3 and 3→0.

The matched WCH counterpart at `0x30b12d` is 256 bytes.
`Vehicle.cpp:2077`, `Vector3.h` and the color interface at commit
`69988911f45f44aa0abe5305ed57be7161e1d984` provide the corner construction,
per-corner position reads and four white edges. WCH draws through the
video driver. Miami uses the native `GS3DStuff::draw3DLineBuffered` calls
and leaves the driver argument unused in this body. The source retains
the WCH MIT and Irrlicht notices. It models the consumed virtual prefix
and value ABI. Full SDK inheritance, class layouts, exact local
declarations and ODR identity remain unresolved.

One default-flags C++ probe produced the full 220-byte Thumb symbol.
All 184 bytes outside the nine direct-call relocations and all four
register BLX opcodes matched. The GCC invocation exited successfully and
retained 604 bytes of diagnostics from one internally recovered
Cygwin fork. The default link resolves five Thumb BL destinations and
four ARM PLT BLX destinations. The three typed absolute bindings
allocate no bytes. The resulting ELF contains the exact 220-byte body
and no relocation tables. The independent reference retains the same
Thumb/data mapping at offsets 0 and 216. Raw objdiff scored 97.35% per
side and linked objdiff scored 100% per side. Coordinator canonical-source
live-retail and retail-free production replay reproduced the same original
and linked ELF in both modes. All eight commands exited zero on their first
external attempt with empty stderr; the two compiler-version stdout streams
are retained. The production proof has SHA-256
`ca0e8ba0e725288f8b4fdd1b85cea32a3041f66026f99be2ea82dba3e9317bf8`;
the independent production audit has SHA-256
`8ffa0e55a7ae31a2169baa833f65a8a660d7824c04bdfacda0435a2b7f56f53f`.
The full 125-unit retail record and rebuild passed and reproduced all 375
compiled, linked and reference containers. All 124 prior units and 372 prior
containers remain byte-identical. Recording completed 866 successful commands
with two unchanged terminal Cygwin retries; rebuilding completed the same
ordered commands with four unchanged terminal retries. The report has SHA-256
`60ece1735fcd42b84c6a933bb136027a175170f1f4464b998cbc2509929bb5ae`
and counts 186 game functions, 19,266 code bytes and 256 stored-data bytes.
All 600 regression tests, the repository check and progress check passed.
At source submission, clean-clone and publication checks were the next gates.

Verified findings were synchronized to the live Miami Ghidra entry comment.
Readback preserved all 220 bytes, metadata, references, other instruction
comments and the consumed virtual table slots. The edit receipt has SHA-256
`e6f7a7136b00a89e90f1e8734223c2ab483df79cb4cfc80aeba3cff1fa1dbe96`.
Persistence across restart remains unverified.
