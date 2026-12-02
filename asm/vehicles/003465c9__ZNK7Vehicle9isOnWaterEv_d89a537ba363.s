/* _ZNK7Vehicle9isOnWaterEv
 * Vehicle::isOnWater() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60852
 * Address: 0x003465c9  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60852
 * Status: analysis listing
 */

003465c8 <_ZNK7Vehicle9isOnWaterEv>:
  3465c8:	6982      	ldr	r2, [r0, #24]
  3465ca:	4b05      	ldr	r3, [pc, #20]	(3465e0 <_ZNK7Vehicle9isOnWaterEv+0x18>)
  3465cc:	6b12      	ldr	r2, [r2, #48]
  3465ce:	447b      	add	r3, pc
  3465d0:	8810      	ldrh	r0, [r2, #0]
  3465d2:	4a04      	ldr	r2, [pc, #16]	(3465e4 <_ZNK7Vehicle9isOnWaterEv+0x1c>)
  3465d4:	589b      	ldr	r3, [r3, r2]
  3465d6:	681b      	ldr	r3, [r3, #0]
  3465d8:	1ac0      	subs	r0, r0, r3
  3465da:	4243      	negs	r3, r0
  3465dc:	4158      	adcs	r0, r3
  3465de:	4770      	bx	lr
  3465e0:	0032d5b6 	.word	0x0032d5b6
  3465e4:	000033a4 	.word	0x000033a4
