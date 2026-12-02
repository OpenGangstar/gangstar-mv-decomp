/* _ZN3Car13loadExplosionEv
 * Car::loadExplosion()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57179
 * Address: 0x00339ac5  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car
 * Source file candidate: Car.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57179
 * Status: analysis listing
 */

00339ac4 <_ZN3Car13loadExplosionEv>:
  339ac4:	b510      	push	{r4, lr}
  339ac6:	4b03      	ldr	r3, [pc, #12]	(339ad4 <_ZN3Car13loadExplosionEv+0x10>)
  339ac8:	4903      	ldr	r1, [pc, #12]	(339ad8 <_ZN3Car13loadExplosionEv+0x14>)
  339aca:	447b      	add	r3, pc
  339acc:	1859      	adds	r1, r3, r1
  339ace:	f00e f991 	bl	347df4 <_ZN7Vehicle13loadExplosionEPKc>
  339ad2:	bd10      	pop	{r4, pc}
  339ad4:	0033a0ba 	.word	0x0033a0ba
  339ad8:	fff4e2b4 	.word	0xfff4e2b4
