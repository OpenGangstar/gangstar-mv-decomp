# PhysicAttributes::GetHeightFrom(int, float, const vector3d<float>&, int) — nonmatching

- Target: `_ZN16PhysicAttributes13GetHeightFromEifRKN6glitch4core8vector3dIfEEi`, Miami Thumb 0x2aed11, 340 bytes.
- Source: `PhysicAttributesGetHeightFrom.cpp`, adapted from WCH `PhysicAttributes.cpp:305`. Miami adds a float range argument, uses a 208-byte PhysicInfo at `this+0x30`, tests `triangle (u16 @2) != 0x5ffd`, and copies 16 fields before calling `GetHeight(position, range, slot, true)`.
- Flags: the standard Miami GCC 4.4.0 set. External: `_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib`.

## Status

The control flow, field order and offsets match. The current size is 412 bytes against 340.

- Retail copies each vector with three loads into r3/r4/r7, then three stores, and keeps `position` in r9 and `slot` in sl, with an 8-byte frame.
- The compiled output places `position` in r4. That leaves too few low registers, so it spills (32-byte frame) and reorders the component loads.

## Attempts (pool round 2026-12-15, worker audio)

1. POD vector3d with trivial assignment: the loads and stores interleave and the output is too large.
2. `operator=` through a value-parameter `set(T,T,T)`: loads are grouped, but `position` lands in r4 and the code spills.
3. `operator=` through three const locals: identical object to attempt 2. The kept source uses this form.

## Next hypothesis

Find the source shape that makes `position` a late, high-register allocation. Candidates are a different `GetHeight` call form, or a PhysicInfo assignment helper that takes the element pointers as arguments.
