/* _ZN6Player15restorePositionEv
 * Player::restorePosition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56361
 * Address: 0x00327815  Size: 0x154
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56361
 * Status: analysis listing
 */

00327814 <_ZN6Player15restorePositionEv>:
  327814:	b5f0      	push	{r4, r5, r6, r7, lr}
  327816:	465f      	mov	r7, fp
  327818:	4656      	mov	r6, sl
  32781a:	464d      	mov	r5, r9
  32781c:	4644      	mov	r4, r8
  32781e:	b4f0      	push	{r4, r5, r6, r7}
  327820:	22f9      	movs	r2, #249
  327822:	00d2      	lsls	r2, r2, #3
  327824:	4b4a      	ldr	r3, [pc, #296]	(327950 <_ZN6Player15restorePositionEv+0x13c>)
  327826:	5c82      	ldrb	r2, [r0, r2]
  327828:	b08f      	sub	sp, #60
  32782a:	447b      	add	r3, pc
  32782c:	1c04      	adds	r4, r0, #0
  32782e:	2a00      	cmp	r2, #0
  327830:	d106      	bne.n	327840 <_ZN6Player15restorePositionEv+0x2c>
  327832:	b00f      	add	sp, #60
  327834:	bc3c      	pop	{r2, r3, r4, r5}
  327836:	4690      	mov	r8, r2
  327838:	4699      	mov	r9, r3
  32783a:	46a2      	mov	sl, r4
  32783c:	46ab      	mov	fp, r5
  32783e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  327840:	4a44      	ldr	r2, [pc, #272]	(327954 <_ZN6Player15restorePositionEv+0x140>)
  327842:	25fa      	movs	r5, #250
  327844:	00ed      	lsls	r5, r5, #3
  327846:	189b      	adds	r3, r3, r2
  327848:	4a43      	ldr	r2, [pc, #268]	(327958 <_ZN6Player15restorePositionEv+0x144>)
  32784a:	4699      	mov	r9, r3
  32784c:	5880      	ldr	r0, [r0, r2]
  32784e:	4692      	mov	sl, r2
  327850:	f757 ea44 	blx	27ecdc <_stack+0x1fecdc>
  327854:	1c06      	adds	r6, r0, #0
  327856:	5960      	ldr	r0, [r4, r5]
  327858:	1c0f      	adds	r7, r1, #0
  32785a:	f757 ea40 	blx	27ecdc <_stack+0x1fecdc>
  32785e:	4b3f      	ldr	r3, [pc, #252]	(32795c <_ZN6Player15restorePositionEv+0x148>)
  327860:	9000      	str	r0, [sp, #0]
  327862:	9101      	str	r1, [sp, #4]
  327864:	58e0      	ldr	r0, [r4, r3]
  327866:	4698      	mov	r8, r3
  327868:	f757 ea38 	blx	27ecdc <_stack+0x1fecdc>
  32786c:	1c32      	adds	r2, r6, #0
  32786e:	9002      	str	r0, [sp, #8]
  327870:	9103      	str	r1, [sp, #12]
  327872:	1c3b      	adds	r3, r7, #0
  327874:	4648      	mov	r0, r9
  327876:	1d26      	adds	r6, r4, #4
  327878:	f756 ee22 	blx	27e4c0 <_stack+0x1fe4c0>
  32787c:	1c30      	adds	r0, r6, #0
  32787e:	f766 ff67 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  327882:	2800      	cmp	r0, #0
  327884:	d121      	bne.n	3278ca <_ZN6Player15restorePositionEv+0xb6>
  327886:	4a34      	ldr	r2, [pc, #208]	(327958 <_ZN6Player15restorePositionEv+0x144>)
  327888:	6863      	ldr	r3, [r4, #4]
  32788a:	1c30      	adds	r0, r6, #0
  32788c:	18a1      	adds	r1, r4, r2
  32788e:	6edb      	ldr	r3, [r3, #108]
  327890:	4798      	blx	r3
  327892:	23fb      	movs	r3, #251
  327894:	00db      	lsls	r3, r3, #3
  327896:	5ae3      	ldrh	r3, [r4, r3]
  327898:	69e7      	ldr	r7, [r4, #28]
  32789a:	ad05      	add	r5, sp, #20
  32789c:	4698      	mov	r8, r3
  32789e:	4b30      	ldr	r3, [pc, #192]	(327960 <_ZN6Player15restorePositionEv+0x14c>)
  3278a0:	1c28      	adds	r0, r5, #0
  3278a2:	1c31      	adds	r1, r6, #0
  3278a4:	5ae3      	ldrh	r3, [r4, r3]
  3278a6:	469a      	mov	sl, r3
  3278a8:	6863      	ldr	r3, [r4, #4]
  3278aa:	6ddb      	ldr	r3, [r3, #92]
  3278ac:	4798      	blx	r3
  3278ae:	1c38      	adds	r0, r7, #0
  3278b0:	4641      	mov	r1, r8
  3278b2:	4652      	mov	r2, sl
  3278b4:	1c2b      	adds	r3, r5, #0
  3278b6:	f788 f935 	bl	2afb24 <_ZN16PhysicAttributes4InitEttRKN6glitch4core8vector3dIfEE>
  3278ba:	69e0      	ldr	r0, [r4, #28]
  3278bc:	f77b fe8a 	bl	2a35d4 <_ZN16PhysicAttributes17ResetPlaneGroundsEv>
  3278c0:	23f9      	movs	r3, #249
  3278c2:	00db      	lsls	r3, r3, #3
  3278c4:	2200      	movs	r2, #0
  3278c6:	54e2      	strb	r2, [r4, r3]
  3278c8:	e7b3      	b.n	327832 <_ZN6Player15restorePositionEv+0x1e>
  3278ca:	6823      	ldr	r3, [r4, #0]
  3278cc:	1c20      	adds	r0, r4, #0
  3278ce:	6c5b      	ldr	r3, [r3, #68]
  3278d0:	4798      	blx	r3
  3278d2:	6803      	ldr	r3, [r0, #0]
  3278d4:	1c06      	adds	r6, r0, #0
  3278d6:	2100      	movs	r1, #0
  3278d8:	6edb      	ldr	r3, [r3, #108]
  3278da:	5960      	ldr	r0, [r4, r5]
  3278dc:	ad0b      	add	r5, sp, #44
  3278de:	469b      	mov	fp, r3
  3278e0:	f757 eb7c 	blx	27efdc <_stack+0x1fefdc>
  3278e4:	4642      	mov	r2, r8
  3278e6:	4681      	mov	r9, r0
  3278e8:	491e      	ldr	r1, [pc, #120]	(327964 <_ZN6Player15restorePositionEv+0x150>)
  3278ea:	58a0      	ldr	r0, [r4, r2]
  3278ec:	f757 eb76 	blx	27efdc <_stack+0x1fefdc>
  3278f0:	4653      	mov	r3, sl
  3278f2:	1c07      	adds	r7, r0, #0
  3278f4:	2100      	movs	r1, #0
  3278f6:	58e0      	ldr	r0, [r4, r3]
  3278f8:	f757 eb70 	blx	27efdc <_stack+0x1fefdc>
  3278fc:	464a      	mov	r2, r9
  3278fe:	606a      	str	r2, [r5, #4]
  327900:	1c29      	adds	r1, r5, #0
  327902:	900b      	str	r0, [sp, #44]
  327904:	60af      	str	r7, [r5, #8]
  327906:	1c30      	adds	r0, r6, #0
  327908:	47d8      	blx	fp
  32790a:	6823      	ldr	r3, [r4, #0]
  32790c:	1c20      	adds	r0, r4, #0
  32790e:	ad08      	add	r5, sp, #32
  327910:	6c5b      	ldr	r3, [r3, #68]
  327912:	4798      	blx	r3
  327914:	23fb      	movs	r3, #251
  327916:	00db      	lsls	r3, r3, #3
  327918:	5ae7      	ldrh	r7, [r4, r3]
  32791a:	4b11      	ldr	r3, [pc, #68]	(327960 <_ZN6Player15restorePositionEv+0x14c>)
  32791c:	6986      	ldr	r6, [r0, #24]
  32791e:	1c20      	adds	r0, r4, #0
  327920:	5ae3      	ldrh	r3, [r4, r3]
  327922:	4698      	mov	r8, r3
  327924:	6823      	ldr	r3, [r4, #0]
  327926:	6c5b      	ldr	r3, [r3, #68]
  327928:	4798      	blx	r3
  32792a:	6803      	ldr	r3, [r0, #0]
  32792c:	1c01      	adds	r1, r0, #0
  32792e:	1c28      	adds	r0, r5, #0
  327930:	6ddb      	ldr	r3, [r3, #92]
  327932:	4798      	blx	r3
  327934:	1c30      	adds	r0, r6, #0
  327936:	1c39      	adds	r1, r7, #0
  327938:	4642      	mov	r2, r8
  32793a:	1c2b      	adds	r3, r5, #0
  32793c:	f788 f8f2 	bl	2afb24 <_ZN16PhysicAttributes4InitEttRKN6glitch4core8vector3dIfEE>
  327940:	6823      	ldr	r3, [r4, #0]
  327942:	1c20      	adds	r0, r4, #0
  327944:	6c5b      	ldr	r3, [r3, #68]
  327946:	4798      	blx	r3
  327948:	6980      	ldr	r0, [r0, #24]
  32794a:	f77b fe43 	bl	2a35d4 <_ZN16PhysicAttributes17ResetPlaneGroundsEv>
  32794e:	e7b7      	b.n	3278c0 <_ZN6Player15restorePositionEv+0xac>
  327950:	0034c35a 	.word	0x0034c35a
  327954:	fff4a3d0 	.word	0xfff4a3d0
  327958:	000007cc 	.word	0x000007cc
  32795c:	000007d4 	.word	0x000007d4
  327960:	000007da 	.word	0x000007da
  327964:	43fa0000 	.word	0x43fa0000
