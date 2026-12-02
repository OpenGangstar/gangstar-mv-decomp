/* _ZN4Item4lockEv
 * Item::lock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63585
 * Address: 0x00322601  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63585
 * Status: analysis listing
 */

00322600 <_ZN4Item4lockEv>:
  322600:	b570      	push	{r4, r5, r6, lr}
  322602:	4c0c      	ldr	r4, [pc, #48]	(322634 <_ZN4Item4lockEv+0x34>)
  322604:	8883      	ldrh	r3, [r0, #4]
  322606:	1c05      	adds	r5, r0, #0
  322608:	447c      	add	r4, pc
  32260a:	059a      	lsls	r2, r3, #22
  32260c:	d407      	bmi.n	32261e <_ZN4Item4lockEv+0x1e>
  32260e:	079a      	lsls	r2, r3, #30
  322610:	d402      	bmi.n	322618 <_ZN4Item4lockEv+0x18>
  322612:	2300      	movs	r3, #0
  322614:	65ab      	str	r3, [r5, #88]
  322616:	bd70      	pop	{r4, r5, r6, pc}
  322618:	f7ff ffc8 	bl	3225ac <_ZN4Item4hideEv>
  32261c:	e7f9      	b.n	322612 <_ZN4Item4lockEv+0x12>
  32261e:	6803      	ldr	r3, [r0, #0]
  322620:	685b      	ldr	r3, [r3, #4]
  322622:	4798      	blx	r3
  322624:	4b04      	ldr	r3, [pc, #16]	(322638 <_ZN4Item4lockEv+0x38>)
  322626:	1c29      	adds	r1, r5, #0
  322628:	58e3      	ldr	r3, [r4, r3]
  32262a:	6818      	ldr	r0, [r3, #0]
  32262c:	6803      	ldr	r3, [r0, #0]
  32262e:	68db      	ldr	r3, [r3, #12]
  322630:	4798      	blx	r3
  322632:	e7f0      	b.n	322616 <_ZN4Item4lockEv+0x16>
  322634:	0035157c 	.word	0x0035157c
  322638:	000021ac 	.word	0x000021ac
