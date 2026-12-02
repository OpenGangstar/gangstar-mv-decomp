/* _ZN7Vehicle7reverseEf
 * Vehicle::reverse(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57122
 * Address: 0x00345df1  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57122
 * Status: analysis listing
 */

00345df0 <_ZN7Vehicle7reverseEf>:
  345df0:	23c8      	movs	r3, #200
  345df2:	005b      	lsls	r3, r3, #1
  345df4:	50c1      	str	r1, [r0, r3]
  345df6:	23c0      	movs	r3, #192
  345df8:	005b      	lsls	r3, r3, #1
  345dfa:	58c2      	ldr	r2, [r0, r3]
  345dfc:	2108      	movs	r1, #8
  345dfe:	430a      	orrs	r2, r1
  345e00:	2103      	movs	r1, #3
  345e02:	438a      	bics	r2, r1
  345e04:	50c2      	str	r2, [r0, r3]
  345e06:	4770      	bx	lr
