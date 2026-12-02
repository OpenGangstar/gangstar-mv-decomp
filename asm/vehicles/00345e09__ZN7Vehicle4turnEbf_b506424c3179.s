/* _ZN7Vehicle4turnEbf
 * Vehicle::turn(bool, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70134
 * Address: 0x00345e09  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70134
 * Status: analysis listing
 */

00345e08 <_ZN7Vehicle4turnEbf>:
  345e08:	23ba      	movs	r3, #186
  345e0a:	005b      	lsls	r3, r3, #1
  345e0c:	54c1      	strb	r1, [r0, r3]
  345e0e:	23bc      	movs	r3, #188
  345e10:	005b      	lsls	r3, r3, #1
  345e12:	50c2      	str	r2, [r0, r3]
  345e14:	23c0      	movs	r3, #192
  345e16:	005b      	lsls	r3, r3, #1
  345e18:	58c1      	ldr	r1, [r0, r3]
  345e1a:	2204      	movs	r2, #4
  345e1c:	430a      	orrs	r2, r1
  345e1e:	50c2      	str	r2, [r0, r3]
  345e20:	4770      	bx	lr
