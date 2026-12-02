/* _ZN12SoundManager13beginCutsceneEv
 * SoundManager::beginCutscene()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56134
 * Address: 0x0036e6e1  Size: 0xc0
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56134
 * Status: analysis listing
 */

0036e6e0 <_ZN12SoundManager13beginCutsceneEv>:
  36e6e0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  36e6e2:	465f      	mov	r7, fp
  36e6e4:	4656      	mov	r6, sl
  36e6e6:	464d      	mov	r5, r9
  36e6e8:	4644      	mov	r4, r8
  36e6ea:	b4f0      	push	{r4, r5, r6, r7}
  36e6ec:	4b29      	ldr	r3, [pc, #164]	(36e794 <_ZN12SoundManager13beginCutsceneEv+0xb4>)
  36e6ee:	4a2a      	ldr	r2, [pc, #168]	(36e798 <_ZN12SoundManager13beginCutsceneEv+0xb8>)
  36e6f0:	1c05      	adds	r5, r0, #0
  36e6f2:	447b      	add	r3, pc
  36e6f4:	589a      	ldr	r2, [r3, r2]
  36e6f6:	7812      	ldrb	r2, [r2, #0]
  36e6f8:	2a00      	cmp	r2, #0
  36e6fa:	d037      	beq.n	36e76c <_ZN12SoundManager13beginCutsceneEv+0x8c>
  36e6fc:	4a27      	ldr	r2, [pc, #156]	(36e79c <_ZN12SoundManager13beginCutsceneEv+0xbc>)
  36e6fe:	589b      	ldr	r3, [r3, r2]
  36e700:	681a      	ldr	r2, [r3, #0]
  36e702:	3201      	adds	r2, #1
  36e704:	601a      	str	r2, [r3, #0]
  36e706:	238c      	movs	r3, #140
  36e708:	009b      	lsls	r3, r3, #2
  36e70a:	58c1      	ldr	r1, [r0, r3]
  36e70c:	2210      	movs	r2, #16
  36e70e:	4211      	tst	r1, r2
  36e710:	d12c      	bne.n	36e76c <_ZN12SoundManager13beginCutsceneEv+0x8c>
  36e712:	430a      	orrs	r2, r1
  36e714:	50c2      	str	r2, [r0, r3]
  36e716:	2395      	movs	r3, #149
  36e718:	009b      	lsls	r3, r3, #2
  36e71a:	58c2      	ldr	r2, [r0, r3]
  36e71c:	2a00      	cmp	r2, #0
  36e71e:	dd25      	ble.n	36e76c <_ZN12SoundManager13beginCutsceneEv+0x8c>
  36e720:	2294      	movs	r2, #148
  36e722:	0092      	lsls	r2, r2, #2
  36e724:	4690      	mov	r8, r2
  36e726:	2280      	movs	r2, #128
  36e728:	03d2      	lsls	r2, r2, #15
  36e72a:	2700      	movs	r7, #0
  36e72c:	2600      	movs	r6, #0
  36e72e:	4693      	mov	fp, r2
  36e730:	4699      	mov	r9, r3
  36e732:	4642      	mov	r2, r8
  36e734:	58ab      	ldr	r3, [r5, r2]
  36e736:	465a      	mov	r2, fp
  36e738:	59db      	ldr	r3, [r3, r7]
  36e73a:	421a      	tst	r2, r3
  36e73c:	d01c      	beq.n	36e778 <_ZN12SoundManager13beginCutsceneEv+0x98>
  36e73e:	0133      	lsls	r3, r6, #4
  36e740:	469a      	mov	sl, r3
  36e742:	2400      	movs	r4, #0
  36e744:	69ea      	ldr	r2, [r5, #28]
  36e746:	00a3      	lsls	r3, r4, #2
  36e748:	18d3      	adds	r3, r2, r3
  36e74a:	4652      	mov	r2, sl
  36e74c:	5898      	ldr	r0, [r3, r2]
  36e74e:	2800      	cmp	r0, #0
  36e750:	d003      	beq.n	36e75a <_ZN12SoundManager13beginCutsceneEv+0x7a>
  36e752:	6803      	ldr	r3, [r0, #0]
  36e754:	2100      	movs	r1, #0
  36e756:	6a1b      	ldr	r3, [r3, #32]
  36e758:	4798      	blx	r3
  36e75a:	3401      	adds	r4, #1
  36e75c:	2c04      	cmp	r4, #4
  36e75e:	d1f1      	bne.n	36e744 <_ZN12SoundManager13beginCutsceneEv+0x64>
  36e760:	464a      	mov	r2, r9
  36e762:	58ab      	ldr	r3, [r5, r2]
  36e764:	3601      	adds	r6, #1
  36e766:	3738      	adds	r7, #56
  36e768:	42b3      	cmp	r3, r6
  36e76a:	dce2      	bgt.n	36e732 <_ZN12SoundManager13beginCutsceneEv+0x52>
  36e76c:	bc3c      	pop	{r2, r3, r4, r5}
  36e76e:	4690      	mov	r8, r2
  36e770:	4699      	mov	r9, r3
  36e772:	46a2      	mov	sl, r4
  36e774:	46ab      	mov	fp, r5
  36e776:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  36e778:	1c28      	adds	r0, r5, #0
  36e77a:	1c31      	adds	r1, r6, #0
  36e77c:	f7ff fef6 	bl	36e56c <_ZNK12SoundManager15isRestrictedSfxEi>
  36e780:	2800      	cmp	r0, #0
  36e782:	d1dc      	bne.n	36e73e <_ZN12SoundManager13beginCutsceneEv+0x5e>
  36e784:	464a      	mov	r2, r9
  36e786:	58ab      	ldr	r3, [r5, r2]
  36e788:	3601      	adds	r6, #1
  36e78a:	3738      	adds	r7, #56
  36e78c:	42b3      	cmp	r3, r6
  36e78e:	dcd0      	bgt.n	36e732 <_ZN12SoundManager13beginCutsceneEv+0x52>
  36e790:	e7ec      	b.n	36e76c <_ZN12SoundManager13beginCutsceneEv+0x8c>
  36e792:	46c0      	nop			(mov r8, r8)
  36e794:	00305492 	.word	0x00305492
  36e798:	00000a90 	.word	0x00000a90
  36e79c:	00002f78 	.word	0x00002f78
