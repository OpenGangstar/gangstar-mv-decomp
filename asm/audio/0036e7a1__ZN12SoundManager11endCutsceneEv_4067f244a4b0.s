/* _ZN12SoundManager11endCutsceneEv
 * SoundManager::endCutscene()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71367
 * Address: 0x0036e7a1  Size: 0x130
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71367
 * Status: analysis listing
 */

0036e7a0 <_ZN12SoundManager11endCutsceneEv>:
  36e7a0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  36e7a2:	465f      	mov	r7, fp
  36e7a4:	4656      	mov	r6, sl
  36e7a6:	464d      	mov	r5, r9
  36e7a8:	4644      	mov	r4, r8
  36e7aa:	b4f0      	push	{r4, r5, r6, r7}
  36e7ac:	4b45      	ldr	r3, [pc, #276]	(36e8c4 <_ZN12SoundManager11endCutsceneEv+0x124>)
  36e7ae:	4a46      	ldr	r2, [pc, #280]	(36e8c8 <_ZN12SoundManager11endCutsceneEv+0x128>)
  36e7b0:	1c05      	adds	r5, r0, #0
  36e7b2:	447b      	add	r3, pc
  36e7b4:	589a      	ldr	r2, [r3, r2]
  36e7b6:	7812      	ldrb	r2, [r2, #0]
  36e7b8:	2a00      	cmp	r2, #0
  36e7ba:	d043      	beq.n	36e844 <_ZN12SoundManager11endCutsceneEv+0xa4>
  36e7bc:	228c      	movs	r2, #140
  36e7be:	0092      	lsls	r2, r2, #2
  36e7c0:	5880      	ldr	r0, [r0, r2]
  36e7c2:	2110      	movs	r1, #16
  36e7c4:	4208      	tst	r0, r1
  36e7c6:	d03d      	beq.n	36e844 <_ZN12SoundManager11endCutsceneEv+0xa4>
  36e7c8:	4840      	ldr	r0, [pc, #256]	(36e8cc <_ZN12SoundManager11endCutsceneEv+0x12c>)
  36e7ca:	5818      	ldr	r0, [r3, r0]
  36e7cc:	6803      	ldr	r3, [r0, #0]
  36e7ce:	3b01      	subs	r3, #1
  36e7d0:	6003      	str	r3, [r0, #0]
  36e7d2:	2b00      	cmp	r3, #0
  36e7d4:	d136      	bne.n	36e844 <_ZN12SoundManager11endCutsceneEv+0xa4>
  36e7d6:	58ab      	ldr	r3, [r5, r2]
  36e7d8:	438b      	bics	r3, r1
  36e7da:	50ab      	str	r3, [r5, r2]
  36e7dc:	2395      	movs	r3, #149
  36e7de:	009b      	lsls	r3, r3, #2
  36e7e0:	58eb      	ldr	r3, [r5, r3]
  36e7e2:	2b00      	cmp	r3, #0
  36e7e4:	dd2e      	ble.n	36e844 <_ZN12SoundManager11endCutsceneEv+0xa4>
  36e7e6:	2194      	movs	r1, #148
  36e7e8:	008b      	lsls	r3, r1, #2
  36e7ea:	2180      	movs	r1, #128
  36e7ec:	469a      	mov	sl, r3
  36e7ee:	03cb      	lsls	r3, r1, #15
  36e7f0:	218a      	movs	r1, #138
  36e7f2:	2600      	movs	r6, #0
  36e7f4:	469b      	mov	fp, r3
  36e7f6:	008b      	lsls	r3, r1, #2
  36e7f8:	46b0      	mov	r8, r6
  36e7fa:	2700      	movs	r7, #0
  36e7fc:	4699      	mov	r9, r3
  36e7fe:	4651      	mov	r1, sl
  36e800:	586b      	ldr	r3, [r5, r1]
  36e802:	4659      	mov	r1, fp
  36e804:	4443      	add	r3, r8
  36e806:	681a      	ldr	r2, [r3, #0]
  36e808:	4211      	tst	r1, r2
  36e80a:	d021      	beq.n	36e850 <_ZN12SoundManager11endCutsceneEv+0xb0>
  36e80c:	4649      	mov	r1, r9
  36e80e:	586a      	ldr	r2, [r5, r1]
  36e810:	2400      	movs	r4, #0
  36e812:	42ba      	cmp	r2, r7
  36e814:	d032      	beq.n	36e87c <_ZN12SoundManager11endCutsceneEv+0xdc>
  36e816:	69ea      	ldr	r2, [r5, #28]
  36e818:	00a3      	lsls	r3, r4, #2
  36e81a:	18d3      	adds	r3, r2, r3
  36e81c:	5998      	ldr	r0, [r3, r6]
  36e81e:	2800      	cmp	r0, #0
  36e820:	d004      	beq.n	36e82c <_ZN12SoundManager11endCutsceneEv+0x8c>
  36e822:	6803      	ldr	r3, [r0, #0]
  36e824:	21fe      	movs	r1, #254
  36e826:	0589      	lsls	r1, r1, #22
  36e828:	6a1b      	ldr	r3, [r3, #32]
  36e82a:	4798      	blx	r3
  36e82c:	3401      	adds	r4, #1
  36e82e:	2c04      	cmp	r4, #4
  36e830:	d1f1      	bne.n	36e816 <_ZN12SoundManager11endCutsceneEv+0x76>
  36e832:	2338      	movs	r3, #56
  36e834:	4498      	add	r8, r3
  36e836:	2395      	movs	r3, #149
  36e838:	009b      	lsls	r3, r3, #2
  36e83a:	58eb      	ldr	r3, [r5, r3]
  36e83c:	3701      	adds	r7, #1
  36e83e:	3610      	adds	r6, #16
  36e840:	42bb      	cmp	r3, r7
  36e842:	dcdc      	bgt.n	36e7fe <_ZN12SoundManager11endCutsceneEv+0x5e>
  36e844:	bc3c      	pop	{r2, r3, r4, r5}
  36e846:	4690      	mov	r8, r2
  36e848:	4699      	mov	r9, r3
  36e84a:	46a2      	mov	sl, r4
  36e84c:	46ab      	mov	fp, r5
  36e84e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  36e850:	1c28      	adds	r0, r5, #0
  36e852:	1c39      	adds	r1, r7, #0
  36e854:	f7ff fe8a 	bl	36e56c <_ZNK12SoundManager15isRestrictedSfxEi>
  36e858:	2800      	cmp	r0, #0
  36e85a:	d0ea      	beq.n	36e832 <_ZN12SoundManager11endCutsceneEv+0x92>
  36e85c:	2400      	movs	r4, #0
  36e85e:	69ea      	ldr	r2, [r5, #28]
  36e860:	00a3      	lsls	r3, r4, #2
  36e862:	18d3      	adds	r3, r2, r3
  36e864:	5998      	ldr	r0, [r3, r6]
  36e866:	2800      	cmp	r0, #0
  36e868:	d004      	beq.n	36e874 <_ZN12SoundManager11endCutsceneEv+0xd4>
  36e86a:	6803      	ldr	r3, [r0, #0]
  36e86c:	21fe      	movs	r1, #254
  36e86e:	0589      	lsls	r1, r1, #22
  36e870:	6a1b      	ldr	r3, [r3, #32]
  36e872:	4798      	blx	r3
  36e874:	3401      	adds	r4, #1
  36e876:	2c04      	cmp	r4, #4
  36e878:	d1f1      	bne.n	36e85e <_ZN12SoundManager11endCutsceneEv+0xbe>
  36e87a:	e7da      	b.n	36e832 <_ZN12SoundManager11endCutsceneEv+0x92>
  36e87c:	218c      	movs	r1, #140
  36e87e:	0089      	lsls	r1, r1, #2
  36e880:	586a      	ldr	r2, [r5, r1]
  36e882:	2101      	movs	r1, #1
  36e884:	420a      	tst	r2, r1
  36e886:	d10d      	bne.n	36e8a4 <_ZN12SoundManager11endCutsceneEv+0x104>
  36e888:	685b      	ldr	r3, [r3, #4]
  36e88a:	2b00      	cmp	r3, #0
  36e88c:	db0b      	blt.n	36e8a6 <_ZN12SoundManager11endCutsceneEv+0x106>
  36e88e:	69ea      	ldr	r2, [r5, #28]
  36e890:	009b      	lsls	r3, r3, #2
  36e892:	18d3      	adds	r3, r2, r3
  36e894:	5998      	ldr	r0, [r3, r6]
  36e896:	2800      	cmp	r0, #0
  36e898:	d0cb      	beq.n	36e832 <_ZN12SoundManager11endCutsceneEv+0x92>
  36e89a:	6803      	ldr	r3, [r0, #0]
  36e89c:	2100      	movs	r1, #0
  36e89e:	68db      	ldr	r3, [r3, #12]
  36e8a0:	4798      	blx	r3
  36e8a2:	e7c6      	b.n	36e832 <_ZN12SoundManager11endCutsceneEv+0x92>
  36e8a4:	685b      	ldr	r3, [r3, #4]
  36e8a6:	1c5a      	adds	r2, r3, #1
  36e8a8:	d0c3      	beq.n	36e832 <_ZN12SoundManager11endCutsceneEv+0x92>
  36e8aa:	69ea      	ldr	r2, [r5, #28]
  36e8ac:	009b      	lsls	r3, r3, #2
  36e8ae:	18d3      	adds	r3, r2, r3
  36e8b0:	5998      	ldr	r0, [r3, r6]
  36e8b2:	2800      	cmp	r0, #0
  36e8b4:	d0bd      	beq.n	36e832 <_ZN12SoundManager11endCutsceneEv+0x92>
  36e8b6:	6803      	ldr	r3, [r0, #0]
  36e8b8:	21fe      	movs	r1, #254
  36e8ba:	0589      	lsls	r1, r1, #22
  36e8bc:	6a1b      	ldr	r3, [r3, #32]
  36e8be:	4798      	blx	r3
  36e8c0:	e7b7      	b.n	36e832 <_ZN12SoundManager11endCutsceneEv+0x92>
  36e8c2:	46c0      	nop			(mov r8, r8)
  36e8c4:	003053d2 	.word	0x003053d2
  36e8c8:	00000a90 	.word	0x00000a90
  36e8cc:	00002f78 	.word	0x00002f78
