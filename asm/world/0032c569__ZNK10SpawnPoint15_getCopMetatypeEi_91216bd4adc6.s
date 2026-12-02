/* _ZNK10SpawnPoint15_getCopMetatypeEi
 * SpawnPoint::_getCopMetatype(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69117
 * Address: 0x0032c569  Size: 0xa4
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69117
 * Status: analysis listing
 */

0032c568 <_ZNK10SpawnPoint15_getCopMetatypeEi>:
  32c568:	b510      	push	{r4, lr}
  32c56a:	4b26      	ldr	r3, [pc, #152]	(32c604 <_ZNK10SpawnPoint15_getCopMetatypeEi+0x9c>)
  32c56c:	447b      	add	r3, pc
  32c56e:	2904      	cmp	r1, #4
  32c570:	d031      	beq.n	32c5d6 <_ZNK10SpawnPoint15_getCopMetatypeEi+0x6e>
  32c572:	2905      	cmp	r1, #5
  32c574:	d021      	beq.n	32c5ba <_ZNK10SpawnPoint15_getCopMetatypeEi+0x52>
  32c576:	2903      	cmp	r1, #3
  32c578:	d00e      	beq.n	32c598 <_ZNK10SpawnPoint15_getCopMetatypeEi+0x30>
  32c57a:	4a23      	ldr	r2, [pc, #140]	(32c608 <_ZNK10SpawnPoint15_getCopMetatypeEi+0xa0>)
  32c57c:	589b      	ldr	r3, [r3, r2]
  32c57e:	222c      	movs	r2, #44
  32c580:	5c82      	ldrb	r2, [r0, r2]
  32c582:	0092      	lsls	r2, r2, #2
  32c584:	58d3      	ldr	r3, [r2, r3]
  32c586:	681b      	ldr	r3, [r3, #0]
  32c588:	2b08      	cmp	r3, #8
  32c58a:	d136      	bne.n	32c5fa <_ZNK10SpawnPoint15_getCopMetatypeEi+0x92>
  32c58c:	f176 fcd6 	bl	4a2f3c <_ZN6glitch2os10Randomizer4randEv>
  32c590:	07c3      	lsls	r3, r0, #31
  32c592:	d42e      	bmi.n	32c5f2 <_ZNK10SpawnPoint15_getCopMetatypeEi+0x8a>
  32c594:	20c4      	movs	r0, #196
  32c596:	bd10      	pop	{r4, pc}
  32c598:	4a1b      	ldr	r2, [pc, #108]	(32c608 <_ZNK10SpawnPoint15_getCopMetatypeEi+0xa0>)
  32c59a:	589b      	ldr	r3, [r3, r2]
  32c59c:	222c      	movs	r2, #44
  32c59e:	5c82      	ldrb	r2, [r0, r2]
  32c5a0:	0092      	lsls	r2, r2, #2
  32c5a2:	58d3      	ldr	r3, [r2, r3]
  32c5a4:	681b      	ldr	r3, [r3, #0]
  32c5a6:	2b08      	cmp	r3, #8
  32c5a8:	d0f0      	beq.n	32c58c <_ZNK10SpawnPoint15_getCopMetatypeEi+0x24>
  32c5aa:	203d      	movs	r0, #61
  32c5ac:	2b03      	cmp	r3, #3
  32c5ae:	d0f2      	beq.n	32c596 <_ZNK10SpawnPoint15_getCopMetatypeEi+0x2e>
  32c5b0:	2b05      	cmp	r3, #5
  32c5b2:	d020      	beq.n	32c5f6 <_ZNK10SpawnPoint15_getCopMetatypeEi+0x8e>
  32c5b4:	2001      	movs	r0, #1
  32c5b6:	4240      	negs	r0, r0
  32c5b8:	e7ed      	b.n	32c596 <_ZNK10SpawnPoint15_getCopMetatypeEi+0x2e>
  32c5ba:	4a13      	ldr	r2, [pc, #76]	(32c608 <_ZNK10SpawnPoint15_getCopMetatypeEi+0xa0>)
  32c5bc:	589b      	ldr	r3, [r3, r2]
  32c5be:	222c      	movs	r2, #44
  32c5c0:	5c82      	ldrb	r2, [r0, r2]
  32c5c2:	20be      	movs	r0, #190
  32c5c4:	0092      	lsls	r2, r2, #2
  32c5c6:	58d3      	ldr	r3, [r2, r3]
  32c5c8:	681b      	ldr	r3, [r3, #0]
  32c5ca:	2b08      	cmp	r3, #8
  32c5cc:	d0e3      	beq.n	32c596 <_ZNK10SpawnPoint15_getCopMetatypeEi+0x2e>
  32c5ce:	20bf      	movs	r0, #191
  32c5d0:	2b03      	cmp	r3, #3
  32c5d2:	d0e0      	beq.n	32c596 <_ZNK10SpawnPoint15_getCopMetatypeEi+0x2e>
  32c5d4:	e7ec      	b.n	32c5b0 <_ZNK10SpawnPoint15_getCopMetatypeEi+0x48>
  32c5d6:	4a0c      	ldr	r2, [pc, #48]	(32c608 <_ZNK10SpawnPoint15_getCopMetatypeEi+0xa0>)
  32c5d8:	589b      	ldr	r3, [r3, r2]
  32c5da:	222c      	movs	r2, #44
  32c5dc:	5c82      	ldrb	r2, [r0, r2]
  32c5de:	205b      	movs	r0, #91
  32c5e0:	0092      	lsls	r2, r2, #2
  32c5e2:	58d3      	ldr	r3, [r2, r3]
  32c5e4:	681b      	ldr	r3, [r3, #0]
  32c5e6:	2b08      	cmp	r3, #8
  32c5e8:	d0d5      	beq.n	32c596 <_ZNK10SpawnPoint15_getCopMetatypeEi+0x2e>
  32c5ea:	205c      	movs	r0, #92
  32c5ec:	2b03      	cmp	r3, #3
  32c5ee:	d0d2      	beq.n	32c596 <_ZNK10SpawnPoint15_getCopMetatypeEi+0x2e>
  32c5f0:	e7de      	b.n	32c5b0 <_ZNK10SpawnPoint15_getCopMetatypeEi+0x48>
  32c5f2:	205a      	movs	r0, #90
  32c5f4:	e7cf      	b.n	32c596 <_ZNK10SpawnPoint15_getCopMetatypeEi+0x2e>
  32c5f6:	203b      	movs	r0, #59
  32c5f8:	e7cd      	b.n	32c596 <_ZNK10SpawnPoint15_getCopMetatypeEi+0x2e>
  32c5fa:	203c      	movs	r0, #60
  32c5fc:	2b03      	cmp	r3, #3
  32c5fe:	d1d9      	bne.n	32c5b4 <_ZNK10SpawnPoint15_getCopMetatypeEi+0x4c>
  32c600:	e7c9      	b.n	32c596 <_ZNK10SpawnPoint15_getCopMetatypeEi+0x2e>
  32c602:	46c0      	nop			(mov r8, r8)
  32c604:	00347618 	.word	0x00347618
  32c608:	000009c0 	.word	0x000009c0
