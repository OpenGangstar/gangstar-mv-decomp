# TouchScreenBase::update verified match

The Miami game function `_ZN15TouchScreenBase6updateEd` is Thumb 0x3677a1, loaded at 0x3777a0. The live memory read and pinned ELF agree on all 168 bytes. Ghidra models 156 bytes in 76 starts. The complete ELF extent contains 160 Thumb code bytes in 78 starts, including the two alignment halfwords at offsets 156 and 158, then an aligned local binary64 0.5 at `$d+160`. The two PC-relative reads consume the local literal. The separate named delay object is corroborating evidence and contributes no selected data.

`TouchScreenGlf::update(double)` is the direct caller. It forwards the receiver in r0 and the double words in r2:r3. Both base constructors and the touch handlers establish eight 56-byte slots starting at receiver offset 8. Each slot has its timestamp at +24, point-presence byte at +32, active byte at +44, and 32-bit external ID at +48. The receiver time is at +456 and the slot counter at +468. The separate enabled byte at +464 is outside this routine's guards. The base and derived vtables both place their respective update pointer at address point +8. Ghidra's signatures and the complete original class definitions remain unestablished.

The routine saves the new time and scans the slots in ascending order. A slot without points takes the expiration branch only when its last touch time plus 0.5 is strictly less than the new time. Equality and unordered values take the keep branch. An expired active slot is cleared, its external ID becomes -1, and a counter equal to the slot's zero-based index is changed to that index minus one. In the keep branch, an active slot writes the one-based index to the counter. The matched WCH implementation supplies the same algorithm and order. The candidate uses a partial Miami storage view and emits the delay naturally as a local literal.

Thumb BLX at +0x3a calls the ARM `__aeabi_dadd` PLT entry at 0x27ef64, whose jump slot is at 0x673f6c. BLX at +0x42 calls the ARM `__aeabi_dcmplt` PLT entry at 0x27ec04, whose jump slot is at 0x673e4c. The decoded destinations, live readback, original call sites and loader import identities agree. Both imports use the existing default verifier.

## Original and normal verification

One pinned GCC 4.4.0 compile produced a 1,236-byte ELF containing only the 168-byte selected allocation. All 160 nonrelocated bytes agree with Miami. The other eight bytes are at the two canonical Thumb call relocations. The original preserves both alignment halfwords and the entire binary64 literal.

The default normal link uses two typed zero-storage ARM absolute bindings for the real PLT destinations. It places the whole 168-byte extent at 0x3677a0 and resolves both BLX instructions directly. Every selected byte equals Miami, and the whole normal ELF has zero relocations. The independently generated retail reference retains the same 168 bytes, eight-byte section alignment, mapping and zero whole-ELF relocations. Actual objdiff scored **98.5% raw** and **100.0% linked**, each on both sides. All seven diagnostic commands returned zero with empty streams. The production objdiff proposal uses the normal linked ELF as the base so it displays the resolved interworking calls.

| Artifact | SHA-256 |
| --- | --- |
| Compiler ELF | `c84014acb47819c6673c64bad991f67b44c5be06729ff057786897d8321dcbba` |
| Normal linked ELF | `d829a6f9dbb0adced3b1dbef289f6ac2c26ec17ef813f003f85ed602d715ab2f` |
| Independent retail reference | `b6b9443f43de6d548f7e02f3c856ab36558e699229062dfc69f6772e1ec19b6e` |

The local first compile used the following reproducible unit settings. Historical shipping flags remain unestablished. Supply the pinned executable in `ARM_EABI_GCC` and its runtime DLLs on `PATH`.

```sh
mkdir -p build
"$ARM_EABI_GCC" -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -c src/game/input/TouchScreenBaseUpdate.cpp -o build/touch-screen-base-update.o
```

Coordinator full 133-unit retail record, rebuild and independent replay without loading retail pass. The contribution is the selected 168-byte function. Clean-clone and publication results are recorded in the pull request. The named delay object and helper imports carry zero independent data or dependency credit.

## WCH Git provenance

The WCH same-mangled function is matched at Thumb 0x34c4f9 with a 160-byte extent. Its complete WCH ELF span has SHA-256 `2e56504838da70412a227a46a8408d82f9340c5e3a450cedf0e61ef3363e0c7a`. These Git objects are from revision `69988911f45f44aa0abe5305ed57be7161e1d984`.

| Relative path | Git blob | SHA-256 |
| --- | --- | --- |
| `src/game/input/TouchScreenBase.cpp` | `ac55cf4974b8b898d6156e42557afdfe70e77bcc` | `4c521e887b2bd10bc7a0f6725cc1d50a97b392ab140cf56e996c637c75c0f392` |
| `src/game/input/TouchScreenBase.h` | `4215671b9ddb76b43880910a0b1c6250b2416200` | `37bffa021014e1a063789bc43f87f2cbfe216194290ffaa244a534b792f732f0` |
| `config/functions.tsv` | `914b980d90c56e53668dc27190ba6476e1e9a932` | `47fa40285d96ca8f515d0b718f15ea3c13dcdced48e9f67ce6090adf81e69603` |
| `config/matches/string-startup-touchscreenbase.json` | `4201cb06b4ef3c66382763214fab82e935210659` | `fc538c2ec96d06ee8f24d0715a9bcf684fd9b06a85ac6378d2944a2d6bf60f3d` |
