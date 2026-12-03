# TouchScreenBase::getDimension reference overload

The Miami game symbol `_ZNK15TouchScreenBase12getDimensionER3RctIsE` occupies 70 Thumb bytes at 0x3671f5. Ghidra read all 70 bytes and 35 instruction starts at 0x3771f4. The pinned retail ELF and Ghidra memory agree on SHA-256 `25dcb5ca051b8b5952773b3d5c76f6cbfab7925537eb5b3958909ec46731e405`. The next `c046` halfword at 0x36723a lies outside the symbol.

The receiver is passed in r0 and the caller's rectangle reference in r1. The method calls four virtual bound queries in order and then stores the low halfword of each result. The block preserves the rectangle's existing first word.

| Query | Call offset | Vtable address-point slot | Rectangle field offset |
| --- | --- | --- | --- |
| Left | +0x0e | +12 | +4 |
| Top | +0x18 | +20 | +6 |
| Right | +0x22 | +16 | +8 |
| Bottom | +0x30 | +24 | +10 |

Fresh Ghidra readback and ELF relocation metadata join the base, GLF, Android, iPhone and Win32 primary address points to this overload at slot +32. The concrete tables resolve all four named queries, and the base table carries the corresponding pure-virtual entries. The code uses ordinary C++ virtual dispatch with the consumed table prefix. The independently observed by-value overload has a different result ABI at slot +28. The declarations model the destructor/update slots and rectangle field placement needed for this routine. The original destructor implementations, complete class declarations and full layouts remain unestablished.

## Original and normal verification

The first pinned GCC 4.4.0 compile returned zero with empty streams. Its 1,029-byte ELF allocates only the selected 70 bytes and the exterior alignment halfword. There are no relocation tables. The untouched compiler object matches all 70 selected bytes, including the four computed call instructions.

GNU ld placed the code at 0x3671f4, with Thumb entry 0x3671f5, using the default verifier and zero external bindings. The normal ELF retains the same four call sites and 70 selected bytes. The original, normal and reference relocation tables are empty. The independently generated reference has the selected extent and the same exterior alignment. Actual raw and linked objdiff both scored **100.0% on both sides**. All six diagnostic commands exited zero with empty streams.

| Artifact | SHA-256 |
| --- | --- |
| Compiler ELF | `74524c914b7b6f34b194c2c8feb0c5da1cc97be5426e7bf1030c5f29bed2f460` |
| Normal linked ELF | `2d8ac69165ca82d5f72295a1a24715217115422fe7423e850836e6229ea91bfd` |
| Independent retail reference | `75d6f863081b3a5b9e05958d7b2df1c0f126c6d82f15b84cc2189d3facc2f7dc` |

The local reproduction used these unit settings. Historical shipping flags remain unestablished. Supply the pinned executable in `ARM_EABI_GCC` and its runtime DLLs on `PATH`.

```sh
mkdir -p build
"$ARM_EABI_GCC" -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -c src/game/input/TouchScreenGetDimension.cpp -o build/touch-screen-get-dimension.o
```

Coordinator full 133-unit retail record, rebuild and independent replay without loading retail pass. Clean-clone and publication results are recorded in the pull request. Only the 70 selected game-code bytes contribute code credit. The exterior alignment halfword and the inherited dispatch dependencies receive zero credit.

## WCH Git provenance

The same-mangled WCH entry is matched at Thumb 0x34c5fd and spans 78 bytes. Its full SHA-256 is `d3af605a84ac88fd10c33518d96b1bb13ed679d8af83a78b5a688394bd3fb1d1`. The WCH listing confirms the same four virtual slot loads and ordered stores. The pinned source implementation is at `src/game/input/TouchScreenBase.cpp:205`. All Git objects below come from revision `69988911f45f44aa0abe5305ed57be7161e1d984`.

| Relative path | Git blob | SHA-256 |
| --- | --- | --- |
| `src/game/input/TouchScreenBase.cpp` | `ac55cf4974b8b898d6156e42557afdfe70e77bcc` | `4c521e887b2bd10bc7a0f6725cc1d50a97b392ab140cf56e996c637c75c0f392` |
| `src/game/input/TouchScreenBase.h` | `4215671b9ddb76b43880910a0b1c6250b2416200` | `37bffa021014e1a063789bc43f87f2cbfe216194290ffaa244a534b792f732f0` |
| `src/game/core/Rct.h` | `52ad1bfb7977d4c82a3d273acbcb7234e9284f35` | `fd74c0ad4dbd79301f1fd12ab95e4ca6dfbc48520269f9501900fa71df4db259` |
| `src/game/core/FrameInterfaces.h` | `e142facad95c0e963c785b026820b09ee4e891a3` | `de59e454cf99926ce368d7867a0b550630c391e915ad38113e8466d7295a7ed8` |
| `config/functions.tsv` | `914b980d90c56e53668dc27190ba6476e1e9a932` | `47fa40285d96ca8f515d0b718f15ea3c13dcdced48e9f67ce6090adf81e69603` |
| `config/matches/string-startup-touchscreenbase.json` | `4201cb06b4ef3c66382763214fab82e935210659` | `fc538c2ec96d06ee8f24d0715a9bcf684fd9b06a85ac6378d2944a2d6bf60f3d` |
