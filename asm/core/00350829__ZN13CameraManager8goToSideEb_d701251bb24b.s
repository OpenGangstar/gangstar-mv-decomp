/* _ZN13CameraManager8goToSideEb
 * CameraManager::goToSide(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70408
 * Address: 0x00350829  Size: 0xc0
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70408
 * Status: analysis listing
 */

00350828 <_ZN13CameraManager8goToSideEb>:
  350828:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  35082a:	465f      	mov	r7, fp
  35082c:	4656      	mov	r6, sl
  35082e:	464d      	mov	r5, r9
  350830:	4644      	mov	r4, r8
  350832:	b4f0      	push	{r4, r5, r6, r7}
  350834:	1c04      	adds	r4, r0, #0
  350836:	6880      	ldr	r0, [r0, #8]
  350838:	468b      	mov	fp, r1
  35083a:	f7ff fbad 	bl	34ff98 <_ZNK6Camera11getPositionEv>
  35083e:	6806      	ldr	r6, [r0, #0]
  350840:	6845      	ldr	r5, [r0, #4]
  350842:	6887      	ldr	r7, [r0, #8]
  350844:	68a0      	ldr	r0, [r4, #8]
  350846:	f7ff fba9 	bl	34ff9c <_ZNK6Camera9getLookAtEv>
  35084a:	6803      	ldr	r3, [r0, #0]
  35084c:	4659      	mov	r1, fp
  35084e:	4698      	mov	r8, r3
  350850:	6843      	ldr	r3, [r0, #4]
  350852:	6880      	ldr	r0, [r0, #8]
  350854:	469a      	mov	sl, r3
  350856:	4681      	mov	r9, r0
  350858:	68a0      	ldr	r0, [r4, #8]
  35085a:	6803      	ldr	r3, [r0, #0]
  35085c:	6a9b      	ldr	r3, [r3, #40]
  35085e:	4798      	blx	r3
  350860:	68a0      	ldr	r0, [r4, #8]
  350862:	f7ff fb99 	bl	34ff98 <_ZNK6Camera11getPositionEv>
  350866:	6883      	ldr	r3, [r0, #8]
  350868:	6801      	ldr	r1, [r0, #0]
  35086a:	6842      	ldr	r2, [r0, #4]
  35086c:	6327      	str	r7, [r4, #48]
  35086e:	64a7      	str	r7, [r4, #72]
  350870:	4f1c      	ldr	r7, [pc, #112]	(3508e4 <_ZN13CameraManager8goToSideEb+0xbc>)
  350872:	62a6      	str	r6, [r4, #40]
  350874:	62e5      	str	r5, [r4, #44]
  350876:	6426      	str	r6, [r4, #64]
  350878:	6465      	str	r5, [r4, #68]
  35087a:	2600      	movs	r6, #0
  35087c:	2501      	movs	r5, #1
  35087e:	63e3      	str	r3, [r4, #60]
  350880:	2354      	movs	r3, #84
  350882:	54e5      	strb	r5, [r4, r3]
  350884:	6361      	str	r1, [r4, #52]
  350886:	63a2      	str	r2, [r4, #56]
  350888:	64e6      	str	r6, [r4, #76]
  35088a:	6525      	str	r5, [r4, #80]
  35088c:	65a7      	str	r7, [r4, #88]
  35088e:	68a0      	ldr	r0, [r4, #8]
  350890:	f7ff fb84 	bl	34ff9c <_ZNK6Camera9getLookAtEv>
  350894:	6801      	ldr	r1, [r0, #0]
  350896:	6842      	ldr	r2, [r0, #4]
  350898:	6883      	ldr	r3, [r0, #8]
  35089a:	4640      	mov	r0, r8
  35089c:	65e0      	str	r0, [r4, #92]
  35089e:	4650      	mov	r0, sl
  3508a0:	6620      	str	r0, [r4, #96]
  3508a2:	4648      	mov	r0, r9
  3508a4:	6660      	str	r0, [r4, #100]
  3508a6:	6723      	str	r3, [r4, #112]
  3508a8:	4640      	mov	r0, r8
  3508aa:	2380      	movs	r3, #128
  3508ac:	50e6      	str	r6, [r4, r3]
  3508ae:	6760      	str	r0, [r4, #116]
  3508b0:	2384      	movs	r3, #132
  3508b2:	4650      	mov	r0, sl
  3508b4:	50e5      	str	r5, [r4, r3]
  3508b6:	67a0      	str	r0, [r4, #120]
  3508b8:	238c      	movs	r3, #140
  3508ba:	4648      	mov	r0, r9
  3508bc:	50e7      	str	r7, [r4, r3]
  3508be:	67e0      	str	r0, [r4, #124]
  3508c0:	2388      	movs	r3, #136
  3508c2:	68a0      	ldr	r0, [r4, #8]
  3508c4:	54e5      	strb	r5, [r4, r3]
  3508c6:	66e2      	str	r2, [r4, #108]
  3508c8:	2325      	movs	r3, #37
  3508ca:	2200      	movs	r2, #0
  3508cc:	66a1      	str	r1, [r4, #104]
  3508ce:	54e2      	strb	r2, [r4, r3]
  3508d0:	6803      	ldr	r3, [r0, #0]
  3508d2:	68db      	ldr	r3, [r3, #12]
  3508d4:	4798      	blx	r3
  3508d6:	bc3c      	pop	{r2, r3, r4, r5}
  3508d8:	4690      	mov	r8, r2
  3508da:	4699      	mov	r9, r3
  3508dc:	46a2      	mov	sl, r4
  3508de:	46ab      	mov	fp, r5
  3508e0:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3508e2:	46c0      	nop			(mov r8, r8)
  3508e4:	3e99999a 	.word	0x3e99999a
