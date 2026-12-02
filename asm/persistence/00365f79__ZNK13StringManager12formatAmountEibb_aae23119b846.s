/* _ZNK13StringManager12formatAmountEibb
 * StringManager::formatAmount(int, bool, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69710
 * Address: 0x00365f79  Size: 0x1c4
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: StringManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69710
 * Status: analysis listing
 */

00365f78 <_ZNK13StringManager12formatAmountEibb>:
  365f78:	b5f0      	push	{r4, r5, r6, r7, lr}
  365f7a:	465f      	mov	r7, fp
  365f7c:	4656      	mov	r6, sl
  365f7e:	464d      	mov	r5, r9
  365f80:	4644      	mov	r4, r8
  365f82:	b4f0      	push	{r4, r5, r6, r7}
  365f84:	4c66      	ldr	r4, [pc, #408]	(366120 <_ZNK13StringManager12formatAmountEibb+0x1a8>)
  365f86:	b087      	sub	sp, #28
  365f88:	9203      	str	r2, [sp, #12]
  365f8a:	4a66      	ldr	r2, [pc, #408]	(366124 <_ZNK13StringManager12formatAmountEibb+0x1ac>)
  365f8c:	46a0      	mov	r8, r4
  365f8e:	44f8      	add	r8, pc
  365f90:	4691      	mov	r9, r2
  365f92:	4644      	mov	r4, r8
  365f94:	444c      	add	r4, r9
  365f96:	9302      	str	r3, [sp, #8]
  365f98:	68e3      	ldr	r3, [r4, #12]
  365f9a:	4682      	mov	sl, r0
  365f9c:	9101      	str	r1, [sp, #4]
  365f9e:	07da      	lsls	r2, r3, #31
  365fa0:	d400      	bmi.n	365fa4 <_ZNK13StringManager12formatAmountEibb+0x2c>
  365fa2:	e09a      	b.n	3660da <_ZNK13StringManager12formatAmountEibb+0x162>
  365fa4:	4644      	mov	r4, r8
  365fa6:	444c      	add	r4, r9
  365fa8:	1c25      	adds	r5, r4, #0
  365faa:	3514      	adds	r5, #20
  365fac:	2240      	movs	r2, #64
  365fae:	1c28      	adds	r0, r5, #0
  365fb0:	2100      	movs	r1, #0
  365fb2:	f718 ecd2 	blx	27e958 <_stack+0x1fe958>
  365fb6:	9a01      	ldr	r2, [sp, #4]
  365fb8:	2a00      	cmp	r2, #0
  365fba:	d12c      	bne.n	366016 <_ZNK13StringManager12formatAmountEibb+0x9e>
  365fbc:	2330      	movs	r3, #48
  365fbe:	7523      	strb	r3, [r4, #20]
  365fc0:	3501      	adds	r5, #1
  365fc2:	9b02      	ldr	r3, [sp, #8]
  365fc4:	2b00      	cmp	r3, #0
  365fc6:	d071      	beq.n	3660ac <_ZNK13StringManager12formatAmountEibb+0x134>
  365fc8:	4654      	mov	r4, sl
  365fca:	6863      	ldr	r3, [r4, #4]
  365fcc:	2b00      	cmp	r3, #0
  365fce:	d000      	beq.n	365fd2 <_ZNK13StringManager12formatAmountEibb+0x5a>
  365fd0:	e07f      	b.n	3660d2 <_ZNK13StringManager12formatAmountEibb+0x15a>
  365fd2:	2324      	movs	r3, #36
  365fd4:	702b      	strb	r3, [r5, #0]
  365fd6:	3501      	adds	r5, #1
  365fd8:	4644      	mov	r4, r8
  365fda:	444c      	add	r4, r9
  365fdc:	2600      	movs	r6, #0
  365fde:	3414      	adds	r4, #20
  365fe0:	702e      	strb	r6, [r5, #0]
  365fe2:	1c20      	adds	r0, r4, #0
  365fe4:	f7ff ff8e 	bl	365f04 <_Z6strRevPc>
  365fe8:	4652      	mov	r2, sl
  365fea:	6853      	ldr	r3, [r2, #4]
  365fec:	2b04      	cmp	r3, #4
  365fee:	d100      	bne.n	365ff2 <_ZNK13StringManager12formatAmountEibb+0x7a>
  365ff0:	e085      	b.n	3660fe <_ZNK13StringManager12formatAmountEibb+0x186>
  365ff2:	2b04      	cmp	r3, #4
  365ff4:	d900      	bls.n	365ff8 <_ZNK13StringManager12formatAmountEibb+0x80>
  365ff6:	e08c      	b.n	366112 <_ZNK13StringManager12formatAmountEibb+0x19a>
  365ff8:	3b01      	subs	r3, #1
  365ffa:	2b01      	cmp	r3, #1
  365ffc:	d85f      	bhi.n	3660be <_ZNK13StringManager12formatAmountEibb+0x146>
  365ffe:	9c03      	ldr	r4, [sp, #12]
  366000:	2c00      	cmp	r4, #0
  366002:	d000      	beq.n	366006 <_ZNK13StringManager12formatAmountEibb+0x8e>
  366004:	e088      	b.n	366118 <_ZNK13StringManager12formatAmountEibb+0x1a0>
  366006:	4948      	ldr	r1, [pc, #288]	(366128 <_ZNK13StringManager12formatAmountEibb+0x1b0>)
  366008:	4441      	add	r1, r8
  36600a:	4640      	mov	r0, r8
  36600c:	4448      	add	r0, r9
  36600e:	3014      	adds	r0, #20
  366010:	f719 e8c2 	blx	27f198 <_stack+0x1ff198>
  366014:	e053      	b.n	3660be <_ZNK13StringManager12formatAmountEibb+0x146>
  366016:	4b45      	ldr	r3, [pc, #276]	(36612c <_ZNK13StringManager12formatAmountEibb+0x1b4>)
  366018:	4642      	mov	r2, r8
  36601a:	9f01      	ldr	r7, [sp, #4]
  36601c:	58d3      	ldr	r3, [r2, r3]
  36601e:	2600      	movs	r6, #0
  366020:	9405      	str	r4, [sp, #20]
  366022:	9304      	str	r3, [sp, #16]
  366024:	4b42      	ldr	r3, [pc, #264]	(366130 <_ZNK13StringManager12formatAmountEibb+0x1b8>)
  366026:	469b      	mov	fp, r3
  366028:	44c3      	add	fp, r8
  36602a:	1c38      	adds	r0, r7, #0
  36602c:	210a      	movs	r1, #10
  36602e:	f718 ebe6 	blx	27e7fc <_stack+0x1fe7fc>
  366032:	0143      	lsls	r3, r0, #5
  366034:	1a1b      	subs	r3, r3, r0
  366036:	009b      	lsls	r3, r3, #2
  366038:	1a1b      	subs	r3, r3, r0
  36603a:	3730      	adds	r7, #48
  36603c:	005b      	lsls	r3, r3, #1
  36603e:	18ff      	adds	r7, r7, r3
  366040:	702f      	strb	r7, [r5, #0]
  366042:	1c04      	adds	r4, r0, #0
  366044:	3501      	adds	r5, #1
  366046:	3601      	adds	r6, #1
  366048:	2800      	cmp	r0, #0
  36604a:	d0ba      	beq.n	365fc2 <_ZNK13StringManager12formatAmountEibb+0x4a>
  36604c:	2e03      	cmp	r6, #3
  36604e:	d001      	beq.n	366054 <_ZNK13StringManager12formatAmountEibb+0xdc>
  366050:	1c27      	adds	r7, r4, #0
  366052:	e7ea      	b.n	36602a <_ZNK13StringManager12formatAmountEibb+0xb2>
  366054:	4652      	mov	r2, sl
  366056:	6853      	ldr	r3, [r2, #4]
  366058:	2b05      	cmp	r3, #5
  36605a:	d905      	bls.n	366068 <_ZNK13StringManager12formatAmountEibb+0xf0>
  36605c:	222c      	movs	r2, #44
  36605e:	702a      	strb	r2, [r5, #0]
  366060:	3501      	adds	r5, #1
  366062:	2600      	movs	r6, #0
  366064:	1c27      	adds	r7, r4, #0
  366066:	e7e0      	b.n	36602a <_ZNK13StringManager12formatAmountEibb+0xb2>
  366068:	009b      	lsls	r3, r3, #2
  36606a:	465a      	mov	r2, fp
  36606c:	58d3      	ldr	r3, [r2, r3]
  36606e:	445b      	add	r3, fp
  366070:	469f      	mov	pc, r3
  366072:	9b03      	ldr	r3, [sp, #12]
  366074:	2b00      	cmp	r3, #0
  366076:	d110      	bne.n	36609a <_ZNK13StringManager12formatAmountEibb+0x122>
  366078:	2320      	movs	r3, #32
  36607a:	702b      	strb	r3, [r5, #0]
  36607c:	2600      	movs	r6, #0
  36607e:	3501      	adds	r5, #1
  366080:	e7f0      	b.n	366064 <_ZNK13StringManager12formatAmountEibb+0xec>
  366082:	232e      	movs	r3, #46
  366084:	702b      	strb	r3, [r5, #0]
  366086:	2600      	movs	r6, #0
  366088:	3501      	adds	r5, #1
  36608a:	e7eb      	b.n	366064 <_ZNK13StringManager12formatAmountEibb+0xec>
  36608c:	9a01      	ldr	r2, [sp, #4]
  36608e:	4b29      	ldr	r3, [pc, #164]	(366134 <_ZNK13StringManager12formatAmountEibb+0x1bc>)
  366090:	429a      	cmp	r2, r3
  366092:	dde6      	ble.n	366062 <_ZNK13StringManager12formatAmountEibb+0xea>
  366094:	9a03      	ldr	r2, [sp, #12]
  366096:	2a00      	cmp	r2, #0
  366098:	d0ee      	beq.n	366078 <_ZNK13StringManager12formatAmountEibb+0x100>
  36609a:	1c28      	adds	r0, r5, #0
  36609c:	9904      	ldr	r1, [sp, #16]
  36609e:	f719 e87c 	blx	27f198 <_stack+0x1ff198>
  3660a2:	9a05      	ldr	r2, [sp, #20]
  3660a4:	2600      	movs	r6, #0
  3660a6:	6913      	ldr	r3, [r2, #16]
  3660a8:	18ed      	adds	r5, r5, r3
  3660aa:	e7db      	b.n	366064 <_ZNK13StringManager12formatAmountEibb+0xec>
  3660ac:	466a      	mov	r2, sp
  3660ae:	2308      	movs	r3, #8
  3660b0:	5c9a      	ldrb	r2, [r3, r2]
  3660b2:	4640      	mov	r0, r8
  3660b4:	4448      	add	r0, r9
  3660b6:	702a      	strb	r2, [r5, #0]
  3660b8:	3014      	adds	r0, #20
  3660ba:	f7ff ff23 	bl	365f04 <_Z6strRevPc>
  3660be:	4640      	mov	r0, r8
  3660c0:	4448      	add	r0, r9
  3660c2:	b007      	add	sp, #28
  3660c4:	3014      	adds	r0, #20
  3660c6:	bc3c      	pop	{r2, r3, r4, r5}
  3660c8:	4690      	mov	r8, r2
  3660ca:	4699      	mov	r9, r3
  3660cc:	46a2      	mov	sl, r4
  3660ce:	46ab      	mov	fp, r5
  3660d0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3660d2:	2b03      	cmp	r3, #3
  3660d4:	d000      	beq.n	3660d8 <_ZNK13StringManager12formatAmountEibb+0x160>
  3660d6:	e77f      	b.n	365fd8 <_ZNK13StringManager12formatAmountEibb+0x60>
  3660d8:	e77b      	b.n	365fd2 <_ZNK13StringManager12formatAmountEibb+0x5a>
  3660da:	1c25      	adds	r5, r4, #0
  3660dc:	350c      	adds	r5, #12
  3660de:	1c28      	adds	r0, r5, #0
  3660e0:	f718 ed96 	blx	27ec10 <_stack+0x1fec10>
  3660e4:	2800      	cmp	r0, #0
  3660e6:	d100      	bne.n	3660ea <_ZNK13StringManager12formatAmountEibb+0x172>
  3660e8:	e75c      	b.n	365fa4 <_ZNK13StringManager12formatAmountEibb+0x2c>
  3660ea:	4b10      	ldr	r3, [pc, #64]	(36612c <_ZNK13StringManager12formatAmountEibb+0x1b4>)
  3660ec:	4642      	mov	r2, r8
  3660ee:	58d0      	ldr	r0, [r2, r3]
  3660f0:	f718 e9ce 	blx	27e490 <_stack+0x1fe490>
  3660f4:	6120      	str	r0, [r4, #16]
  3660f6:	1c28      	adds	r0, r5, #0
  3660f8:	f718 eeaa 	blx	27ee50 <_stack+0x1fee50>
  3660fc:	e752      	b.n	365fa4 <_ZNK13StringManager12formatAmountEibb+0x2c>
  3660fe:	1c20      	adds	r0, r4, #0
  366100:	f718 e9c6 	blx	27e490 <_stack+0x1fe490>
  366104:	2320      	movs	r3, #32
  366106:	1824      	adds	r4, r4, r0
  366108:	7023      	strb	r3, [r4, #0]
  36610a:	2324      	movs	r3, #36
  36610c:	7063      	strb	r3, [r4, #1]
  36610e:	70a6      	strb	r6, [r4, #2]
  366110:	e7d5      	b.n	3660be <_ZNK13StringManager12formatAmountEibb+0x146>
  366112:	2b05      	cmp	r3, #5
  366114:	d1d3      	bne.n	3660be <_ZNK13StringManager12formatAmountEibb+0x146>
  366116:	e772      	b.n	365ffe <_ZNK13StringManager12formatAmountEibb+0x86>
  366118:	4907      	ldr	r1, [pc, #28]	(366138 <_ZNK13StringManager12formatAmountEibb+0x1c0>)
  36611a:	4441      	add	r1, r8
  36611c:	e775      	b.n	36600a <_ZNK13StringManager12formatAmountEibb+0x92>
  36611e:	46c0      	nop			(mov r8, r8)
  366120:	0030dbf6 	.word	0x0030dbf6
  366124:	00434f54 	.word	0x00434f54
  366128:	fff51190 	.word	0xfff51190
  36612c:	fffc99e0 	.word	0xfffc99e0
  366130:	fff51110 	.word	0xfff51110
  366134:	0000270f 	.word	0x0000270f
  366138:	fff51194 	.word	0xfff51194
