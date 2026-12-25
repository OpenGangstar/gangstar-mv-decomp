# CLowResCitySceneManager::drawAllWater (0x2d941c, 1,260 bytes): research history

## Update 2026-12-25: matched (round 34, r34-w8; 2 attempts in this visit, 33 in total)

The exact source is in `src/game/rendering/CCustomSceneManager.cpp`. All 27 selections of `tu-ccustom-scene-manager` are exact after
linking. The function itself has been exact as an object since form 21; what was missing were the library functions around it.
Forms 1 to 31 are described in `CCustomSceneManager-drawAll-research.md`, together with `drawAll`, which was matched later (form 36).

| Form | Change | `drawAllWater` | `drawAll` size (retail 2,364) | Library functions |
| --- | --- | --- | ---: | --- |
| 32 | form 30, the pointer assignment takes the new pointer first; `_M_insert_overflow_aux` and `_M_fill_insert_aux` of the transparent list declared only; three strings as named arrays | exact | 2,416 | `_M_erase` of the default list exact; the one of the transparent list is inlined and an extra `std::__copy` (128 bytes) is emitted |
| 33 | 32, `_M_erase` of the transparent list declared only | exact | 2,364 | all 15 emitted ones exact |

### Causes

- **`_M_erase` of the default list.** With `T* added = other.px; if (added) add_ref(added); T* old = px; px = added; if (old) release(old);` it has
  all of retail's 168 bytes.
- **Form 32.** The copy loop of the transparent entry has one more field, so `std::__copy` is over GCC's inline limit and stays a function of its own. Then `_M_erase` is
  small enough to be inlined, and `drawAll` grows.
- **Form 33.** The release of a material needs a second caller besides `~intrusive_ptr`, otherwise GCC inlines it before the profile pass and
  `drawAllWater` changes (form 31). The `_M_erase` of the default list is that caller, so the one of the transparent list can be left to retail's copy.
- The two instructions at 0x200 that changed places with a named path string in round 31 stay in retail's order in both forms.

### How it is linked

- The unit's flag is now `-finline-limit=80` (it was 72). With 72 `drawAllWater` has 1,536 bytes (form 16). All functions that were selected before are exact with 80.
- `drawAll` is an uncredited `open_extras` entry: retail's size, but not its bytes.
- 15 functions of the entry lists are `library_comdats`, compared with retail and not credited.
- Local extras, not credited: `resize` of the transparent list (52 bytes, compared with retail), and the two clones of `renderListAutoBatching`
  (760 bytes each, retail 762 and 764, not compared). They replace the stand-in `renderDefaultNodeBatch`.
- `drawAll` is the key function of `CCustomSceneManager`, so its vtable, VTT and two construction vtables are emitted now. They are compared with retail as
  `comdat_referrers`.
- `.bss` has 60 bytes instead of 36: the guard and `visibility`.

### What is inferred

The template `renderListAutoBatching` and the names in it, the spelling of the pointer assignment, the growing arm of `vector<bool>::resize`, `needsRegistration`,
`keepOceanVisible` and the names of the camera and node slots. `noinline` on `~CLowResCitySceneManager` stands for retail's call from the deleting destructor.
Eight library functions are declared only, because their retail bodies are not reproduced: `heapsort`, `_M_insert_overflow_aux` and
`_M_fill_insert_aux` of the default and the transparent list, and `_M_erase` and the destructor of the transparent list.
