/* _ZN9CarSounds17UpdateTurboSoundsEv
 * CarSounds::UpdateTurboSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71114
 * Address: 0x0036acc5  Size: 0x20c
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71114
 * Status: analysis listing
 */

0036acc4 <_ZN9CarSounds17UpdateTurboSoundsEv>:
  36acc4:	b5f0      	push	{r4, r5, r6, r7, lr}
  36acc6:	465f      	mov	r7, fp
  36acc8:	4656      	mov	r6, sl
  36acca:	464d      	mov	r5, r9
  36accc:	4644      	mov	r4, r8
  36acce:	b4f0      	push	{r4, r5, r6, r7}
  36acd0:	4a7d      	ldr	r2, [pc, #500]	(36aec8 <_ZN9CarSounds17UpdateTurboSoundsEv+0x204>)
  36acd2:	2382      	movs	r3, #130
  36acd4:	1c04      	adds	r4, r0, #0
  36acd6:	009b      	lsls	r3, r3, #2
  36acd8:	58e1      	ldr	r1, [r4, r3]
  36acda:	b085      	sub	sp, #20
  36acdc:	6940      	ldr	r0, [r0, #20]
  36acde:	4690      	mov	r8, r2
  36ace0:	f714 ea54 	blx	27f18c <_stack+0x1ff18c>
  36ace4:	25f6      	movs	r5, #246
  36ace6:	2283      	movs	r2, #131
  36ace8:	006d      	lsls	r5, r5, #1
  36acea:	0092      	lsls	r2, r2, #2
  36acec:	5963      	ldr	r3, [r4, r5]
  36acee:	58a2      	ldr	r2, [r4, r2]
  36acf0:	44f8      	add	r8, pc
  36acf2:	4681      	mov	r9, r0
  36acf4:	4293      	cmp	r3, r2
  36acf6:	dc07      	bgt.n	36ad08 <_ZN9CarSounds17UpdateTurboSoundsEv+0x44>
  36acf8:	2184      	movs	r1, #132
  36acfa:	0089      	lsls	r1, r1, #2
  36acfc:	5861      	ldr	r1, [r4, r1]
  36acfe:	428b      	cmp	r3, r1
  36ad00:	dd00      	ble.n	36ad04 <_ZN9CarSounds17UpdateTurboSoundsEv+0x40>
  36ad02:	e0d1      	b.n	36aea8 <_ZN9CarSounds17UpdateTurboSoundsEv+0x1e4>
  36ad04:	2200      	movs	r2, #0
  36ad06:	4691      	mov	r9, r2
  36ad08:	1c18      	adds	r0, r3, #0
  36ad0a:	f714 e842 	blx	27ed90 <_stack+0x1fed90>
  36ad0e:	2381      	movs	r3, #129
  36ad10:	009b      	lsls	r3, r3, #2
  36ad12:	1c05      	adds	r5, r0, #0
  36ad14:	58e0      	ldr	r0, [r4, r3]
  36ad16:	f714 e83c 	blx	27ed90 <_stack+0x1fed90>
  36ad1a:	1c01      	adds	r1, r0, #0
  36ad1c:	1c28      	adds	r0, r5, #0
  36ad1e:	f714 e9ca 	blx	27f0b4 <_stack+0x1ff0b4>
  36ad22:	1c05      	adds	r5, r0, #0
  36ad24:	20fe      	movs	r0, #254
  36ad26:	1c29      	adds	r1, r5, #0
  36ad28:	0580      	lsls	r0, r0, #22
  36ad2a:	f713 edbc 	blx	27e8a4 <_stack+0x1fe8a4>
  36ad2e:	2380      	movs	r3, #128
  36ad30:	009b      	lsls	r3, r3, #2
  36ad32:	58e1      	ldr	r1, [r4, r3]
  36ad34:	f714 ea2a 	blx	27f18c <_stack+0x1ff18c>
  36ad38:	1c01      	adds	r1, r0, #0
  36ad3a:	1c28      	adds	r0, r5, #0
  36ad3c:	f714 e94e 	blx	27efdc <_stack+0x1fefdc>
  36ad40:	4b62      	ldr	r3, [pc, #392]	(36aecc <_ZN9CarSounds17UpdateTurboSoundsEv+0x208>)
  36ad42:	4642      	mov	r2, r8
  36ad44:	25fc      	movs	r5, #252
  36ad46:	469a      	mov	sl, r3
  36ad48:	4452      	add	r2, sl
  36ad4a:	6816      	ldr	r6, [r2, #0]
  36ad4c:	27fe      	movs	r7, #254
  36ad4e:	006d      	lsls	r5, r5, #1
  36ad50:	007f      	lsls	r7, r7, #1
  36ad52:	4683      	mov	fp, r0
  36ad54:	59e1      	ldr	r1, [r4, r7]
  36ad56:	5960      	ldr	r0, [r4, r5]
  36ad58:	6833      	ldr	r3, [r6, #0]
  36ad5a:	4798      	blx	r3
  36ad5c:	2800      	cmp	r0, #0
  36ad5e:	d000      	beq.n	36ad62 <_ZN9CarSounds17UpdateTurboSoundsEv+0x9e>
  36ad60:	e08f      	b.n	36ae82 <_ZN9CarSounds17UpdateTurboSoundsEv+0x1be>
  36ad62:	5960      	ldr	r0, [r4, r5]
  36ad64:	2101      	movs	r1, #1
  36ad66:	6875      	ldr	r5, [r6, #4]
  36ad68:	464a      	mov	r2, r9
  36ad6a:	465b      	mov	r3, fp
  36ad6c:	47a8      	blx	r5
  36ad6e:	51e0      	str	r0, [r4, r7]
  36ad70:	2387      	movs	r3, #135
  36ad72:	009b      	lsls	r3, r3, #2
  36ad74:	58e1      	ldr	r1, [r4, r3]
  36ad76:	6960      	ldr	r0, [r4, #20]
  36ad78:	f714 ea08 	blx	27f18c <_stack+0x1ff18c>
  36ad7c:	23f6      	movs	r3, #246
  36ad7e:	2288      	movs	r2, #136
  36ad80:	005b      	lsls	r3, r3, #1
  36ad82:	0092      	lsls	r2, r2, #2
  36ad84:	58e3      	ldr	r3, [r4, r3]
  36ad86:	58a2      	ldr	r2, [r4, r2]
  36ad88:	4681      	mov	r9, r0
  36ad8a:	4293      	cmp	r3, r2
  36ad8c:	dc07      	bgt.n	36ad9e <_ZN9CarSounds17UpdateTurboSoundsEv+0xda>
  36ad8e:	2189      	movs	r1, #137
  36ad90:	0089      	lsls	r1, r1, #2
  36ad92:	5861      	ldr	r1, [r4, r1]
  36ad94:	428b      	cmp	r3, r1
  36ad96:	dd00      	ble.n	36ad9a <_ZN9CarSounds17UpdateTurboSoundsEv+0xd6>
  36ad98:	e07e      	b.n	36ae98 <_ZN9CarSounds17UpdateTurboSoundsEv+0x1d4>
  36ad9a:	2300      	movs	r3, #0
  36ad9c:	4699      	mov	r9, r3
  36ad9e:	4642      	mov	r2, r8
  36ada0:	4452      	add	r2, sl
  36ada2:	6816      	ldr	r6, [r2, #0]
  36ada4:	2585      	movs	r5, #133
  36ada6:	2786      	movs	r7, #134
  36ada8:	00ad      	lsls	r5, r5, #2
  36adaa:	00bf      	lsls	r7, r7, #2
  36adac:	5960      	ldr	r0, [r4, r5]
  36adae:	59e1      	ldr	r1, [r4, r7]
  36adb0:	6833      	ldr	r3, [r6, #0]
  36adb2:	4798      	blx	r3
  36adb4:	2800      	cmp	r0, #0
  36adb6:	d15e      	bne.n	36ae76 <_ZN9CarSounds17UpdateTurboSoundsEv+0x1b2>
  36adb8:	23fe      	movs	r3, #254
  36adba:	5960      	ldr	r0, [r4, r5]
  36adbc:	2101      	movs	r1, #1
  36adbe:	6875      	ldr	r5, [r6, #4]
  36adc0:	464a      	mov	r2, r9
  36adc2:	059b      	lsls	r3, r3, #22
  36adc4:	47a8      	blx	r5
  36adc6:	51e0      	str	r0, [r4, r7]
  36adc8:	2334      	movs	r3, #52
  36adca:	5ce3      	ldrb	r3, [r4, r3]
  36adcc:	2b00      	cmp	r3, #0
  36adce:	d105      	bne.n	36addc <_ZN9CarSounds17UpdateTurboSoundsEv+0x118>
  36add0:	68a3      	ldr	r3, [r4, #8]
  36add2:	2b00      	cmp	r3, #0
  36add4:	d148      	bne.n	36ae68 <_ZN9CarSounds17UpdateTurboSoundsEv+0x1a4>
  36add6:	68e3      	ldr	r3, [r4, #12]
  36add8:	2b00      	cmp	r3, #0
  36adda:	d045      	beq.n	36ae68 <_ZN9CarSounds17UpdateTurboSoundsEv+0x1a4>
  36addc:	238d      	movs	r3, #141
  36adde:	009b      	lsls	r3, r3, #2
  36ade0:	58e5      	ldr	r5, [r4, r3]
  36ade2:	23fa      	movs	r3, #250
  36ade4:	005b      	lsls	r3, r3, #1
  36ade6:	58e2      	ldr	r2, [r4, r3]
  36ade8:	686b      	ldr	r3, [r5, #4]
  36adea:	4293      	cmp	r3, r2
  36adec:	da69      	bge.n	36aec2 <_ZN9CarSounds17UpdateTurboSoundsEv+0x1fe>
  36adee:	238a      	movs	r3, #138
  36adf0:	009b      	lsls	r3, r3, #2
  36adf2:	58e1      	ldr	r1, [r4, r3]
  36adf4:	2900      	cmp	r1, #0
  36adf6:	dd64      	ble.n	36aec2 <_ZN9CarSounds17UpdateTurboSoundsEv+0x1fe>
  36adf8:	1c2b      	adds	r3, r5, #0
  36adfa:	3308      	adds	r3, #8
  36adfc:	2701      	movs	r7, #1
  36adfe:	6818      	ldr	r0, [r3, #0]
  36ae00:	3701      	adds	r7, #1
  36ae02:	4290      	cmp	r0, r2
  36ae04:	db59      	blt.n	36aeba <_ZN9CarSounds17UpdateTurboSoundsEv+0x1f6>
  36ae06:	682b      	ldr	r3, [r5, #0]
  36ae08:	4293      	cmp	r3, r2
  36ae0a:	da2d      	bge.n	36ae68 <_ZN9CarSounds17UpdateTurboSoundsEv+0x1a4>
  36ae0c:	238a      	movs	r3, #138
  36ae0e:	009b      	lsls	r3, r3, #2
  36ae10:	58e3      	ldr	r3, [r4, r3]
  36ae12:	009b      	lsls	r3, r3, #2
  36ae14:	595b      	ldr	r3, [r3, r5]
  36ae16:	4293      	cmp	r3, r2
  36ae18:	dd26      	ble.n	36ae68 <_ZN9CarSounds17UpdateTurboSoundsEv+0x1a4>
  36ae1a:	238b      	movs	r3, #139
  36ae1c:	009b      	lsls	r3, r3, #2
  36ae1e:	58e3      	ldr	r3, [r4, r3]
  36ae20:	3f01      	subs	r7, #1
  36ae22:	00bf      	lsls	r7, r7, #2
  36ae24:	59db      	ldr	r3, [r3, r7]
  36ae26:	4642      	mov	r2, r8
  36ae28:	258c      	movs	r5, #140
  36ae2a:	4699      	mov	r9, r3
  36ae2c:	6963      	ldr	r3, [r4, #20]
  36ae2e:	4452      	add	r2, sl
  36ae30:	00ad      	lsls	r5, r5, #2
  36ae32:	469b      	mov	fp, r3
  36ae34:	238e      	movs	r3, #142
  36ae36:	009b      	lsls	r3, r3, #2
  36ae38:	58e3      	ldr	r3, [r4, r3]
  36ae3a:	6816      	ldr	r6, [r2, #0]
  36ae3c:	4648      	mov	r0, r9
  36ae3e:	9303      	str	r3, [sp, #12]
  36ae40:	5963      	ldr	r3, [r4, r5]
  36ae42:	59d9      	ldr	r1, [r3, r7]
  36ae44:	6833      	ldr	r3, [r6, #0]
  36ae46:	4798      	blx	r3
  36ae48:	2800      	cmp	r0, #0
  36ae4a:	d10d      	bne.n	36ae68 <_ZN9CarSounds17UpdateTurboSoundsEv+0x1a4>
  36ae4c:	5963      	ldr	r3, [r4, r5]
  36ae4e:	9903      	ldr	r1, [sp, #12]
  36ae50:	4658      	mov	r0, fp
  36ae52:	19df      	adds	r7, r3, r7
  36ae54:	f714 e99a 	blx	27f18c <_stack+0x1ff18c>
  36ae58:	23fe      	movs	r3, #254
  36ae5a:	1c02      	adds	r2, r0, #0
  36ae5c:	6874      	ldr	r4, [r6, #4]
  36ae5e:	4648      	mov	r0, r9
  36ae60:	2100      	movs	r1, #0
  36ae62:	059b      	lsls	r3, r3, #22
  36ae64:	47a0      	blx	r4
  36ae66:	6038      	str	r0, [r7, #0]
  36ae68:	b005      	add	sp, #20
  36ae6a:	bc3c      	pop	{r2, r3, r4, r5}
  36ae6c:	4690      	mov	r8, r2
  36ae6e:	4699      	mov	r9, r3
  36ae70:	46a2      	mov	sl, r4
  36ae72:	46ab      	mov	fp, r5
  36ae74:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36ae76:	5960      	ldr	r0, [r4, r5]
  36ae78:	59e1      	ldr	r1, [r4, r7]
  36ae7a:	6933      	ldr	r3, [r6, #16]
  36ae7c:	464a      	mov	r2, r9
  36ae7e:	4798      	blx	r3
  36ae80:	e7a2      	b.n	36adc8 <_ZN9CarSounds17UpdateTurboSoundsEv+0x104>
  36ae82:	5960      	ldr	r0, [r4, r5]
  36ae84:	59e1      	ldr	r1, [r4, r7]
  36ae86:	6933      	ldr	r3, [r6, #16]
  36ae88:	464a      	mov	r2, r9
  36ae8a:	4798      	blx	r3
  36ae8c:	5960      	ldr	r0, [r4, r5]
  36ae8e:	59e1      	ldr	r1, [r4, r7]
  36ae90:	68f3      	ldr	r3, [r6, #12]
  36ae92:	465a      	mov	r2, fp
  36ae94:	4798      	blx	r3
  36ae96:	e76b      	b.n	36ad70 <_ZN9CarSounds17UpdateTurboSoundsEv+0xac>
  36ae98:	9001      	str	r0, [sp, #4]
  36ae9a:	2500      	movs	r5, #0
  36ae9c:	1c20      	adds	r0, r4, #0
  36ae9e:	9500      	str	r5, [sp, #0]
  36aea0:	f7ff fed2 	bl	36ac48 <_ZN9CarSounds20InterpolateFlatEndedEiiiff>
  36aea4:	4681      	mov	r9, r0
  36aea6:	e77a      	b.n	36ad9e <_ZN9CarSounds17UpdateTurboSoundsEv+0xda>
  36aea8:	9001      	str	r0, [sp, #4]
  36aeaa:	2600      	movs	r6, #0
  36aeac:	1c20      	adds	r0, r4, #0
  36aeae:	9600      	str	r6, [sp, #0]
  36aeb0:	f7ff feca 	bl	36ac48 <_ZN9CarSounds20InterpolateFlatEndedEiiiff>
  36aeb4:	5963      	ldr	r3, [r4, r5]
  36aeb6:	4681      	mov	r9, r0
  36aeb8:	e726      	b.n	36ad08 <_ZN9CarSounds17UpdateTurboSoundsEv+0x44>
  36aeba:	3304      	adds	r3, #4
  36aebc:	428f      	cmp	r7, r1
  36aebe:	dca2      	bgt.n	36ae06 <_ZN9CarSounds17UpdateTurboSoundsEv+0x142>
  36aec0:	e79d      	b.n	36adfe <_ZN9CarSounds17UpdateTurboSoundsEv+0x13a>
  36aec2:	2701      	movs	r7, #1
  36aec4:	e79f      	b.n	36ae06 <_ZN9CarSounds17UpdateTurboSoundsEv+0x142>
  36aec6:	46c0      	nop			(mov r8, r8)
  36aec8:	00308e94 	.word	0x00308e94
  36aecc:	00002e68 	.word	0x00002e68
