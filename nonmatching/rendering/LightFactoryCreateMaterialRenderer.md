# CLightFactory::createMaterialRenderer (0x2da524, 312 B), nonmatching

Source: `LightFactoryCreateMaterialRenderer.cpp`. This would be a GOT unit:
- globals `gPhonePerf` and `CColladaDatabase::DefaultFactory`;
- four GOTOFF strings, contiguous in retail `.rodata.str1.4` at 0x5bb2c4;
- calls to `strstr` (PLT), CColladaDatabase's constructor, destructor and
  constructEffect, the weak `intrusive_ptr<CMaterialRenderer>` destructor,
  and the base factory.

The harness was not run. Local opcode diff: 127 against 133 instructions,
98-line diff. The logic and calls match, but register allocation differs:
- retail spills the `isCar` flag to `[sp, #20]` (frame 44 against our 36);
- it shuffles more registers around the sampler-count loop;
- it tests `isCar` inline after the 2-or-3 sampler check, while ours
  branches out of line.

Variants tried:
- the combined `&&` condition;
- nested ifs;
- `(unsigned)(n - 2) <= 1`.
None of them changed the allocation.
