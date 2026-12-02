/* _ZN6Player7disableEv
 * Player::disable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57628
 * Address: 0x0032b555  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57628
 * Status: analysis listing
 */

0032b554 <_ZN6Player7disableEv>:
  32b554:	b570      	push	{r4, r5, r6, lr}
  32b556:	4d13      	ldr	r5, [pc, #76]	(32b5a4 <_ZN6Player7disableEv+0x50>)
  32b558:	1d06      	adds	r6, r0, #4
  32b55a:	1c04      	adds	r4, r0, #0
  32b55c:	1c30      	adds	r0, r6, #0
  32b55e:	447d      	add	r5, pc
  32b560:	f774 f8de 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  32b564:	2800      	cmp	r0, #0
  32b566:	d01b      	beq.n	32b5a0 <_ZN6Player7disableEv+0x4c>
  32b568:	4b0f      	ldr	r3, [pc, #60]	(32b5a8 <_ZN6Player7disableEv+0x54>)
  32b56a:	58eb      	ldr	r3, [r5, r3]
  32b56c:	681b      	ldr	r3, [r3, #0]
  32b56e:	429c      	cmp	r4, r3
  32b570:	d016      	beq.n	32b5a0 <_ZN6Player7disableEv+0x4c>
  32b572:	6823      	ldr	r3, [r4, #0]
  32b574:	1c20      	adds	r0, r4, #0
  32b576:	6c5b      	ldr	r3, [r3, #68]
  32b578:	4798      	blx	r3
  32b57a:	2800      	cmp	r0, #0
  32b57c:	d004      	beq.n	32b588 <_ZN6Player7disableEv+0x34>
  32b57e:	6823      	ldr	r3, [r4, #0]
  32b580:	1c20      	adds	r0, r4, #0
  32b582:	2100      	movs	r1, #0
  32b584:	6e1b      	ldr	r3, [r3, #96]
  32b586:	4798      	blx	r3
  32b588:	6823      	ldr	r3, [r4, #0]
  32b58a:	1c20      	adds	r0, r4, #0
  32b58c:	6b9b      	ldr	r3, [r3, #56]
  32b58e:	4798      	blx	r3
  32b590:	1c30      	adds	r0, r6, #0
  32b592:	f7ea f821 	bl	3155d8 <_ZN9Character7disableEv>
  32b596:	6823      	ldr	r3, [r4, #0]
  32b598:	1c20      	adds	r0, r4, #0
  32b59a:	2101      	movs	r1, #1
  32b59c:	6f5b      	ldr	r3, [r3, #116]
  32b59e:	4798      	blx	r3
  32b5a0:	bd70      	pop	{r4, r5, r6, pc}
  32b5a2:	46c0      	nop			(mov r8, r8)
  32b5a4:	00348626 	.word	0x00348626
  32b5a8:	00002844 	.word	0x00002844
