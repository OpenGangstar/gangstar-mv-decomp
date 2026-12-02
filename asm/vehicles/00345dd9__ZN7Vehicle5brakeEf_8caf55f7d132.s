/* _ZN7Vehicle5brakeEf
 * Vehicle::brake(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52462
 * Address: 0x00345dd9  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52462
 * Status: analysis listing
 */

00345dd8 <_ZN7Vehicle5brakeEf>:
  345dd8:	23c8      	movs	r3, #200
  345dda:	005b      	lsls	r3, r3, #1
  345ddc:	50c1      	str	r1, [r0, r3]
  345dde:	23c0      	movs	r3, #192
  345de0:	005b      	lsls	r3, r3, #1
  345de2:	58c2      	ldr	r2, [r0, r3]
  345de4:	2102      	movs	r1, #2
  345de6:	430a      	orrs	r2, r1
  345de8:	2109      	movs	r1, #9
  345dea:	438a      	bics	r2, r1
  345dec:	50c2      	str	r2, [r0, r3]
  345dee:	4770      	bx	lr
