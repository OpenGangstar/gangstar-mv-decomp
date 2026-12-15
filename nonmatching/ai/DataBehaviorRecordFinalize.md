# Data::Behavior::finalize (nonmatching)

- Symbol: `_ZN4Data8Behavior8finalizeEv`
- Address 0x2c9a48, retail size 112. No WCH counterpart.
- Flags: standard Thumb set.
- External: `_ZdaPv`.

## Current source result
The compiled function is 110 bytes plus padding, and every instruction except
one lines up with retail. GCC's `delete[]` expansion re-reads
`this->children` (+0x14) as the loop bound for each virtual element dtor
(vtable slot 0, 24-byte elements, cookie at ptr-4).

In retail, the element iterator (r5) stays live after the loop and is used as
the `operator delete[]` argument (`adds r0, r5, #0; subs r0, #8`). The compiled
version reuses the reloaded field value instead, so one `mov` is missing:
- the compare is `cmp r0, r6` instead of retail's `cmp r5, r3`;
- `this` is in r5 instead of retail's r6.

## Attempts (4 used)
1. Plain `if (p) { delete[] p; p = 0; count = 0; }` for the four arrays
   (+0x14/+0x10, +0x20/+0x1c, +0x28/+0x24, +0x0c/+0x08). One instruction short.
   This is the current source.
2. Read the array into a local first: 104 bytes, because the field is no longer
   reloaded.
3. An inline template helper `deleteArray(T*&, int&)`: identical to attempt 1.
4. An element class that derives from a polymorphic IBehavior base: identical
   to attempt 1.

## Next hypothesis
The retail CSE choice may come from a different element type, or from a
`delete[]` through an expression whose pseudo is created before the loop
(for example a getter returning `T*&`). Data::BehaviorChild (D1 at 0x2c9148)
is likely the real element type.
