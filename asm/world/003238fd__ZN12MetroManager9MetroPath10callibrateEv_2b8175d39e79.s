/* _ZN12MetroManager9MetroPath10callibrateEv
 * MetroManager::MetroPath::callibrate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72178
 * Address: 0x003238fd  Size: 0x24c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:MetroManager
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72178
 * Status: analysis listing
 */

003238fc <_ZN12MetroManager9MetroPath10callibrateEv>:
  3238fc:	b5f0      	push	{r4, r5, r6, r7, lr}
  3238fe:	465f      	mov	r7, fp
  323900:	4656      	mov	r6, sl
  323902:	464d      	mov	r5, r9
  323904:	4644      	mov	r4, r8
  323906:	b4f0      	push	{r4, r5, r6, r7}
  323908:	b0a7      	sub	sp, #156
  32390a:	2300      	movs	r3, #0
  32390c:	aa1a      	add	r2, sp, #104
  32390e:	ae20      	add	r6, sp, #128
  323910:	ad1d      	add	r5, sp, #116
  323912:	6053      	str	r3, [r2, #4]
  323914:	6093      	str	r3, [r2, #8]
  323916:	4690      	mov	r8, r2
  323918:	aa17      	add	r2, sp, #92
  32391a:	1c04      	adds	r4, r0, #0
  32391c:	6053      	str	r3, [r2, #4]
  32391e:	6093      	str	r3, [r2, #8]
  323920:	9320      	str	r3, [sp, #128]
  323922:	6073      	str	r3, [r6, #4]
  323924:	60b3      	str	r3, [r6, #8]
  323926:	931d      	str	r3, [sp, #116]
  323928:	606b      	str	r3, [r5, #4]
  32392a:	60ab      	str	r3, [r5, #8]
  32392c:	931a      	str	r3, [sp, #104]
  32392e:	9317      	str	r3, [sp, #92]
  323930:	4692      	mov	sl, r2
  323932:	6be1      	ldr	r1, [r4, #60]
  323934:	1c32      	adds	r2, r6, #0
  323936:	6840      	ldr	r0, [r0, #4]
  323938:	f003 fa2e 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  32393c:	6be3      	ldr	r3, [r4, #60]
  32393e:	68a1      	ldr	r1, [r4, #8]
  323940:	1c2a      	adds	r2, r5, #0
  323942:	6860      	ldr	r0, [r4, #4]
  323944:	18c9      	adds	r1, r1, r3
  323946:	f003 fa27 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  32394a:	9b20      	ldr	r3, [sp, #128]
  32394c:	af05      	add	r7, sp, #20
  32394e:	9305      	str	r3, [sp, #20]
  323950:	6873      	ldr	r3, [r6, #4]
  323952:	607b      	str	r3, [r7, #4]
  323954:	68b3      	ldr	r3, [r6, #8]
  323956:	60bb      	str	r3, [r7, #8]
  323958:	9b1d      	ldr	r3, [sp, #116]
  32395a:	60fb      	str	r3, [r7, #12]
  32395c:	686b      	ldr	r3, [r5, #4]
  32395e:	613b      	str	r3, [r7, #16]
  323960:	68ab      	ldr	r3, [r5, #8]
  323962:	617b      	str	r3, [r7, #20]
  323964:	6821      	ldr	r1, [r4, #0]
  323966:	ab14      	add	r3, sp, #80
  323968:	469b      	mov	fp, r3
  32396a:	680b      	ldr	r3, [r1, #0]
  32396c:	4658      	mov	r0, fp
  32396e:	6ddb      	ldr	r3, [r3, #92]
  323970:	4798      	blx	r3
  323972:	aa11      	add	r2, sp, #68
  323974:	4691      	mov	r9, r2
  323976:	1c10      	adds	r0, r2, #0
  323978:	1c39      	adds	r1, r7, #0
  32397a:	465a      	mov	r2, fp
  32397c:	f778 fe5c 	bl	29c638 <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE>
  323980:	464a      	mov	r2, r9
  323982:	6892      	ldr	r2, [r2, #8]
  323984:	464b      	mov	r3, r9
  323986:	685b      	ldr	r3, [r3, #4]
  323988:	2100      	movs	r1, #0
  32398a:	9202      	str	r2, [sp, #8]
  32398c:	6860      	ldr	r0, [r4, #4]
  32398e:	4652      	mov	r2, sl
  323990:	9f11      	ldr	r7, [sp, #68]
  323992:	469b      	mov	fp, r3
  323994:	f003 fa00 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  323998:	6860      	ldr	r0, [r4, #4]
  32399a:	6e83      	ldr	r3, [r0, #104]
  32399c:	6ec1      	ldr	r1, [r0, #108]
  32399e:	1ac9      	subs	r1, r1, r3
  3239a0:	4b68      	ldr	r3, [pc, #416]	(323b44 <_ZN12MetroManager9MetroPath10callibrateEv+0x248>)
  3239a2:	1089      	asrs	r1, r1, #2
  3239a4:	1c0a      	adds	r2, r1, #0
  3239a6:	4699      	mov	r9, r3
  3239a8:	4649      	mov	r1, r9
  3239aa:	4351      	muls	r1, r2
  3239ac:	4642      	mov	r2, r8
  3239ae:	3901      	subs	r1, #1
  3239b0:	f003 f9f2 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  3239b4:	1c38      	adds	r0, r7, #0
  3239b6:	991d      	ldr	r1, [sp, #116]
  3239b8:	f75a ede2 	blx	27e580 <_stack+0x1fe580>
  3239bc:	2800      	cmp	r0, #0
  3239be:	d109      	bne.n	3239d4 <_ZN12MetroManager9MetroPath10callibrateEv+0xd8>
  3239c0:	2800      	cmp	r0, #0
  3239c2:	d000      	beq.n	3239c6 <_ZN12MetroManager9MetroPath10callibrateEv+0xca>
  3239c4:	e0b4      	b.n	323b30 <_ZN12MetroManager9MetroPath10callibrateEv+0x234>
  3239c6:	b027      	add	sp, #156
  3239c8:	bc3c      	pop	{r2, r3, r4, r5}
  3239ca:	4690      	mov	r8, r2
  3239cc:	4699      	mov	r9, r3
  3239ce:	46a2      	mov	sl, r4
  3239d0:	46ab      	mov	fp, r5
  3239d2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3239d4:	686b      	ldr	r3, [r5, #4]
  3239d6:	4658      	mov	r0, fp
  3239d8:	1c19      	adds	r1, r3, #0
  3239da:	9301      	str	r3, [sp, #4]
  3239dc:	f75a edd0 	blx	27e580 <_stack+0x1fe580>
  3239e0:	2800      	cmp	r0, #0
  3239e2:	d100      	bne.n	3239e6 <_ZN12MetroManager9MetroPath10callibrateEv+0xea>
  3239e4:	e0a6      	b.n	323b34 <_ZN12MetroManager9MetroPath10callibrateEv+0x238>
  3239e6:	9802      	ldr	r0, [sp, #8]
  3239e8:	68a9      	ldr	r1, [r5, #8]
  3239ea:	f75a edca 	blx	27e580 <_stack+0x1fe580>
  3239ee:	2800      	cmp	r0, #0
  3239f0:	d027      	beq.n	323a42 <_ZN12MetroManager9MetroPath10callibrateEv+0x146>
  3239f2:	68a2      	ldr	r2, [r4, #8]
  3239f4:	6be3      	ldr	r3, [r4, #60]
  3239f6:	9203      	str	r2, [sp, #12]
  3239f8:	18d3      	adds	r3, r2, r3
  3239fa:	9301      	str	r3, [sp, #4]
  3239fc:	6863      	ldr	r3, [r4, #4]
  3239fe:	6eda      	ldr	r2, [r3, #108]
  323a00:	6e9b      	ldr	r3, [r3, #104]
  323a02:	1ad3      	subs	r3, r2, r3
  323a04:	109b      	asrs	r3, r3, #2
  323a06:	1c1a      	adds	r2, r3, #0
  323a08:	464b      	mov	r3, r9
  323a0a:	4353      	muls	r3, r2
  323a0c:	9a01      	ldr	r2, [sp, #4]
  323a0e:	3b01      	subs	r3, #1
  323a10:	429a      	cmp	r2, r3
  323a12:	d049      	beq.n	323aa8 <_ZN12MetroManager9MetroPath10callibrateEv+0x1ac>
  323a14:	9a01      	ldr	r2, [sp, #4]
  323a16:	2a00      	cmp	r2, #0
  323a18:	d113      	bne.n	323a42 <_ZN12MetroManager9MetroPath10callibrateEv+0x146>
  323a1a:	1c38      	adds	r0, r7, #0
  323a1c:	9917      	ldr	r1, [sp, #92]
  323a1e:	f75a edb0 	blx	27e580 <_stack+0x1fe580>
  323a22:	2800      	cmp	r0, #0
  323a24:	d00d      	beq.n	323a42 <_ZN12MetroManager9MetroPath10callibrateEv+0x146>
  323a26:	4653      	mov	r3, sl
  323a28:	4658      	mov	r0, fp
  323a2a:	6859      	ldr	r1, [r3, #4]
  323a2c:	f75a eda8 	blx	27e580 <_stack+0x1fe580>
  323a30:	2800      	cmp	r0, #0
  323a32:	d006      	beq.n	323a42 <_ZN12MetroManager9MetroPath10callibrateEv+0x146>
  323a34:	4652      	mov	r2, sl
  323a36:	9802      	ldr	r0, [sp, #8]
  323a38:	6891      	ldr	r1, [r2, #8]
  323a3a:	f75a eda2 	blx	27e580 <_stack+0x1fe580>
  323a3e:	2800      	cmp	r0, #0
  323a40:	d147      	bne.n	323ad2 <_ZN12MetroManager9MetroPath10callibrateEv+0x1d6>
  323a42:	9802      	ldr	r0, [sp, #8]
  323a44:	68a9      	ldr	r1, [r5, #8]
  323a46:	f75a ed9c 	blx	27e580 <_stack+0x1fe580>
  323a4a:	2800      	cmp	r0, #0
  323a4c:	d0bb      	beq.n	3239c6 <_ZN12MetroManager9MetroPath10callibrateEv+0xca>
  323a4e:	68a3      	ldr	r3, [r4, #8]
  323a50:	6be1      	ldr	r1, [r4, #60]
  323a52:	1c32      	adds	r2, r6, #0
  323a54:	6860      	ldr	r0, [r4, #4]
  323a56:	1859      	adds	r1, r3, r1
  323a58:	185b      	adds	r3, r3, r1
  323a5a:	63e1      	str	r1, [r4, #60]
  323a5c:	9323      	str	r3, [sp, #140]
  323a5e:	9124      	str	r1, [sp, #144]
  323a60:	f003 f99a 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  323a64:	1c2a      	adds	r2, r5, #0
  323a66:	9923      	ldr	r1, [sp, #140]
  323a68:	6860      	ldr	r0, [r4, #4]
  323a6a:	f003 f995 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  323a6e:	6820      	ldr	r0, [r4, #0]
  323a70:	1c31      	adds	r1, r6, #0
  323a72:	6803      	ldr	r3, [r0, #0]
  323a74:	6edb      	ldr	r3, [r3, #108]
  323a76:	4798      	blx	r3
  323a78:	6820      	ldr	r0, [r4, #0]
  323a7a:	23d4      	movs	r3, #212
  323a7c:	a90b      	add	r1, sp, #44
  323a7e:	6802      	ldr	r2, [r0, #0]
  323a80:	58d3      	ldr	r3, [r2, r3]
  323a82:	9a1d      	ldr	r2, [sp, #116]
  323a84:	920b      	str	r2, [sp, #44]
  323a86:	686a      	ldr	r2, [r5, #4]
  323a88:	604a      	str	r2, [r1, #4]
  323a8a:	68aa      	ldr	r2, [r5, #8]
  323a8c:	608a      	str	r2, [r1, #8]
  323a8e:	4798      	blx	r3
  323a90:	6820      	ldr	r0, [r4, #0]
  323a92:	6803      	ldr	r3, [r0, #0]
  323a94:	6fdb      	ldr	r3, [r3, #124]
  323a96:	4798      	blx	r3
  323a98:	2800      	cmp	r0, #0
  323a9a:	d094      	beq.n	3239c6 <_ZN12MetroManager9MetroPath10callibrateEv+0xca>
  323a9c:	1c20      	adds	r0, r4, #0
  323a9e:	a924      	add	r1, sp, #144
  323aa0:	aa23      	add	r2, sp, #140
  323aa2:	f7ff fe57 	bl	323754 <_ZN12MetroManager9MetroPath14updateVelocityERKjS2_>
  323aa6:	e78e      	b.n	3239c6 <_ZN12MetroManager9MetroPath10callibrateEv+0xca>
  323aa8:	4643      	mov	r3, r8
  323aaa:	1c38      	adds	r0, r7, #0
  323aac:	6819      	ldr	r1, [r3, #0]
  323aae:	f75a ed68 	blx	27e580 <_stack+0x1fe580>
  323ab2:	2800      	cmp	r0, #0
  323ab4:	d0ae      	beq.n	323a14 <_ZN12MetroManager9MetroPath10callibrateEv+0x118>
  323ab6:	4642      	mov	r2, r8
  323ab8:	4658      	mov	r0, fp
  323aba:	6851      	ldr	r1, [r2, #4]
  323abc:	f75a ed60 	blx	27e580 <_stack+0x1fe580>
  323ac0:	2800      	cmp	r0, #0
  323ac2:	d0a7      	beq.n	323a14 <_ZN12MetroManager9MetroPath10callibrateEv+0x118>
  323ac4:	4643      	mov	r3, r8
  323ac6:	9802      	ldr	r0, [sp, #8]
  323ac8:	6899      	ldr	r1, [r3, #8]
  323aca:	f75a ed5a 	blx	27e580 <_stack+0x1fe580>
  323ace:	2800      	cmp	r0, #0
  323ad0:	d0a0      	beq.n	323a14 <_ZN12MetroManager9MetroPath10callibrateEv+0x118>
  323ad2:	9b01      	ldr	r3, [sp, #4]
  323ad4:	9a03      	ldr	r2, [sp, #12]
  323ad6:	6820      	ldr	r0, [r4, #0]
  323ad8:	63e3      	str	r3, [r4, #60]
  323ada:	4253      	negs	r3, r2
  323adc:	60a3      	str	r3, [r4, #8]
  323ade:	6803      	ldr	r3, [r0, #0]
  323ae0:	1c29      	adds	r1, r5, #0
  323ae2:	6edb      	ldr	r3, [r3, #108]
  323ae4:	4798      	blx	r3
  323ae6:	6be3      	ldr	r3, [r4, #60]
  323ae8:	68a1      	ldr	r1, [r4, #8]
  323aea:	1c2a      	adds	r2, r5, #0
  323aec:	6860      	ldr	r0, [r4, #4]
  323aee:	18c9      	adds	r1, r1, r3
  323af0:	f003 f952 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  323af4:	6820      	ldr	r0, [r4, #0]
  323af6:	23d4      	movs	r3, #212
  323af8:	a90e      	add	r1, sp, #56
  323afa:	6802      	ldr	r2, [r0, #0]
  323afc:	58d3      	ldr	r3, [r2, r3]
  323afe:	9a1d      	ldr	r2, [sp, #116]
  323b00:	920e      	str	r2, [sp, #56]
  323b02:	686a      	ldr	r2, [r5, #4]
  323b04:	604a      	str	r2, [r1, #4]
  323b06:	68aa      	ldr	r2, [r5, #8]
  323b08:	608a      	str	r2, [r1, #8]
  323b0a:	4798      	blx	r3
  323b0c:	6820      	ldr	r0, [r4, #0]
  323b0e:	6803      	ldr	r3, [r0, #0]
  323b10:	6fdb      	ldr	r3, [r3, #124]
  323b12:	4798      	blx	r3
  323b14:	2800      	cmp	r0, #0
  323b16:	d100      	bne.n	323b1a <_ZN12MetroManager9MetroPath10callibrateEv+0x21e>
  323b18:	e755      	b.n	3239c6 <_ZN12MetroManager9MetroPath10callibrateEv+0xca>
  323b1a:	68a2      	ldr	r2, [r4, #8]
  323b1c:	6be3      	ldr	r3, [r4, #60]
  323b1e:	1c21      	adds	r1, r4, #0
  323b20:	313c      	adds	r1, #60
  323b22:	18d3      	adds	r3, r2, r3
  323b24:	1c20      	adds	r0, r4, #0
  323b26:	aa25      	add	r2, sp, #148
  323b28:	9325      	str	r3, [sp, #148]
  323b2a:	f7ff fe13 	bl	323754 <_ZN12MetroManager9MetroPath14updateVelocityERKjS2_>
  323b2e:	e74a      	b.n	3239c6 <_ZN12MetroManager9MetroPath10callibrateEv+0xca>
  323b30:	686b      	ldr	r3, [r5, #4]
  323b32:	9301      	str	r3, [sp, #4]
  323b34:	9801      	ldr	r0, [sp, #4]
  323b36:	4659      	mov	r1, fp
  323b38:	f75a ed22 	blx	27e580 <_stack+0x1fe580>
  323b3c:	2800      	cmp	r0, #0
  323b3e:	d100      	bne.n	323b42 <_ZN12MetroManager9MetroPath10callibrateEv+0x246>
  323b40:	e741      	b.n	3239c6 <_ZN12MetroManager9MetroPath10callibrateEv+0xca>
  323b42:	e77e      	b.n	323a42 <_ZN12MetroManager9MetroPath10callibrateEv+0x146>
  323b44:	aaaaaaab 	.word	0xaaaaaaab
