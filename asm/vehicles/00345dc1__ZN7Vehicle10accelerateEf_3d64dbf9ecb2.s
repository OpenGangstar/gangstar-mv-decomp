/* _ZN7Vehicle10accelerateEf
 * Vehicle::accelerate(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46453
 * Address: 0x00345dc1  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46453
 * Status: analysis listing
 */

00345dc0 <_ZN7Vehicle10accelerateEf>:
  345dc0:	23c6      	movs	r3, #198
  345dc2:	005b      	lsls	r3, r3, #1
  345dc4:	50c1      	str	r1, [r0, r3]
  345dc6:	23c0      	movs	r3, #192
  345dc8:	005b      	lsls	r3, r3, #1
  345dca:	58c2      	ldr	r2, [r0, r3]
  345dcc:	2101      	movs	r1, #1
  345dce:	430a      	orrs	r2, r1
  345dd0:	210a      	movs	r1, #10
  345dd2:	438a      	bics	r2, r1
  345dd4:	50c2      	str	r2, [r0, r3]
  345dd6:	4770      	bx	lr
