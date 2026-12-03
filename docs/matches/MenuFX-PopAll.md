# MenuFX::PopAll

Miami Thumb entry `0x3b3769` (Ghidra `0x3c3768`) contains 134 selected
bytes across 65 Thumb instructions. The pinned primary memory and disassembly
cover the entire selection. Two bytes of following alignment sit outside the
function. The selection has no in-symbol literal pool or observed outgoing
data references.

The [reconstruction](../../src/game/ui/MenuFXPopAll.cpp) follows the matched
116-byte WCH routine at Thumb `0x3ed60d`. The reference source is
`src/game/rendering/menufx.cpp:704` at WCH commit
`69988911f45f44aa0abe5305ed57be7161e1d984`, Git blob `d325dd177a4493333c4cd7456ff1dc316652ac80`.
It also draws on `src/game/rendering/RenderFX.h` and
`src/game/ui/MenuState.h`. The [WCH MIT notice](../../src/game/rendering/WCH-LICENSE.txt)
applies. The cross-game relationship is based on the same mangled symbol and
observed behavior. The two retail bodies differ in size and instruction layout.

## Observed behavior

While the state stack is nonempty, the function calls the top state's virtual
`Hide`, rereads the stack size and elements after the call, then writes two to
the current top state's word at +88. It decrements the size. A zero result
retains the buffer and skips the capacity read. A nonzero result greater than
the signed capacity reserves the requested size plus half before storing the
new size. The function sets the render context using the root's nested
character pointer after stack processing.

| Selected offset | Retail operation |
| --- | --- |
| `+0x38` | `BLX r3`, virtual `Hide` at address-point +16 |
| `+0x6c` | `BL RenderFX::SetContext`, Thumb `0x3b0b15`, 4 bytes |
| `+0x80` | `BL gameswf::array<MenuFX::State*>::reserve`, Thumb `0x3b0bf9`, 68 bytes |

The constructor and related methods establish the observed stack slots at
+276, +280 and +284, the RenderFX root at +60, the nested character at +16
and the context storage at +64. The receiver declarations are partial,
per-unit ABI models for the selected body. The constructor's secondary listener at +256 is outside this method's
receiver view. Its complete declaration, the full class definitions, the
historical prototype metadata, and the original name and full domain of
the +88 state word remain unestablished.
WCH declares `resize(int)` without establishing the exact original Miami
inline helper. The reconstruction establishes the selected machine body.
Whole-program type identity and runtime behavior remain outside its scope.

## Original object and link

C1 and C2 both use GCC 4.4.0 with the 11 options in the unit configuration.
C1's zero-case return generated an equivalent control-flow graph with the
capacity, zero-store and context blocks in a different order. C2 uses a
short-circuit reserve guard and a shared trailing size assignment. The
`PopAll` method body and compiler options are identical across both probes.
Original C2 has 126 exact nonrelocation bytes and two validated canonical
Thumb call relocations. The two genuine dependencies are represented by typed
absolute Thumb symbols in a binding object with zero allocated bytes. The
normal link places the original object at its retail address and reproduces
all 134 selected bytes. Raw objdiff is 99.84615% and linked objdiff is 100%
on both sides. Separate dependency and data credit are zero.

| Evidence | SHA-256 |
| --- | --- |
| C1 original object | `c68dd6d6b8f9bee3a1df7c22aa8f8c58f9838e044552d13868c327cc5ed566f3` |
| C1 block map | `d4ef3ce275fa3667498bc3603c1fe2a2f69ebac79c622dcf625f69389374f831` |
| C2 source | `0965c1a1e6d733f187f9771433c2e6bd7c6e278456ef3d32e5d6b4712b68ea6a` |
| C2 original object | `e5ee4ced2af7c8cb8e0c9d07b3debd3b772dc32fe9748585301ccc5fef743870` |
| C2 original selected bytes | `a2d729b284e4c1605ad02fdc9462ff3edcaf7e663226638544790ff615f364ad` |
| Typed binding object | `7173a73c344fe4a430e87e3d476c93857d9c4eb70a89f3f44d7c129575ccbddd` |
| Normal linked ELF | `393b7ce9ac9930b4175a70d444336261eed5ded3d27d5aabb880b76229b4001d` |
| Full retail and normal selected bytes | `8de984ecd524850d0c48a718b3009a86fd520691e26c0522e345a5038ffadf37` |
| Independent retail reference object | `62ce852d835dcba97e492354301e31bbef3019a44a62b2b54ae4a6475ac6ace7` |
| Raw objdiff | `be859b273df4231e9af06e2f79c671e5898125ce31900ee13bf318ae590f3c12` |
| Linked objdiff | `984513d916b59f33dfb7a3129d619e008bd565a5b6f742fe932a0e3be84a0aad` |
| Primary context | `c0f09cb0ed3845bba19f40816a9bbde3dcaf1a98820206e4ae1774b13d630450` |
| Local normal proof | `f590c100d25cacc7459f6fb188ec7d4c036f28f5899420f4d38ad02bf7404571` |

## Production verification

The full 136-unit retail record and rebuild preserve all 135 prior units and
623 prior binary artifacts. The installed retail-free replay runs standard
verification from recorded evidence and reproduces the original object,
typed binding object, and normal linked ELF byte for byte. It verifies the
entire 134-byte selected body. The accounting adds one matched function and
134 game-code bytes. Data, dependencies, and complete units receive zero
additional credit.
