# TrailMgr::Init bounded research

Miami Thumb export 0x2e2cd9 spans 124 selected bytes. The live Ghidra body, full bytes and caller anchors agree with the retail ELF. The 372-byte manager contains four inline 88-byte Trails at offsets 4, 92, 180 and 268. The initializer ignores the incoming manager count, stores four at +360, clears the four allocation bytes at +356, stores mode at +368 and stores scale at +364.

The first Trail is passed to the real 136-byte Thumb Trail::Init at 0x2e29c9 without a preceding count test. Point count, mode and lifetime use register arguments. Width and scale use soft-float stack words. Helper failure returns false immediately. Successful calls advance the slot and reread the signed manager count before another call or a true return. The original complete layouts and parameter names remain open.

The matched WCH lead is the same-symbol 168-byte Thumb function at 0x349189 and src/game/world/TrailMgr.cpp:77 at 69988911f45f44aa0abe5305ed57be7161e1d984. WCH allocates its manager arrays dynamically. The archive uses the independently verified Miami inline pool and retains the WCH MIT notice. Live WCH MCP was unavailable.

| Probe | Selected bytes | Raw objdiff on both sides | Change tested |
| --- | ---: | ---: | --- |
| C1 | 118 | 67.36066% | Embedded pool initializer |
| C2 | 118 | 67.36066% | Helper-success loop with literal returns |
| C3 | 120 | 79.983604% | WCH-backed four-byte address-taking memset |
| C4 | 124 | 76.85246% | Loop-carried helper result |
| C5 | 124 | 92.86885% | Original C3 source with only -fno-reorder-blocks added |

C1 and C2 produced byte-identical original objects. Their exterior c046 alignment lies outside the selected function. C3 reproduced the 66-byte retail prefix by inlining the flag clear. C5 uses the exact C3 source and reproduces retail's initial latch skip, helper-success backedge and failure fallthrough. C5 still places the true-return block before call setup. Retail places it after the shared epilogue and reverses the count comparison and conditional edge. The call and epilogue consequently sit four bytes later in C5.

The independent raw reference contains all 124 retail bytes and no relocations. C5 scored highest on both sides and is preserved byte-identically. The extra compiler flag is an experiment. The native build settings remain unknown. No linked or production match was established and no function, code, data, dependency or complete-unit credit is assigned.

To reproduce C5 with the pinned ARM GCC 4.4.0 on PATH, run from the repository root.

~~~sh
mkdir -p build/nonmatching
arm-eabi-gcc -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -fno-reorder-blocks -c nonmatching/world/TrailMgrInit.cpp -o build/nonmatching/trail-mgr-init.o
~~~
