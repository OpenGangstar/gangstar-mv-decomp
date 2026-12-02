/* _ZN6Player12jumpFinishedEv
 * Player::jumpFinished()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51647
 * Address: 0x00328131  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51647
 * Status: analysis listing
 */

00328130 <_ZN6Player12jumpFinishedEv>:
  328130:	b570      	push	{r4, r5, r6, lr}
  328132:	4b09      	ldr	r3, [pc, #36]	(328158 <_ZN6Player12jumpFinishedEv+0x28>)
  328134:	4c09      	ldr	r4, [pc, #36]	(32815c <_ZN6Player12jumpFinishedEv+0x2c>)
  328136:	1c05      	adds	r5, r0, #0
  328138:	2164      	movs	r1, #100
  32813a:	58c0      	ldr	r0, [r0, r3]
  32813c:	447c      	add	r4, pc
  32813e:	f756 eb5e 	blx	27e7fc <_stack+0x1fe7fc>
  328142:	1e01      	subs	r1, r0, #0
  328144:	dd04      	ble.n	328150 <_ZN6Player12jumpFinishedEv+0x20>
  328146:	4b06      	ldr	r3, [pc, #24]	(328160 <_ZN6Player12jumpFinishedEv+0x30>)
  328148:	58e3      	ldr	r3, [r4, r3]
  32814a:	6818      	ldr	r0, [r3, #0]
  32814c:	f7a5 f876 	bl	2cd23c <_ZN18AchievementManager10recordJumpEi>
  328150:	4b01      	ldr	r3, [pc, #4]	(328158 <_ZN6Player12jumpFinishedEv+0x28>)
  328152:	2200      	movs	r2, #0
  328154:	50ea      	str	r2, [r5, r3]
  328156:	bd70      	pop	{r4, r5, r6, pc}
  328158:	000007b4 	.word	0x000007b4
  32815c:	0034ba48 	.word	0x0034ba48
  328160:	00000950 	.word	0x00000950
