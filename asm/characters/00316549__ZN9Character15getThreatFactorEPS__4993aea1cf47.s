/* _ZN9Character15getThreatFactorEPS_
 * Character::getThreatFactor(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67923
 * Address: 0x00316549  Size: 0xe8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67923
 * Status: analysis listing
 */

00316548 <_ZN9Character15getThreatFactorEPS_>:
  316548:	b570      	push	{r4, r5, r6, lr}
  31654a:	1c06      	adds	r6, r0, #0
  31654c:	1c08      	adds	r0, r1, #0
  31654e:	1c0c      	adds	r4, r1, #0
  316550:	f778 f8fe 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  316554:	2800      	cmp	r0, #0
  316556:	d04e      	beq.n	3165f6 <_ZN9Character15getThreatFactorEPS_+0xae>
  316558:	25fc      	movs	r5, #252
  31655a:	05ad      	lsls	r5, r5, #22
  31655c:	6822      	ldr	r2, [r4, #0]
  31655e:	2384      	movs	r3, #132
  316560:	1c20      	adds	r0, r4, #0
  316562:	58d3      	ldr	r3, [r2, r3]
  316564:	4798      	blx	r3
  316566:	2819      	cmp	r0, #25
  316568:	dc04      	bgt.n	316574 <_ZN9Character15getThreatFactorEPS_+0x2c>
  31656a:	1c28      	adds	r0, r5, #0
  31656c:	2100      	movs	r1, #0
  31656e:	f768 ee0e 	blx	27f18c <_stack+0x1ff18c>
  316572:	1c05      	adds	r5, r0, #0
  316574:	1c20      	adds	r0, r4, #0
  316576:	f7f5 ff7b 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  31657a:	2800      	cmp	r0, #0
  31657c:	d004      	beq.n	316588 <_ZN9Character15getThreatFactorEPS_+0x40>
  31657e:	1c28      	adds	r0, r5, #0
  316580:	1c29      	adds	r1, r5, #0
  316582:	f768 ed2c 	blx	27efdc <_stack+0x1fefdc>
  316586:	1c05      	adds	r5, r0, #0
  316588:	4b28      	ldr	r3, [pc, #160]	(31662c <_ZN9Character15getThreatFactorEPS_+0xe4>)
  31658a:	58f3      	ldr	r3, [r6, r3]
  31658c:	429c      	cmp	r4, r3
  31658e:	d03b      	beq.n	316608 <_ZN9Character15getThreatFactorEPS_+0xc0>
  316590:	4b26      	ldr	r3, [pc, #152]	(31662c <_ZN9Character15getThreatFactorEPS_+0xe4>)
  316592:	58e3      	ldr	r3, [r4, r3]
  316594:	429e      	cmp	r6, r3
  316596:	d041      	beq.n	31661c <_ZN9Character15getThreatFactorEPS_+0xd4>
  316598:	1c20      	adds	r0, r4, #0
  31659a:	f7f7 f9df 	bl	30d95c <_ZNK9Character6isDownEv>
  31659e:	2800      	cmp	r0, #0
  3165a0:	d005      	beq.n	3165ae <_ZN9Character15getThreatFactorEPS_+0x66>
  3165a2:	21fa      	movs	r1, #250
  3165a4:	1c28      	adds	r0, r5, #0
  3165a6:	0589      	lsls	r1, r1, #22
  3165a8:	f768 edf0 	blx	27f18c <_stack+0x1ff18c>
  3165ac:	1c05      	adds	r5, r0, #0
  3165ae:	1c20      	adds	r0, r4, #0
  3165b0:	f7f6 f954 	bl	30c85c <_ZNK9Character12isKnockedOutEv>
  3165b4:	2800      	cmp	r0, #0
  3165b6:	d004      	beq.n	3165c2 <_ZN9Character15getThreatFactorEPS_+0x7a>
  3165b8:	1c28      	adds	r0, r5, #0
  3165ba:	2100      	movs	r1, #0
  3165bc:	f768 ede6 	blx	27f18c <_stack+0x1ff18c>
  3165c0:	1c05      	adds	r5, r0, #0
  3165c2:	23b3      	movs	r3, #179
  3165c4:	00db      	lsls	r3, r3, #3
  3165c6:	58e3      	ldr	r3, [r4, r3]
  3165c8:	2b01      	cmp	r3, #1
  3165ca:	d017      	beq.n	3165fc <_ZN9Character15getThreatFactorEPS_+0xb4>
  3165cc:	21ff      	movs	r1, #255
  3165ce:	1c28      	adds	r0, r5, #0
  3165d0:	0589      	lsls	r1, r1, #22
  3165d2:	f768 eddc 	blx	27f18c <_stack+0x1ff18c>
  3165d6:	1c05      	adds	r5, r0, #0
  3165d8:	f7ad f890 	bl	2c36fc <_ZN15FactionsManager11getInstanceEv>
  3165dc:	23b3      	movs	r3, #179
  3165de:	00db      	lsls	r3, r3, #3
  3165e0:	58f1      	ldr	r1, [r6, r3]
  3165e2:	58e2      	ldr	r2, [r4, r3]
  3165e4:	f00b fc08 	bl	321df8 <_ZN15FactionsManager18getReputationLevelEii>
  3165e8:	4240      	negs	r0, r0
  3165ea:	f768 ebd2 	blx	27ed90 <_stack+0x1fed90>
  3165ee:	1c29      	adds	r1, r5, #0
  3165f0:	f768 ecf4 	blx	27efdc <_stack+0x1fefdc>
  3165f4:	bd70      	pop	{r4, r5, r6, pc}
  3165f6:	25fe      	movs	r5, #254
  3165f8:	05ad      	lsls	r5, r5, #22
  3165fa:	e7af      	b.n	31655c <_ZN9Character15getThreatFactorEPS_+0x14>
  3165fc:	1c28      	adds	r0, r5, #0
  3165fe:	2100      	movs	r1, #0
  316600:	f768 edc4 	blx	27f18c <_stack+0x1ff18c>
  316604:	1c05      	adds	r5, r0, #0
  316606:	e7e7      	b.n	3165d8 <_ZN9Character15getThreatFactorEPS_+0x90>
  316608:	21ff      	movs	r1, #255
  31660a:	1c28      	adds	r0, r5, #0
  31660c:	0589      	lsls	r1, r1, #22
  31660e:	f768 edbe 	blx	27f18c <_stack+0x1ff18c>
  316612:	4b06      	ldr	r3, [pc, #24]	(31662c <_ZN9Character15getThreatFactorEPS_+0xe4>)
  316614:	1c05      	adds	r5, r0, #0
  316616:	58e3      	ldr	r3, [r4, r3]
  316618:	429e      	cmp	r6, r3
  31661a:	d1bd      	bne.n	316598 <_ZN9Character15getThreatFactorEPS_+0x50>
  31661c:	21ff      	movs	r1, #255
  31661e:	1c28      	adds	r0, r5, #0
  316620:	0589      	lsls	r1, r1, #22
  316622:	f768 edb4 	blx	27f18c <_stack+0x1ff18c>
  316626:	1c05      	adds	r5, r0, #0
  316628:	e7b6      	b.n	316598 <_ZN9Character15getThreatFactorEPS_+0x50>
  31662a:	46c0      	nop			(mov r8, r8)
  31662c:	0000064c 	.word	0x0000064c
