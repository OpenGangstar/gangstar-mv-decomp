/* _ZN10Helicopter13loadExplosionEv
 * Helicopter::loadExplosion()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49572
 * Address: 0x0033e5d9  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49572
 * Status: analysis listing
 */

0033e5d8 <_ZN10Helicopter13loadExplosionEv>:
  33e5d8:	b510      	push	{r4, lr}
  33e5da:	4b03      	ldr	r3, [pc, #12]	(33e5e8 <_ZN10Helicopter13loadExplosionEv+0x10>)
  33e5dc:	4903      	ldr	r1, [pc, #12]	(33e5ec <_ZN10Helicopter13loadExplosionEv+0x14>)
  33e5de:	447b      	add	r3, pc
  33e5e0:	1859      	adds	r1, r3, r1
  33e5e2:	f009 fc07 	bl	347df4 <_ZN7Vehicle13loadExplosionEPKc>
  33e5e6:	bd10      	pop	{r4, pc}
  33e5e8:	003355a6 	.word	0x003355a6
  33e5ec:	fff4e620 	.word	0xfff4e620
