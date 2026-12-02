/* _ZN9FPSCamera6updateEf
 * FPSCamera::update(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48379
 * Address: 0x003538b9  Size: 0x13c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: FPSCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48379
 * Status: analysis listing
 */

003538b8 <_ZN9FPSCamera6updateEf>:
  3538b8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3538ba:	4647      	mov	r7, r8
  3538bc:	b480      	push	{r7}
  3538be:	2320      	movs	r3, #32
  3538c0:	5cc3      	ldrb	r3, [r0, r3]
  3538c2:	b096      	sub	sp, #88
  3538c4:	1c04      	adds	r4, r0, #0
  3538c6:	2b00      	cmp	r3, #0
  3538c8:	d100      	bne.n	3538cc <_ZN9FPSCamera6updateEf+0x14>
  3538ca:	e079      	b.n	3539c0 <_ZN9FPSCamera6updateEf+0x108>
  3538cc:	f7ff ff38 	bl	353740 <_ZN9FPSCamera17updateTouchInputsEv>
  3538d0:	6860      	ldr	r0, [r4, #4]
  3538d2:	2800      	cmp	r0, #0
  3538d4:	d070      	beq.n	3539b8 <_ZN9FPSCamera6updateEf+0x100>
  3538d6:	6803      	ldr	r3, [r0, #0]
  3538d8:	259e      	movs	r5, #158
  3538da:	006d      	lsls	r5, r5, #1
  3538dc:	595b      	ldr	r3, [r3, r5]
  3538de:	4798      	blx	r3
  3538e0:	f771 fe20 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  3538e4:	280e      	cmp	r0, #14
  3538e6:	d007      	beq.n	3538f8 <_ZN9FPSCamera6updateEf+0x40>
  3538e8:	6860      	ldr	r0, [r4, #4]
  3538ea:	6803      	ldr	r3, [r0, #0]
  3538ec:	595b      	ldr	r3, [r3, r5]
  3538ee:	4798      	blx	r3
  3538f0:	f771 fe18 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  3538f4:	280f      	cmp	r0, #15
  3538f6:	d15f      	bne.n	3539b8 <_ZN9FPSCamera6updateEf+0x100>
  3538f8:	6861      	ldr	r1, [r4, #4]
  3538fa:	ae13      	add	r6, sp, #76
  3538fc:	1c30      	adds	r0, r6, #0
  3538fe:	680b      	ldr	r3, [r1, #0]
  353900:	ad10      	add	r5, sp, #64
  353902:	af0d      	add	r7, sp, #52
  353904:	6ddb      	ldr	r3, [r3, #92]
  353906:	4798      	blx	r3
  353908:	6860      	ldr	r0, [r4, #4]
  35390a:	239e      	movs	r3, #158
  35390c:	005b      	lsls	r3, r3, #1
  35390e:	6802      	ldr	r2, [r0, #0]
  353910:	58d3      	ldr	r3, [r2, r3]
  353912:	4798      	blx	r3
  353914:	6803      	ldr	r3, [r0, #0]
  353916:	1c01      	adds	r1, r0, #0
  353918:	1c28      	adds	r0, r5, #0
  35391a:	6ddb      	ldr	r3, [r3, #92]
  35391c:	4798      	blx	r3
  35391e:	68ab      	ldr	r3, [r5, #8]
  353920:	466d      	mov	r5, sp
  353922:	60b3      	str	r3, [r6, #8]
  353924:	6863      	ldr	r3, [r4, #4]
  353926:	6918      	ldr	r0, [r3, #16]
  353928:	6803      	ldr	r3, [r0, #0]
  35392a:	6b9b      	ldr	r3, [r3, #56]
  35392c:	4798      	blx	r3
  35392e:	6861      	ldr	r1, [r4, #4]
  353930:	1c38      	adds	r0, r7, #0
  353932:	680b      	ldr	r3, [r1, #0]
  353934:	6e5b      	ldr	r3, [r3, #100]
  353936:	4798      	blx	r3
  353938:	6861      	ldr	r1, [r4, #4]
  35393a:	ab0a      	add	r3, sp, #40
  35393c:	4698      	mov	r8, r3
  35393e:	680b      	ldr	r3, [r1, #0]
  353940:	4640      	mov	r0, r8
  353942:	6e9b      	ldr	r3, [r3, #104]
  353944:	4798      	blx	r3
  353946:	2300      	movs	r3, #0
  353948:	606b      	str	r3, [r5, #4]
  35394a:	60ab      	str	r3, [r5, #8]
  35394c:	9300      	str	r3, [sp, #0]
  35394e:	23fe      	movs	r3, #254
  353950:	059b      	lsls	r3, r3, #22
  353952:	60eb      	str	r3, [r5, #12]
  353954:	6ae0      	ldr	r0, [r4, #44]
  353956:	4925      	ldr	r1, [pc, #148]	(3539ec <_ZN9FPSCamera6updateEf+0x134>)
  353958:	f72b ec18 	blx	27f18c <_stack+0x1ff18c>
  35395c:	1c3a      	adds	r2, r7, #0
  35395e:	1c01      	adds	r1, r0, #0
  353960:	4668      	mov	r0, sp
  353962:	f751 fb8f 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  353966:	af07      	add	r7, sp, #28
  353968:	4668      	mov	r0, sp
  35396a:	f73c fa35 	bl	28fdd8 <_ZN6glitch4core10quaternion9normalizeEv>
  35396e:	4642      	mov	r2, r8
  353970:	1c38      	adds	r0, r7, #0
  353972:	4669      	mov	r1, sp
  353974:	f73a fde6 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  353978:	491d      	ldr	r1, [pc, #116]	(3539f0 <_ZN9FPSCamera6updateEf+0x138>)
  35397a:	6878      	ldr	r0, [r7, #4]
  35397c:	f72b ec06 	blx	27f18c <_stack+0x1ff18c>
  353980:	6871      	ldr	r1, [r6, #4]
  353982:	f72b eb2c 	blx	27efdc <_stack+0x1fefdc>
  353986:	491a      	ldr	r1, [pc, #104]	(3539f0 <_ZN9FPSCamera6updateEf+0x138>)
  353988:	4680      	mov	r8, r0
  35398a:	68b8      	ldr	r0, [r7, #8]
  35398c:	f72b ebfe 	blx	27f18c <_stack+0x1ff18c>
  353990:	68b1      	ldr	r1, [r6, #8]
  353992:	f72b eb24 	blx	27efdc <_stack+0x1fefdc>
  353996:	4916      	ldr	r1, [pc, #88]	(3539f0 <_ZN9FPSCamera6updateEf+0x138>)
  353998:	1c06      	adds	r6, r0, #0
  35399a:	9807      	ldr	r0, [sp, #28]
  35399c:	f72b ebf6 	blx	27f18c <_stack+0x1ff18c>
  3539a0:	9913      	ldr	r1, [sp, #76]
  3539a2:	f72b eb1c 	blx	27efdc <_stack+0x1fefdc>
  3539a6:	ad04      	add	r5, sp, #16
  3539a8:	4643      	mov	r3, r8
  3539aa:	9004      	str	r0, [sp, #16]
  3539ac:	606b      	str	r3, [r5, #4]
  3539ae:	60ae      	str	r6, [r5, #8]
  3539b0:	1c20      	adds	r0, r4, #0
  3539b2:	1c29      	adds	r1, r5, #0
  3539b4:	f7fc fae8 	bl	34ff88 <_ZN6Camera9setLookAtERKN6glitch4core8vector3dIfEE>
  3539b8:	b016      	add	sp, #88
  3539ba:	bc04      	pop	{r2}
  3539bc:	4690      	mov	r8, r2
  3539be:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3539c0:	f7fd fa54 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  3539c4:	21fd      	movs	r1, #253
  3539c6:	6cc0      	ldr	r0, [r0, #76]
  3539c8:	0589      	lsls	r1, r1, #22
  3539ca:	f72a efd8 	blx	27e97c <_stack+0x1fe97c>
  3539ce:	2800      	cmp	r0, #0
  3539d0:	d0f2      	beq.n	3539b8 <_ZN9FPSCamera6updateEf+0x100>
  3539d2:	6860      	ldr	r0, [r4, #4]
  3539d4:	2800      	cmp	r0, #0
  3539d6:	d004      	beq.n	3539e2 <_ZN9FPSCamera6updateEf+0x12a>
  3539d8:	3804      	subs	r0, #4
  3539da:	6803      	ldr	r3, [r0, #0]
  3539dc:	6b9b      	ldr	r3, [r3, #56]
  3539de:	4798      	blx	r3
  3539e0:	e7ea      	b.n	3539b8 <_ZN9FPSCamera6updateEf+0x100>
  3539e2:	6803      	ldr	r3, [r0, #0]
  3539e4:	2000      	movs	r0, #0
  3539e6:	6b9b      	ldr	r3, [r3, #56]
  3539e8:	4798      	blx	r3
  3539ea:	e7e5      	b.n	3539b8 <_ZN9FPSCamera6updateEf+0x100>
  3539ec:	3c8efa35 	.word	0x3c8efa35
  3539f0:	43960000 	.word	0x43960000
