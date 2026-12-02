/* _ZN6Player12justStoleCarEP7Vehicle
 * Player::justStoleCar(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49886
 * Address: 0x003280b9  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49886
 * Status: analysis listing
 */

003280b8 <_ZN6Player12justStoleCarEP7Vehicle>:
  3280b8:	b570      	push	{r4, r5, r6, lr}
  3280ba:	4b19      	ldr	r3, [pc, #100]	(328120 <_ZN6Player12justStoleCarEP7Vehicle+0x68>)
  3280bc:	447b      	add	r3, pc
  3280be:	1e0c      	subs	r4, r1, #0
  3280c0:	d020      	beq.n	328104 <_ZN6Player12justStoleCarEP7Vehicle+0x4c>
  3280c2:	4a18      	ldr	r2, [pc, #96]	(328124 <_ZN6Player12justStoleCarEP7Vehicle+0x6c>)
  3280c4:	1c20      	adds	r0, r4, #0
  3280c6:	589b      	ldr	r3, [r3, r2]
  3280c8:	681d      	ldr	r5, [r3, #0]
  3280ca:	f01e fc65 	bl	346998 <_ZN7Vehicle19getcarAchievementIDEv>
  3280ce:	1c01      	adds	r1, r0, #0
  3280d0:	1c28      	adds	r0, r5, #0
  3280d2:	f7a5 f961 	bl	2cd398 <_ZN18AchievementManager12recordAllCarEi>
  3280d6:	1c20      	adds	r0, r4, #0
  3280d8:	f01e fc42 	bl	346960 <_ZN7Vehicle16getHasBeenStolenEv>
  3280dc:	2800      	cmp	r0, #0
  3280de:	d012      	beq.n	328106 <_ZN6Player12justStoleCarEP7Vehicle+0x4e>
  3280e0:	1c20      	adds	r0, r4, #0
  3280e2:	f01e fc37 	bl	346954 <_ZN7Vehicle16setHasBeenStolenEv>
  3280e6:	1c20      	adds	r0, r4, #0
  3280e8:	f01e fb5c 	bl	3467a4 <_ZN7Vehicle16resetPreviousPosEv>
  3280ec:	23a0      	movs	r3, #160
  3280ee:	009b      	lsls	r3, r3, #2
  3280f0:	58e3      	ldr	r3, [r4, r3]
  3280f2:	2b00      	cmp	r3, #0
  3280f4:	d006      	beq.n	328104 <_ZN6Player12justStoleCarEP7Vehicle+0x4c>
  3280f6:	4a0c      	ldr	r2, [pc, #48]	(328128 <_ZN6Player12justStoleCarEP7Vehicle+0x70>)
  3280f8:	5899      	ldr	r1, [r3, r2]
  3280fa:	0748      	lsls	r0, r1, #29
  3280fc:	d402      	bmi.n	328104 <_ZN6Player12justStoleCarEP7Vehicle+0x4c>
  3280fe:	480b      	ldr	r0, [pc, #44]	(32812c <_ZN6Player12justStoleCarEP7Vehicle+0x74>)
  328100:	4001      	ands	r1, r0
  328102:	5099      	str	r1, [r3, r2]
  328104:	bd70      	pop	{r4, r5, r6, pc}
  328106:	23c0      	movs	r3, #192
  328108:	005b      	lsls	r3, r3, #1
  32810a:	58e3      	ldr	r3, [r4, r3]
  32810c:	03d8      	lsls	r0, r3, #15
  32810e:	d4e7      	bmi.n	3280e0 <_ZN6Player12justStoleCarEP7Vehicle+0x28>
  328110:	1c20      	adds	r0, r4, #0
  328112:	f01e fc41 	bl	346998 <_ZN7Vehicle19getcarAchievementIDEv>
  328116:	1c01      	adds	r1, r0, #0
  328118:	1c28      	adds	r0, r5, #0
  32811a:	f7a5 f9e5 	bl	2cd4e8 <_ZN18AchievementManager15recordCarStolenEi>
  32811e:	e7df      	b.n	3280e0 <_ZN6Player12justStoleCarEP7Vehicle+0x28>
  328120:	0034bac8 	.word	0x0034bac8
  328124:	00000950 	.word	0x00000950
  328128:	00000584 	.word	0x00000584
  32812c:	ff7fffff 	.word	0xff7fffff
