# CollisionHelpers::intersect(Capsule2D, Capsule2D, ...) (nonmatching)

- Symbol: `_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2`,
  retail 0x29ccb0, 528 bytes, area world.
- Mode: miami_got_generic_v1.
  - GOT: `_ZTVN16CollisionHelpers9Segment2DE` (named R_ARM_RELATIVE).
  - PLT: `__aeabi_fadd`, `__aeabi_fmul`, `__aeabi_fsub`, `__aeabi_fcmpgt`.
  - Callees: the Segment2D intersect overload and
    `Segment2D::getClosestPoint`.
- Best result: size 528/528, non_reloc_diff=47 (5 attempts).
- Only remaining difference: instruction scheduling in the prologue, where
  the two sliced Segment2D copies are built. Retail starts the GOT base and
  vtable address loads one or two slots earlier, interleaved with the
  radius loads. Everything after the first call matches.
- What fixed the rest:
  - two closest-point locals, reused alternately (retail frame is 84
    bytes);
  - `point = b2Vec2(0, 0)`, which stores y before x;
  - computing radius² after the first `getClosestPoint`.
- Also tried, equal or worse:
  - an explicit Segment2D(start, end) ctor;
  - radius loads after the copies (diff 68);
  - a single const radius expression.
