/* _ZN9Character4sailEv
 * Character::sail()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51624
 * Address: 0x0030f9b5  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51624
 * Status: analysis listing
 */

0030f9b4 <_ZN9Character4sailEv>:
  30f9b4:	b510      	push	{r4, lr}
  30f9b6:	4b0a      	ldr	r3, [pc, #40]	(30f9e0 <_ZN9Character4sailEv+0x2c>)
  30f9b8:	58c3      	ldr	r3, [r0, r3]
  30f9ba:	2b04      	cmp	r3, #4
  30f9bc:	d00b      	beq.n	30f9d6 <_ZN9Character4sailEv+0x22>
  30f9be:	4a09      	ldr	r2, [pc, #36]	(30f9e4 <_ZN9Character4sailEv+0x30>)
  30f9c0:	23ab      	movs	r3, #171
  30f9c2:	00db      	lsls	r3, r3, #3
  30f9c4:	5882      	ldr	r2, [r0, r2]
  30f9c6:	58c3      	ldr	r3, [r0, r3]
  30f9c8:	0751      	lsls	r1, r2, #29
  30f9ca:	d405      	bmi.n	30f9d8 <_ZN9Character4sailEv+0x24>
  30f9cc:	21fc      	movs	r1, #252
  30f9ce:	0589      	lsls	r1, r1, #22
  30f9d0:	1c18      	adds	r0, r3, #0
  30f9d2:	f036 f9f5 	bl	345dc0 <_ZN7Vehicle10accelerateEf>
  30f9d6:	bd10      	pop	{r4, pc}
  30f9d8:	21fe      	movs	r1, #254
  30f9da:	0589      	lsls	r1, r1, #22
  30f9dc:	e7f8      	b.n	30f9d0 <_ZN9Character4sailEv+0x1c>
  30f9de:	46c0      	nop			(mov r8, r8)
  30f9e0:	0000049c 	.word	0x0000049c
  30f9e4:	00000584 	.word	0x00000584
