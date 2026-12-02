/* _ZN7Vehicle19UpdateCarTireTrailsEii
 * Vehicle::UpdateCarTireTrails(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54098
 * Address: 0x003487d1  Size: 0x12c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54098
 * Status: analysis listing
 */

003487d0 <_ZN7Vehicle19UpdateCarTireTrailsEii>:
  3487d0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3487d2:	465f      	mov	r7, fp
  3487d4:	4656      	mov	r6, sl
  3487d6:	464d      	mov	r5, r9
  3487d8:	4644      	mov	r4, r8
  3487da:	b4f0      	push	{r4, r5, r6, r7}
  3487dc:	1c17      	adds	r7, r2, #0
  3487de:	6802      	ldr	r2, [r0, #0]
  3487e0:	239c      	movs	r3, #156
  3487e2:	005b      	lsls	r3, r3, #1
  3487e4:	b08b      	sub	sp, #44
  3487e6:	58d3      	ldr	r3, [r2, r3]
  3487e8:	1c04      	adds	r4, r0, #0
  3487ea:	4798      	blx	r3
  3487ec:	2800      	cmp	r0, #0
  3487ee:	d06f      	beq.n	3488d0 <_ZN7Vehicle19UpdateCarTireTrailsEii+0x100>
  3487f0:	2384      	movs	r3, #132
  3487f2:	58e3      	ldr	r3, [r4, r3]
  3487f4:	2b00      	cmp	r3, #0
  3487f6:	dd6b      	ble.n	3488d0 <_ZN7Vehicle19UpdateCarTireTrailsEii+0x100>
  3487f8:	2099      	movs	r0, #153
  3487fa:	063f      	lsls	r7, r7, #24
  3487fc:	0e3f      	lsrs	r7, r7, #24
  3487fe:	2500      	movs	r5, #0
  348800:	0080      	lsls	r0, r0, #2
  348802:	2100      	movs	r1, #0
  348804:	aa07      	add	r2, sp, #28
  348806:	9703      	str	r7, [sp, #12]
  348808:	2688      	movs	r6, #136
  34880a:	9000      	str	r0, [sp, #0]
  34880c:	468a      	mov	sl, r1
  34880e:	4691      	mov	r9, r2
  348810:	1c2f      	adds	r7, r5, #0
  348812:	e00d      	b.n	348830 <_ZN7Vehicle19UpdateCarTireTrailsEii+0x60>
  348814:	23c0      	movs	r3, #192
  348816:	005b      	lsls	r3, r3, #1
  348818:	58e3      	ldr	r3, [r4, r3]
  34881a:	079a      	lsls	r2, r3, #30
  34881c:	d502      	bpl.n	348824 <_ZN7Vehicle19UpdateCarTireTrailsEii+0x54>
  34881e:	6e63      	ldr	r3, [r4, #100]
  348820:	2b01      	cmp	r3, #1
  348822:	d013      	beq.n	34884c <_ZN7Vehicle19UpdateCarTireTrailsEii+0x7c>
  348824:	2384      	movs	r3, #132
  348826:	58e3      	ldr	r3, [r4, r3]
  348828:	3701      	adds	r7, #1
  34882a:	3548      	adds	r5, #72
  34882c:	42bb      	cmp	r3, r7
  34882e:	dd4f      	ble.n	3488d0 <_ZN7Vehicle19UpdateCarTireTrailsEii+0x100>
  348830:	59a3      	ldr	r3, [r4, r6]
  348832:	2034      	movs	r0, #52
  348834:	195b      	adds	r3, r3, r5
  348836:	4698      	mov	r8, r3
  348838:	5c1b      	ldrb	r3, [r3, r0]
  34883a:	2b00      	cmp	r3, #0
  34883c:	d0f2      	beq.n	348824 <_ZN7Vehicle19UpdateCarTireTrailsEii+0x54>
  34883e:	9900      	ldr	r1, [sp, #0]
  348840:	5860      	ldr	r0, [r4, r1]
  348842:	2100      	movs	r1, #0
  348844:	f735 eff8 	blx	27e838 <_stack+0x1fe838>
  348848:	2800      	cmp	r0, #0
  34884a:	d0e3      	beq.n	348814 <_ZN7Vehicle19UpdateCarTireTrailsEii+0x44>
  34884c:	4640      	mov	r0, r8
  34884e:	6c43      	ldr	r3, [r0, #68]
  348850:	2b00      	cmp	r3, #0
  348852:	d044      	beq.n	3488de <_ZN7Vehicle19UpdateCarTireTrailsEii+0x10e>
  348854:	464a      	mov	r2, r9
  348856:	4653      	mov	r3, sl
  348858:	6053      	str	r3, [r2, #4]
  34885a:	6013      	str	r3, [r2, #0]
  34885c:	23fe      	movs	r3, #254
  34885e:	059b      	lsls	r3, r3, #22
  348860:	6093      	str	r3, [r2, #8]
  348862:	59a3      	ldr	r3, [r4, r6]
  348864:	210c      	movs	r1, #12
  348866:	4668      	mov	r0, sp
  348868:	195b      	adds	r3, r3, r5
  34886a:	6c5b      	ldr	r3, [r3, #68]
  34886c:	5c08      	ldrb	r0, [r1, r0]
  34886e:	2243      	movs	r2, #67
  348870:	2142      	movs	r1, #66
  348872:	5498      	strb	r0, [r3, r2]
  348874:	2200      	movs	r2, #0
  348876:	545a      	strb	r2, [r3, r1]
  348878:	2141      	movs	r1, #65
  34887a:	545a      	strb	r2, [r3, r1]
  34887c:	2140      	movs	r1, #64
  34887e:	545a      	strb	r2, [r3, r1]
  348880:	59a3      	ldr	r3, [r4, r6]
  348882:	4651      	mov	r1, sl
  348884:	3701      	adds	r7, #1
  348886:	195b      	adds	r3, r3, r5
  348888:	6918      	ldr	r0, [r3, #16]
  34888a:	4698      	mov	r8, r3
  34888c:	f736 eba6 	blx	27efdc <_stack+0x1fefdc>
  348890:	4641      	mov	r1, r8
  348892:	9001      	str	r0, [sp, #4]
  348894:	6948      	ldr	r0, [r1, #20]
  348896:	4918      	ldr	r1, [pc, #96]	(3488f8 <_ZN7Vehicle19UpdateCarTireTrailsEii+0x128>)
  348898:	f736 eba0 	blx	27efdc <_stack+0x1fefdc>
  34889c:	4643      	mov	r3, r8
  34889e:	9002      	str	r0, [sp, #8]
  3488a0:	68d8      	ldr	r0, [r3, #12]
  3488a2:	aa04      	add	r2, sp, #16
  3488a4:	4651      	mov	r1, sl
  3488a6:	4693      	mov	fp, r2
  3488a8:	f736 eb98 	blx	27efdc <_stack+0x1fefdc>
  3488ac:	9901      	ldr	r1, [sp, #4]
  3488ae:	9a02      	ldr	r2, [sp, #8]
  3488b0:	9004      	str	r0, [sp, #16]
  3488b2:	4658      	mov	r0, fp
  3488b4:	6041      	str	r1, [r0, #4]
  3488b6:	6082      	str	r2, [r0, #8]
  3488b8:	4643      	mov	r3, r8
  3488ba:	6c58      	ldr	r0, [r3, #68]
  3488bc:	4659      	mov	r1, fp
  3488be:	2300      	movs	r3, #0
  3488c0:	464a      	mov	r2, r9
  3488c2:	f799 fd47 	bl	2e2354 <_ZN5Trail6UpdateERN6glitch4core8vector3dIfEES4_b>
  3488c6:	2384      	movs	r3, #132
  3488c8:	58e3      	ldr	r3, [r4, r3]
  3488ca:	3548      	adds	r5, #72
  3488cc:	42bb      	cmp	r3, r7
  3488ce:	dcaf      	bgt.n	348830 <_ZN7Vehicle19UpdateCarTireTrailsEii+0x60>
  3488d0:	b00b      	add	sp, #44
  3488d2:	bc3c      	pop	{r2, r3, r4, r5}
  3488d4:	4690      	mov	r8, r2
  3488d6:	4699      	mov	r9, r3
  3488d8:	46a2      	mov	sl, r4
  3488da:	46ab      	mov	fp, r5
  3488dc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3488de:	f745 ffad 	bl	28e83c <_ZN9GS3DStuff11GetTrailMgrEv>
  3488e2:	f79a f8ef 	bl	2e2ac4 <_ZN8TrailMgr10AllocTrailEv>
  3488e6:	4641      	mov	r1, r8
  3488e8:	6448      	str	r0, [r1, #68]
  3488ea:	59a3      	ldr	r3, [r4, r6]
  3488ec:	195b      	adds	r3, r3, r5
  3488ee:	6c5b      	ldr	r3, [r3, #68]
  3488f0:	2b00      	cmp	r3, #0
  3488f2:	d1af      	bne.n	348854 <_ZN7Vehicle19UpdateCarTireTrailsEii+0x84>
  3488f4:	e796      	b.n	348824 <_ZN7Vehicle19UpdateCarTireTrailsEii+0x54>
  3488f6:	46c0      	nop			(mov r8, r8)
  3488f8:	40400000 	.word	0x40400000
