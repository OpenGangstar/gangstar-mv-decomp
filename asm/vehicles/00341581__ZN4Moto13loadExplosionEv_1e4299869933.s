/* _ZN4Moto13loadExplosionEv
 * Moto::loadExplosion()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65078
 * Address: 0x00341581  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65078
 * Status: analysis listing
 */

00341580 <_ZN4Moto13loadExplosionEv>:
  341580:	b510      	push	{r4, lr}
  341582:	4b03      	ldr	r3, [pc, #12]	(341590 <_ZN4Moto13loadExplosionEv+0x10>)
  341584:	4903      	ldr	r1, [pc, #12]	(341594 <_ZN4Moto13loadExplosionEv+0x14>)
  341586:	447b      	add	r3, pc
  341588:	1859      	adds	r1, r3, r1
  34158a:	f006 fc33 	bl	347df4 <_ZN7Vehicle13loadExplosionEPKc>
  34158e:	bd10      	pop	{r4, pc}
  341590:	003325fe 	.word	0x003325fe
  341594:	fff4e8ac 	.word	0xfff4e8ac
