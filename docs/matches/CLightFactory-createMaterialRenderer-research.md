# CLightFactory::createMaterialRenderer (0x2da524, 312 bytes)

## Update 2026-12-25: matched

`CLightFactory::createMaterialRenderer` (0x2da524, 312 bytes) is exact in `tu-cgame-factory`, together with every other
selected function of the unit. One form was compiled in this visit, seven in all.

The previous form had the right instructions but another register for `driver`, `database` and the address of the local
renderer. IRA gave `database` and `this` a cost of 3536 and `driver` 3376, while retail has `driver` first.

The cause was the probability of the `lowPerformance` test. The form used an inline helper `usesName(effect, technique, name)`.
When GCC predicts branches the helper is still a call with side effects, so both arms start with a call, the two predictions
cancel out and the test gets 50 percent. `strstr` itself is a pure built-in and does not count as such a call. Written out as
four `strstr` calls joined by `||`, only the arm with the base factory call is predicted unlikely, and the car arm gets 71
percent. The calls of the base factory then weigh less, `driver` wins r7 and the object is exact.

An earlier note says that the plain `||` moves the found block out of line. That was seen without the `else` arm that repeats
the base factory call. With this arm the layout is right as well.

The unit now emits the vtable of `CLightFactory`, because this function is its key function. `CColladaFactory` therefore
declares all its virtual functions. The 31 entries name the same functions as retail's, in the same order. "fog+lighting" is a
named array, because the strings of the open `CGameFactory::createMaterialRenderer` lie between it and this function's strings.

## History before the match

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

### From the shared note CGameFactoryMaterialRenderers.md

#### CLightFactory: 312/312, 13 of 133 instructions differ

All differences are one register choice. Retail keeps `driver` in r7, `database` in sl and the address
of the local renderer in r8; the object keeps `database` in r7, `driver` in sl and the address in r7.

#### Forms tried for the register choice (all without effect)

A sampler-test helper, a helper that builds the effect from a file (drops the renderer copy), a
name-loop helper (worse), a reference to the parameter, a skybox helper, a helper for the sampler
count, nested tests, a `switch`, and an inverted test with an early return (worse).

Diagnosis of round 21 (r21-d13, no new attempt):

- CLightFactory: `this` and `database` have 3536, `driver` has 3376. `driver` is pushed first and ends in sl. Retail's
  order needs `driver` above `this` above `database`. `driver` would win if the calls it crosses in the name tests had a
  frequency of about 169 instead of 118. The order of `this` and `database` would still be open, because
  equal costs give `database` first.
