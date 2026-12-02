/* _ZN9Character10startBurstEv
 * Character::startBurst()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48248
 * Address: 0x0030d6e5  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48248
 * Status: analysis listing
 */

0030d6e4 <_ZN9Character10startBurstEv>:
  30d6e4:	b510      	push	{r4, lr}
  30d6e6:	1c04      	adds	r4, r0, #0
  30d6e8:	f774 fe8e 	bl	282408 <_ZN11Application11GetInstanceEv>
  30d6ec:	4b04      	ldr	r3, [pc, #16]	(30d700 <_ZN9Character10startBurstEv+0x1c>)
  30d6ee:	58c3      	ldr	r3, [r0, r3]
  30d6f0:	6a18      	ldr	r0, [r3, #32]
  30d6f2:	6803      	ldr	r3, [r0, #0]
  30d6f4:	691b      	ldr	r3, [r3, #16]
  30d6f6:	4798      	blx	r3
  30d6f8:	23d2      	movs	r3, #210
  30d6fa:	00db      	lsls	r3, r3, #3
  30d6fc:	50e0      	str	r0, [r4, r3]
  30d6fe:	bd10      	pop	{r4, pc}
  30d700:	000179bc 	.word	0x000179bc
