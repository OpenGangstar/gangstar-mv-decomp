/* _Z12get_fontfilePKcbbPci
 * get_fontfile(char const*, bool, bool, char*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57416
 * Address: 0x003579d9  Size: 0x170
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:get_fontfile
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57416
 * Status: analysis listing
 */

003579d8 <_Z12get_fontfilePKcbbPci>:
  3579d8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3579da:	4657      	mov	r7, sl
  3579dc:	4646      	mov	r6, r8
  3579de:	b4c0      	push	{r6, r7}
  3579e0:	4c4f      	ldr	r4, [pc, #316]	(357b20 <_Z12get_fontfilePKcbbPci+0x148>)
  3579e2:	4f50      	ldr	r7, [pc, #320]	(357b24 <_Z12get_fontfilePKcbbPci+0x14c>)
  3579e4:	4698      	mov	r8, r3
  3579e6:	447c      	add	r4, pc
  3579e8:	59e3      	ldr	r3, [r4, r7]
  3579ea:	b0c3      	sub	sp, #268
  3579ec:	1c06      	adds	r6, r0, #0
  3579ee:	681b      	ldr	r3, [r3, #0]
  3579f0:	ad01      	add	r5, sp, #4
  3579f2:	1c31      	adds	r1, r6, #0
  3579f4:	1c28      	adds	r0, r5, #0
  3579f6:	9341      	str	r3, [sp, #260]
  3579f8:	f727 e802 	blx	27ea00 <_stack+0x1fea00>
  3579fc:	4b4a      	ldr	r3, [pc, #296]	(357b28 <_Z12get_fontfilePKcbbPci+0x150>)
  3579fe:	58e3      	ldr	r3, [r4, r3]
  357a00:	6818      	ldr	r0, [r3, #0]
  357a02:	6803      	ldr	r3, [r0, #0]
  357a04:	68db      	ldr	r3, [r3, #12]
  357a06:	4798      	blx	r3
  357a08:	4682      	mov	sl, r0
  357a0a:	1c28      	adds	r0, r5, #0
  357a0c:	f7fd f890 	bl	354b30 <_Z10StrToLowerPc>
  357a10:	4946      	ldr	r1, [pc, #280]	(357b2c <_Z12get_fontfilePKcbbPci+0x154>)
  357a12:	1c03      	adds	r3, r0, #0
  357a14:	4652      	mov	r2, sl
  357a16:	1861      	adds	r1, r4, r1
  357a18:	4640      	mov	r0, r8
  357a1a:	f727 ea62 	blx	27eee0 <_stack+0x1feee0>
  357a1e:	f7fe fa5d 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  357a22:	f7fc ffa5 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  357a26:	f058 ffc7 	bl	3b09b8 <_ZNK8RenderFX7GetRootEv>
  357a2a:	4941      	ldr	r1, [pc, #260]	(357b30 <_Z12get_fontfilePKcbbPci+0x158>)
  357a2c:	1c05      	adds	r5, r0, #0
  357a2e:	1c30      	adds	r0, r6, #0
  357a30:	1861      	adds	r1, r4, r1
  357a32:	f726 ef14 	blx	27e85c <_stack+0x1fe85c>
  357a36:	2800      	cmp	r0, #0
  357a38:	d12a      	bne.n	357a90 <_Z12get_fontfilePKcbbPci+0xb8>
  357a3a:	2d00      	cmp	r5, #0
  357a3c:	d00d      	beq.n	357a5a <_Z12get_fontfilePKcbbPci+0x82>
  357a3e:	23cc      	movs	r3, #204
  357a40:	58eb      	ldr	r3, [r5, r3]
  357a42:	2b00      	cmp	r3, #0
  357a44:	d004      	beq.n	357a50 <_Z12get_fontfilePKcbbPci+0x78>
  357a46:	22c8      	movs	r2, #200
  357a48:	58a8      	ldr	r0, [r5, r2]
  357a4a:	7902      	ldrb	r2, [r0, #4]
  357a4c:	2a00      	cmp	r2, #0
  357a4e:	d056      	beq.n	357afe <_Z12get_fontfilePKcbbPci+0x126>
  357a50:	22ac      	movs	r2, #172
  357a52:	589b      	ldr	r3, [r3, r2]
  357a54:	2200      	movs	r2, #0
  357a56:	68db      	ldr	r3, [r3, #12]
  357a58:	721a      	strb	r2, [r3, #8]
  357a5a:	4d36      	ldr	r5, [pc, #216]	(357b34 <_Z12get_fontfilePKcbbPci+0x15c>)
  357a5c:	4e36      	ldr	r6, [pc, #216]	(357b38 <_Z12get_fontfilePKcbbPci+0x160>)
  357a5e:	1965      	adds	r5, r4, r5
  357a60:	19a6      	adds	r6, r4, r6
  357a62:	1c28      	adds	r0, r5, #0
  357a64:	1c31      	adds	r1, r6, #0
  357a66:	f726 efba 	blx	27e9dc <_stack+0x1fe9dc>
  357a6a:	2800      	cmp	r0, #0
  357a6c:	d108      	bne.n	357a80 <_Z12get_fontfilePKcbbPci+0xa8>
  357a6e:	4d33      	ldr	r5, [pc, #204]	(357b3c <_Z12get_fontfilePKcbbPci+0x164>)
  357a70:	1c31      	adds	r1, r6, #0
  357a72:	1965      	adds	r5, r4, r5
  357a74:	1c28      	adds	r0, r5, #0
  357a76:	f726 efb2 	blx	27e9dc <_stack+0x1fe9dc>
  357a7a:	2300      	movs	r3, #0
  357a7c:	2800      	cmp	r0, #0
  357a7e:	d025      	beq.n	357acc <_Z12get_fontfilePKcbbPci+0xf4>
  357a80:	f727 ea58 	blx	27ef34 <_stack+0x1fef34>
  357a84:	4640      	mov	r0, r8
  357a86:	1c29      	adds	r1, r5, #0
  357a88:	f726 efba 	blx	27ea00 <_stack+0x1fea00>
  357a8c:	2301      	movs	r3, #1
  357a8e:	e01d      	b.n	357acc <_Z12get_fontfilePKcbbPci+0xf4>
  357a90:	2d00      	cmp	r5, #0
  357a92:	d00d      	beq.n	357ab0 <_Z12get_fontfilePKcbbPci+0xd8>
  357a94:	23cc      	movs	r3, #204
  357a96:	58eb      	ldr	r3, [r5, r3]
  357a98:	2b00      	cmp	r3, #0
  357a9a:	d004      	beq.n	357aa6 <_Z12get_fontfilePKcbbPci+0xce>
  357a9c:	22c8      	movs	r2, #200
  357a9e:	58a8      	ldr	r0, [r5, r2]
  357aa0:	7902      	ldrb	r2, [r0, #4]
  357aa2:	2a00      	cmp	r2, #0
  357aa4:	d01d      	beq.n	357ae2 <_Z12get_fontfilePKcbbPci+0x10a>
  357aa6:	22ac      	movs	r2, #172
  357aa8:	589b      	ldr	r3, [r3, r2]
  357aaa:	2201      	movs	r2, #1
  357aac:	68db      	ldr	r3, [r3, #12]
  357aae:	721a      	strb	r2, [r3, #8]
  357ab0:	f72a fcaa 	bl	282408 <_ZN11Application11GetInstanceEv>
  357ab4:	4b22      	ldr	r3, [pc, #136]	(357b40 <_Z12get_fontfilePKcbbPci+0x168>)
  357ab6:	58c0      	ldr	r0, [r0, r3]
  357ab8:	f00e f98c 	bl	365dd4 <_ZNK13StringManager11getFontNameEv>
  357abc:	4921      	ldr	r1, [pc, #132]	(357b44 <_Z12get_fontfilePKcbbPci+0x16c>)
  357abe:	1c03      	adds	r3, r0, #0
  357ac0:	4652      	mov	r2, sl
  357ac2:	1861      	adds	r1, r4, r1
  357ac4:	4640      	mov	r0, r8
  357ac6:	f727 ea0c 	blx	27eee0 <_stack+0x1feee0>
  357aca:	2301      	movs	r3, #1
  357acc:	1c18      	adds	r0, r3, #0
  357ace:	59e3      	ldr	r3, [r4, r7]
  357ad0:	9a41      	ldr	r2, [sp, #260]
  357ad2:	681b      	ldr	r3, [r3, #0]
  357ad4:	429a      	cmp	r2, r3
  357ad6:	d120      	bne.n	357b1a <_Z12get_fontfilePKcbbPci+0x142>
  357ad8:	b043      	add	sp, #268
  357ada:	bc0c      	pop	{r2, r3}
  357adc:	4690      	mov	r8, r2
  357ade:	469a      	mov	sl, r3
  357ae0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  357ae2:	6803      	ldr	r3, [r0, #0]
  357ae4:	3b01      	subs	r3, #1
  357ae6:	6003      	str	r3, [r0, #0]
  357ae8:	2b00      	cmp	r3, #0
  357aea:	d102      	bne.n	357af2 <_Z12get_fontfilePKcbbPci+0x11a>
  357aec:	2100      	movs	r1, #0
  357aee:	f01f feb9 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  357af2:	2300      	movs	r3, #0
  357af4:	22c8      	movs	r2, #200
  357af6:	50ab      	str	r3, [r5, r2]
  357af8:	22cc      	movs	r2, #204
  357afa:	50ab      	str	r3, [r5, r2]
  357afc:	e7d3      	b.n	357aa6 <_Z12get_fontfilePKcbbPci+0xce>
  357afe:	6803      	ldr	r3, [r0, #0]
  357b00:	3b01      	subs	r3, #1
  357b02:	6003      	str	r3, [r0, #0]
  357b04:	2b00      	cmp	r3, #0
  357b06:	d102      	bne.n	357b0e <_Z12get_fontfilePKcbbPci+0x136>
  357b08:	2100      	movs	r1, #0
  357b0a:	f01f feab 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  357b0e:	2300      	movs	r3, #0
  357b10:	22c8      	movs	r2, #200
  357b12:	50ab      	str	r3, [r5, r2]
  357b14:	22cc      	movs	r2, #204
  357b16:	50ab      	str	r3, [r5, r2]
  357b18:	e79a      	b.n	357a50 <_Z12get_fontfilePKcbbPci+0x78>
  357b1a:	f726 ee9a 	blx	27e850 <_stack+0x1fe850>
  357b1e:	46c0      	nop			(mov r8, r8)
  357b20:	0031c19e 	.word	0x0031c19e
  357b24:	00002ec8 	.word	0x00002ec8
  357b28:	00000aac 	.word	0x00000aac
  357b2c:	fff4f8d8 	.word	0xfff4f8d8
  357b30:	fff4f8e4 	.word	0xfff4f8e4
  357b34:	fff4f8ec 	.word	0xfff4f8ec
  357b38:	fff43cdc 	.word	0xfff43cdc
  357b3c:	fff4f8fc 	.word	0xfff4f8fc
  357b40:	000179e0 	.word	0x000179e0
  357b44:	fff4f930 	.word	0xfff4f930
