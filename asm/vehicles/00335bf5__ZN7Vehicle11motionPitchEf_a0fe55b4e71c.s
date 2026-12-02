/* _ZN7Vehicle11motionPitchEf
 * Vehicle::motionPitch(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63372
 * Address: 0x00335bf5  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63372
 * Status: analysis listing
 */

00335bf4 <_ZN7Vehicle11motionPitchEf>:
  335bf4:	23be      	movs	r3, #190
  335bf6:	005b      	lsls	r3, r3, #1
  335bf8:	50c1      	str	r1, [r0, r3]
  335bfa:	4770      	bx	lr
