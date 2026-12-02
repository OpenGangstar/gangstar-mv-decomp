/* _ZN6Player12DeletePlayerEv
 * Player::DeletePlayer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58180
 * Address: 0x00327531  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58180
 * Status: analysis listing
 */

00327530 <_ZN6Player12DeletePlayerEv>:
  327530:	b570      	push	{r4, r5, r6, lr}
  327532:	4c08      	ldr	r4, [pc, #32]	(327554 <_ZN6Player12DeletePlayerEv+0x24>)
  327534:	4d08      	ldr	r5, [pc, #32]	(327558 <_ZN6Player12DeletePlayerEv+0x28>)
  327536:	447c      	add	r4, pc
  327538:	5963      	ldr	r3, [r4, r5]
  32753a:	6818      	ldr	r0, [r3, #0]
  32753c:	2800      	cmp	r0, #0
  32753e:	d002      	beq.n	327546 <_ZN6Player12DeletePlayerEv+0x16>
  327540:	6803      	ldr	r3, [r0, #0]
  327542:	689b      	ldr	r3, [r3, #8]
  327544:	4798      	blx	r3
  327546:	5962      	ldr	r2, [r4, r5]
  327548:	2300      	movs	r3, #0
  32754a:	6013      	str	r3, [r2, #0]
  32754c:	4a03      	ldr	r2, [pc, #12]	(32755c <_ZN6Player12DeletePlayerEv+0x2c>)
  32754e:	58a2      	ldr	r2, [r4, r2]
  327550:	6013      	str	r3, [r2, #0]
  327552:	bd70      	pop	{r4, r5, r6, pc}
  327554:	0034c64e 	.word	0x0034c64e
  327558:	00002844 	.word	0x00002844
  32755c:	000032cc 	.word	0x000032cc
