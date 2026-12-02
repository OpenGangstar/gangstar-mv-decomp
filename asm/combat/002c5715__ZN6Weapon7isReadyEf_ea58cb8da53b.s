/* _ZN6Weapon7isReadyEf
 * Weapon::isReady(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61762
 * Address: 0x002c5715  Size: 0x8c
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61762
 * Status: analysis listing
 */

002c5714 <_ZN6Weapon7isReadyEf>:
  2c5714:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2c5716:	1c04      	adds	r4, r0, #0
  2c5718:	1c0d      	adds	r5, r1, #0
  2c571a:	f7ff ff55 	bl	2c55c8 <_ZNK6Weapon11isAutomaticEv>
  2c571e:	2800      	cmp	r0, #0
  2c5720:	d001      	beq.n	2c5726 <_ZN6Weapon7isReadyEf+0x12>
  2c5722:	25fe      	movs	r5, #254
  2c5724:	05ad      	lsls	r5, r5, #22
  2c5726:	1c20      	adds	r0, r4, #0
  2c5728:	f7ff ff5a 	bl	2c55e0 <_ZNK6Weapon12isProjectileEv>
  2c572c:	2800      	cmp	r0, #0
  2c572e:	d002      	beq.n	2c5736 <_ZN6Weapon7isReadyEf+0x22>
  2c5730:	6fe3      	ldr	r3, [r4, #124]
  2c5732:	2b00      	cmp	r3, #0
  2c5734:	d026      	beq.n	2c5784 <_ZN6Weapon7isReadyEf+0x70>
  2c5736:	1c20      	adds	r0, r4, #0
  2c5738:	f7ff ff08 	bl	2c554c <_ZNK6Weapon17getShootfrequencyEv>
  2c573c:	1c07      	adds	r7, r0, #0
  2c573e:	f7bc fe63 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c5742:	4b15      	ldr	r3, [pc, #84]	(2c5798 <_ZN6Weapon7isReadyEf+0x84>)
  2c5744:	2600      	movs	r6, #0
  2c5746:	58c3      	ldr	r3, [r0, r3]
  2c5748:	6a18      	ldr	r0, [r3, #32]
  2c574a:	6803      	ldr	r3, [r0, #0]
  2c574c:	691b      	ldr	r3, [r3, #16]
  2c574e:	4798      	blx	r3
  2c5750:	6ea3      	ldr	r3, [r4, #104]
  2c5752:	1ac0      	subs	r0, r0, r3
  2c5754:	f7b9 e864 	blx	27e820 <_stack+0x1fe820>
  2c5758:	1c04      	adds	r4, r0, #0
  2c575a:	1c38      	adds	r0, r7, #0
  2c575c:	f7b9 eb18 	blx	27ed90 <_stack+0x1fed90>
  2c5760:	1c29      	adds	r1, r5, #0
  2c5762:	f7b9 ed14 	blx	27f18c <_stack+0x1ff18c>
  2c5766:	1c01      	adds	r1, r0, #0
  2c5768:	480c      	ldr	r0, [pc, #48]	(2c579c <_ZN6Weapon7isReadyEf+0x88>)
  2c576a:	f7b9 eca4 	blx	27f0b4 <_stack+0x1ff0b4>
  2c576e:	1c01      	adds	r1, r0, #0
  2c5770:	1c20      	adds	r0, r4, #0
  2c5772:	f7b9 e904 	blx	27e97c <_stack+0x1fe97c>
  2c5776:	2800      	cmp	r0, #0
  2c5778:	d102      	bne.n	2c5780 <_ZN6Weapon7isReadyEf+0x6c>
  2c577a:	0636      	lsls	r6, r6, #24
  2c577c:	0e30      	lsrs	r0, r6, #24
  2c577e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2c5780:	2601      	movs	r6, #1
  2c5782:	e7fa      	b.n	2c577a <_ZN6Weapon7isReadyEf+0x66>
  2c5784:	2380      	movs	r3, #128
  2c5786:	58e3      	ldr	r3, [r4, r3]
  2c5788:	2b00      	cmp	r3, #0
  2c578a:	d1d4      	bne.n	2c5736 <_ZN6Weapon7isReadyEf+0x22>
  2c578c:	2384      	movs	r3, #132
  2c578e:	58e3      	ldr	r3, [r4, r3]
  2c5790:	2b00      	cmp	r3, #0
  2c5792:	d1d0      	bne.n	2c5736 <_ZN6Weapon7isReadyEf+0x22>
  2c5794:	2000      	movs	r0, #0
  2c5796:	e7f2      	b.n	2c577e <_ZN6Weapon7isReadyEf+0x6a>
  2c5798:	000179bc 	.word	0x000179bc
  2c579c:	447a0000 	.word	0x447a0000
