/* _ZN9Character11filterSpeedEi
 * Character::filterSpeed(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68597
 * Address: 0x00316461  Size: 0x84
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68597
 * Status: analysis listing
 */

00316460 <_ZN9Character11filterSpeedEi>:
  316460:	b570      	push	{r4, r5, r6, lr}
  316462:	1c04      	adds	r4, r0, #0
  316464:	f778 f974 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  316468:	2800      	cmp	r0, #0
  31646a:	d128      	bne.n	3164be <_ZN9Character11filterSpeedEi+0x5e>
  31646c:	6823      	ldr	r3, [r4, #0]
  31646e:	1c20      	adds	r0, r4, #0
  316470:	6fdb      	ldr	r3, [r3, #124]
  316472:	4798      	blx	r3
  316474:	6c01      	ldr	r1, [r0, #64]
  316476:	6c45      	ldr	r5, [r0, #68]
  316478:	1c08      	adds	r0, r1, #0
  31647a:	f768 ee88 	blx	27f18c <_stack+0x1ff18c>
  31647e:	1c29      	adds	r1, r5, #0
  316480:	1c06      	adds	r6, r0, #0
  316482:	1c28      	adds	r0, r5, #0
  316484:	f768 ee82 	blx	27f18c <_stack+0x1ff18c>
  316488:	1c01      	adds	r1, r0, #0
  31648a:	1c30      	adds	r0, r6, #0
  31648c:	f768 eda6 	blx	27efdc <_stack+0x1fefdc>
  316490:	f768 e912 	blx	27e6b8 <_stack+0x1fe6b8>
  316494:	490e      	ldr	r1, [pc, #56]	(3164d0 <_ZN9Character11filterSpeedEi+0x70>)
  316496:	f768 ee0e 	blx	27f0b4 <_stack+0x1ff0b4>
  31649a:	490e      	ldr	r1, [pc, #56]	(3164d4 <_ZN9Character11filterSpeedEi+0x74>)
  31649c:	f768 ee76 	blx	27f18c <_stack+0x1ff18c>
  3164a0:	490d      	ldr	r1, [pc, #52]	(3164d8 <_ZN9Character11filterSpeedEi+0x78>)
  3164a2:	f768 ee74 	blx	27f18c <_stack+0x1ff18c>
  3164a6:	4d0d      	ldr	r5, [pc, #52]	(3164dc <_ZN9Character11filterSpeedEi+0x7c>)
  3164a8:	1c06      	adds	r6, r0, #0
  3164aa:	490d      	ldr	r1, [pc, #52]	(3164e0 <_ZN9Character11filterSpeedEi+0x80>)
  3164ac:	5960      	ldr	r0, [r4, r5]
  3164ae:	f768 ee6e 	blx	27f18c <_stack+0x1ff18c>
  3164b2:	1c01      	adds	r1, r0, #0
  3164b4:	1c30      	adds	r0, r6, #0
  3164b6:	f768 ed92 	blx	27efdc <_stack+0x1fefdc>
  3164ba:	5160      	str	r0, [r4, r5]
  3164bc:	bd70      	pop	{r4, r5, r6, pc}
  3164be:	6822      	ldr	r2, [r4, #0]
  3164c0:	2386      	movs	r3, #134
  3164c2:	005b      	lsls	r3, r3, #1
  3164c4:	58d3      	ldr	r3, [r2, r3]
  3164c6:	1c20      	adds	r0, r4, #0
  3164c8:	4798      	blx	r3
  3164ca:	6803      	ldr	r3, [r0, #0]
  3164cc:	6fdb      	ldr	r3, [r3, #124]
  3164ce:	e7d0      	b.n	316472 <_ZN9Character11filterSpeedEi+0x12>
  3164d0:	447a0000 	.word	0x447a0000
  3164d4:	45610000 	.word	0x45610000
  3164d8:	3c23d70b 	.word	0x3c23d70b
  3164dc:	0000044c 	.word	0x0000044c
  3164e0:	3f7d70a4 	.word	0x3f7d70a4
