/* _ZN4Boat13loadExplosionEv
 * Boat::loadExplosion()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57423
 * Address: 0x00335ced  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57423
 * Status: analysis listing
 */

00335cec <_ZN4Boat13loadExplosionEv>:
  335cec:	23f1      	movs	r3, #241
  335cee:	2200      	movs	r2, #0
  335cf0:	009b      	lsls	r3, r3, #2
  335cf2:	50c2      	str	r2, [r0, r3]
  335cf4:	23f2      	movs	r3, #242
  335cf6:	009b      	lsls	r3, r3, #2
  335cf8:	50c2      	str	r2, [r0, r3]
  335cfa:	4770      	bx	lr
