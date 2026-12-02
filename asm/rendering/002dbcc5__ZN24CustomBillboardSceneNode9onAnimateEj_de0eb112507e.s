/* _ZN24CustomBillboardSceneNode9onAnimateEj
 * CustomBillboardSceneNode::onAnimate(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55794
 * Address: 0x002dbcc5  Size: 0x266
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomBillboardSceneNode
 * Source file candidate: CustomBillboardSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55794
 * Status: analysis listing
 */

002dbcc4 <_ZN24CustomBillboardSceneNode9onAnimateEj>:
  2dbcc4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2dbcc6:	465f      	mov	r7, fp
  2dbcc8:	4656      	mov	r6, sl
  2dbcca:	464d      	mov	r5, r9
  2dbccc:	4644      	mov	r4, r8
  2dbcce:	b4f0      	push	{r4, r5, r6, r7}
  2dbcd0:	238e      	movs	r3, #142
  2dbcd2:	005b      	lsls	r3, r3, #1
  2dbcd4:	58c3      	ldr	r3, [r0, r3]
  2dbcd6:	b0a9      	sub	sp, #164
  2dbcd8:	1c04      	adds	r4, r0, #0
  2dbcda:	468a      	mov	sl, r1
  2dbcdc:	07da      	lsls	r2, r3, #31
  2dbcde:	d40a      	bmi.n	2dbcf6 <_ZN24CustomBillboardSceneNode9onAnimateEj+0x32>
  2dbce0:	23e4      	movs	r3, #228
  2dbce2:	4652      	mov	r2, sl
  2dbce4:	005b      	lsls	r3, r3, #1
  2dbce6:	b029      	add	sp, #164
  2dbce8:	50e2      	str	r2, [r4, r3]
  2dbcea:	bc3c      	pop	{r2, r3, r4, r5}
  2dbcec:	4690      	mov	r8, r2
  2dbcee:	4699      	mov	r9, r3
  2dbcf0:	46a2      	mov	sl, r4
  2dbcf2:	46ab      	mov	fp, r5
  2dbcf4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2dbcf6:	1c21      	adds	r1, r4, #0
  2dbcf8:	a825      	add	r0, sp, #148
  2dbcfa:	f10d fc51 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  2dbcfe:	f075 f8b5 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2dbd02:	ae22      	add	r6, sp, #136
  2dbd04:	6801      	ldr	r1, [r0, #0]
  2dbd06:	1c30      	adds	r0, r6, #0
  2dbd08:	f10d fc4a 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  2dbd0c:	f075 f8ae 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2dbd10:	6800      	ldr	r0, [r0, #0]
  2dbd12:	2384      	movs	r3, #132
  2dbd14:	005b      	lsls	r3, r3, #1
  2dbd16:	6802      	ldr	r2, [r0, #0]
  2dbd18:	ad1f      	add	r5, sp, #124
  2dbd1a:	2700      	movs	r7, #0
  2dbd1c:	58d3      	ldr	r3, [r2, r3]
  2dbd1e:	4798      	blx	r3
  2dbd20:	22fe      	movs	r2, #254
  2dbd22:	6803      	ldr	r3, [r0, #0]
  2dbd24:	0592      	lsls	r2, r2, #22
  2dbd26:	60aa      	str	r2, [r5, #8]
  2dbd28:	6840      	ldr	r0, [r0, #4]
  2dbd2a:	6871      	ldr	r1, [r6, #4]
  2dbd2c:	606f      	str	r7, [r5, #4]
  2dbd2e:	60b7      	str	r7, [r6, #8]
  2dbd30:	4699      	mov	r9, r3
  2dbd32:	971f      	str	r7, [sp, #124]
  2dbd34:	f7a2 edb6 	blx	27e8a4 <_stack+0x1fe8a4>
  2dbd38:	9922      	ldr	r1, [sp, #136]
  2dbd3a:	4680      	mov	r8, r0
  2dbd3c:	4648      	mov	r0, r9
  2dbd3e:	f7a2 edb2 	blx	27e8a4 <_stack+0x1fe8a4>
  2dbd42:	ae1c      	add	r6, sp, #112
  2dbd44:	4643      	mov	r3, r8
  2dbd46:	6073      	str	r3, [r6, #4]
  2dbd48:	60b7      	str	r7, [r6, #8]
  2dbd4a:	901c      	str	r0, [sp, #112]
  2dbd4c:	1c30      	adds	r0, r6, #0
  2dbd4e:	f7b4 f893 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2dbd52:	68b2      	ldr	r2, [r6, #8]
  2dbd54:	68ab      	ldr	r3, [r5, #8]
  2dbd56:	4693      	mov	fp, r2
  2dbd58:	4699      	mov	r9, r3
  2dbd5a:	aa19      	add	r2, sp, #100
  2dbd5c:	686b      	ldr	r3, [r5, #4]
  2dbd5e:	4690      	mov	r8, r2
  2dbd60:	2280      	movs	r2, #128
  2dbd62:	0612      	lsls	r2, r2, #24
  2dbd64:	1898      	adds	r0, r3, r2
  2dbd66:	4659      	mov	r1, fp
  2dbd68:	f7a3 ea10 	blx	27f18c <_stack+0x1ff18c>
  2dbd6c:	6871      	ldr	r1, [r6, #4]
  2dbd6e:	1c07      	adds	r7, r0, #0
  2dbd70:	4648      	mov	r0, r9
  2dbd72:	f7a3 ea0c 	blx	27f18c <_stack+0x1ff18c>
  2dbd76:	1c01      	adds	r1, r0, #0
  2dbd78:	1c38      	adds	r0, r7, #0
  2dbd7a:	f7a3 e930 	blx	27efdc <_stack+0x1fefdc>
  2dbd7e:	2380      	movs	r3, #128
  2dbd80:	061b      	lsls	r3, r3, #24
  2dbd82:	9019      	str	r0, [sp, #100]
  2dbd84:	1c18      	adds	r0, r3, #0
  2dbd86:	991c      	ldr	r1, [sp, #112]
  2dbd88:	4448      	add	r0, r9
  2dbd8a:	f7a3 ea00 	blx	27f18c <_stack+0x1ff18c>
  2dbd8e:	991f      	ldr	r1, [sp, #124]
  2dbd90:	1c07      	adds	r7, r0, #0
  2dbd92:	4658      	mov	r0, fp
  2dbd94:	f7a3 e9fa 	blx	27f18c <_stack+0x1ff18c>
  2dbd98:	1c01      	adds	r1, r0, #0
  2dbd9a:	1c38      	adds	r0, r7, #0
  2dbd9c:	f7a3 e91e 	blx	27efdc <_stack+0x1fefdc>
  2dbda0:	9b1f      	ldr	r3, [sp, #124]
  2dbda2:	4642      	mov	r2, r8
  2dbda4:	6050      	str	r0, [r2, #4]
  2dbda6:	2280      	movs	r2, #128
  2dbda8:	0612      	lsls	r2, r2, #24
  2dbdaa:	1899      	adds	r1, r3, r2
  2dbdac:	6870      	ldr	r0, [r6, #4]
  2dbdae:	f7a3 e9ee 	blx	27f18c <_stack+0x1ff18c>
  2dbdb2:	991c      	ldr	r1, [sp, #112]
  2dbdb4:	1c07      	adds	r7, r0, #0
  2dbdb6:	6868      	ldr	r0, [r5, #4]
  2dbdb8:	f7a3 e9e8 	blx	27f18c <_stack+0x1ff18c>
  2dbdbc:	1c01      	adds	r1, r0, #0
  2dbdbe:	1c38      	adds	r0, r7, #0
  2dbdc0:	f7a3 e90c 	blx	27efdc <_stack+0x1fefdc>
  2dbdc4:	4643      	mov	r3, r8
  2dbdc6:	6098      	str	r0, [r3, #8]
  2dbdc8:	4640      	mov	r0, r8
  2dbdca:	f7b4 f855 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2dbdce:	4642      	mov	r2, r8
  2dbdd0:	6892      	ldr	r2, [r2, #8]
  2dbdd2:	68b3      	ldr	r3, [r6, #8]
  2dbdd4:	4693      	mov	fp, r2
  2dbdd6:	6872      	ldr	r2, [r6, #4]
  2dbdd8:	4699      	mov	r9, r3
  2dbdda:	2380      	movs	r3, #128
  2dbddc:	061b      	lsls	r3, r3, #24
  2dbdde:	18d0      	adds	r0, r2, r3
  2dbde0:	4659      	mov	r1, fp
  2dbde2:	f7a3 e9d4 	blx	27f18c <_stack+0x1ff18c>
  2dbde6:	4642      	mov	r2, r8
  2dbde8:	6851      	ldr	r1, [r2, #4]
  2dbdea:	1c07      	adds	r7, r0, #0
  2dbdec:	4648      	mov	r0, r9
  2dbdee:	f7a3 e9ce 	blx	27f18c <_stack+0x1ff18c>
  2dbdf2:	1c01      	adds	r1, r0, #0
  2dbdf4:	1c38      	adds	r0, r7, #0
  2dbdf6:	f7a3 e8f2 	blx	27efdc <_stack+0x1fefdc>
  2dbdfa:	2380      	movs	r3, #128
  2dbdfc:	061b      	lsls	r3, r3, #24
  2dbdfe:	901f      	str	r0, [sp, #124]
  2dbe00:	1c18      	adds	r0, r3, #0
  2dbe02:	9919      	ldr	r1, [sp, #100]
  2dbe04:	4448      	add	r0, r9
  2dbe06:	f7a3 e9c2 	blx	27f18c <_stack+0x1ff18c>
  2dbe0a:	991c      	ldr	r1, [sp, #112]
  2dbe0c:	1c07      	adds	r7, r0, #0
  2dbe0e:	4658      	mov	r0, fp
  2dbe10:	f7a3 e9bc 	blx	27f18c <_stack+0x1ff18c>
  2dbe14:	1c01      	adds	r1, r0, #0
  2dbe16:	1c38      	adds	r0, r7, #0
  2dbe18:	f7a3 e8e0 	blx	27efdc <_stack+0x1fefdc>
  2dbe1c:	9a1c      	ldr	r2, [sp, #112]
  2dbe1e:	2380      	movs	r3, #128
  2dbe20:	061b      	lsls	r3, r3, #24
  2dbe22:	18d1      	adds	r1, r2, r3
  2dbe24:	4642      	mov	r2, r8
  2dbe26:	6068      	str	r0, [r5, #4]
  2dbe28:	6850      	ldr	r0, [r2, #4]
  2dbe2a:	f7a3 e9b0 	blx	27f18c <_stack+0x1ff18c>
  2dbe2e:	9919      	ldr	r1, [sp, #100]
  2dbe30:	1c07      	adds	r7, r0, #0
  2dbe32:	6870      	ldr	r0, [r6, #4]
  2dbe34:	f7a3 e9aa 	blx	27f18c <_stack+0x1ff18c>
  2dbe38:	1c01      	adds	r1, r0, #0
  2dbe3a:	1c38      	adds	r0, r7, #0
  2dbe3c:	f7a3 e8ce 	blx	27efdc <_stack+0x1fefdc>
  2dbe40:	af01      	add	r7, sp, #4
  2dbe42:	60a8      	str	r0, [r5, #8]
  2dbe44:	1c28      	adds	r0, r5, #0
  2dbe46:	f7b4 f817 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2dbe4a:	2300      	movs	r3, #0
  2dbe4c:	2100      	movs	r1, #0
  2dbe4e:	2240      	movs	r2, #64
  2dbe50:	1c38      	adds	r0, r7, #0
  2dbe52:	4699      	mov	r9, r3
  2dbe54:	f7a2 ed80 	blx	27e958 <_stack+0x1fe958>
  2dbe58:	22fe      	movs	r2, #254
  2dbe5a:	0592      	lsls	r2, r2, #22
  2dbe5c:	63fa      	str	r2, [r7, #60]
  2dbe5e:	2340      	movs	r3, #64
  2dbe60:	464a      	mov	r2, r9
  2dbe62:	54fa      	strb	r2, [r7, r3]
  2dbe64:	9b19      	ldr	r3, [sp, #100]
  2dbe66:	4642      	mov	r2, r8
  2dbe68:	1c39      	adds	r1, r7, #0
  2dbe6a:	9301      	str	r3, [sp, #4]
  2dbe6c:	6853      	ldr	r3, [r2, #4]
  2dbe6e:	607b      	str	r3, [r7, #4]
  2dbe70:	6893      	ldr	r3, [r2, #8]
  2dbe72:	60bb      	str	r3, [r7, #8]
  2dbe74:	9b1c      	ldr	r3, [sp, #112]
  2dbe76:	613b      	str	r3, [r7, #16]
  2dbe78:	6873      	ldr	r3, [r6, #4]
  2dbe7a:	617b      	str	r3, [r7, #20]
  2dbe7c:	68b3      	ldr	r3, [r6, #8]
  2dbe7e:	61bb      	str	r3, [r7, #24]
  2dbe80:	9b1f      	ldr	r3, [sp, #124]
  2dbe82:	623b      	str	r3, [r7, #32]
  2dbe84:	686b      	ldr	r3, [r5, #4]
  2dbe86:	627b      	str	r3, [r7, #36]
  2dbe88:	68ab      	ldr	r3, [r5, #8]
  2dbe8a:	ad12      	add	r5, sp, #72
  2dbe8c:	1c28      	adds	r0, r5, #0
  2dbe8e:	62bb      	str	r3, [r7, #40]
  2dbe90:	6822      	ldr	r2, [r4, #0]
  2dbe92:	239c      	movs	r3, #156
  2dbe94:	58d6      	ldr	r6, [r2, r3]
  2dbe96:	f7ff fc87 	bl	2db7a8 <_ZN6glitch4core10quaternionaSERKNS0_8CMatrix4IfEE>
  2dbe9a:	1c29      	adds	r1, r5, #0
  2dbe9c:	1c20      	adds	r0, r4, #0
  2dbe9e:	47b0      	blx	r6
  2dbea0:	23dc      	movs	r3, #220
  2dbea2:	005b      	lsls	r3, r3, #1
  2dbea4:	58e1      	ldr	r1, [r4, r3]
  2dbea6:	2900      	cmp	r1, #0
  2dbea8:	d03a      	beq.n	2dbf20 <_ZN24CustomBillboardSceneNode9onAnimateEj+0x25c>
  2dbeaa:	ad16      	add	r5, sp, #88
  2dbeac:	1c28      	adds	r0, r5, #0
  2dbeae:	f10d fb77 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  2dbeb2:	23e6      	movs	r3, #230
  2dbeb4:	005b      	lsls	r3, r3, #1
  2dbeb6:	58e0      	ldr	r0, [r4, r3]
  2dbeb8:	f7a2 ef6a 	blx	27ed90 <_stack+0x1fed90>
  2dbebc:	1c01      	adds	r1, r0, #0
  2dbebe:	68a8      	ldr	r0, [r5, #8]
  2dbec0:	f7a3 e88c 	blx	27efdc <_stack+0x1fefdc>
  2dbec4:	60a8      	str	r0, [r5, #8]
  2dbec6:	6822      	ldr	r2, [r4, #0]
  2dbec8:	1c29      	adds	r1, r5, #0
  2dbeca:	23a4      	movs	r3, #164
  2dbecc:	25de      	movs	r5, #222
  2dbece:	58d3      	ldr	r3, [r2, r3]
  2dbed0:	1c20      	adds	r0, r4, #0
  2dbed2:	006d      	lsls	r5, r5, #1
  2dbed4:	4798      	blx	r3
  2dbed6:	5d63      	ldrb	r3, [r4, r5]
  2dbed8:	2b00      	cmp	r3, #0
  2dbeda:	d01c      	beq.n	2dbf16 <_ZN24CustomBillboardSceneNode9onAnimateEj+0x252>
  2dbedc:	26e0      	movs	r6, #224
  2dbede:	0076      	lsls	r6, r6, #1
  2dbee0:	59a1      	ldr	r1, [r4, r6]
  2dbee2:	1c20      	adds	r0, r4, #0
  2dbee4:	f1ba f826 	bl	495f34 <_ZN6glitch7collada14CRootSceneNode9onAnimateEj>
  2dbee8:	23e4      	movs	r3, #228
  2dbeea:	005b      	lsls	r3, r3, #1
  2dbeec:	59a2      	ldr	r2, [r4, r6]
  2dbeee:	58e3      	ldr	r3, [r4, r3]
  2dbef0:	1ad2      	subs	r2, r2, r3
  2dbef2:	23e2      	movs	r3, #226
  2dbef4:	005b      	lsls	r3, r3, #1
  2dbef6:	58e3      	ldr	r3, [r4, r3]
  2dbef8:	4452      	add	r2, sl
  2dbefa:	51a2      	str	r2, [r4, r6]
  2dbefc:	429a      	cmp	r2, r3
  2dbefe:	d800      	bhi.n	2dbf02 <_ZN24CustomBillboardSceneNode9onAnimateEj+0x23e>
  2dbf00:	e6ee      	b.n	2dbce0 <_ZN24CustomBillboardSceneNode9onAnimateEj+0x1c>
  2dbf02:	464b      	mov	r3, r9
  2dbf04:	51a3      	str	r3, [r4, r6]
  2dbf06:	33be      	adds	r3, #190
  2dbf08:	33ff      	adds	r3, #255
  2dbf0a:	5ce3      	ldrb	r3, [r4, r3]
  2dbf0c:	2b00      	cmp	r3, #0
  2dbf0e:	d000      	beq.n	2dbf12 <_ZN24CustomBillboardSceneNode9onAnimateEj+0x24e>
  2dbf10:	e6e6      	b.n	2dbce0 <_ZN24CustomBillboardSceneNode9onAnimateEj+0x1c>
  2dbf12:	5563      	strb	r3, [r4, r5]
  2dbf14:	e6e4      	b.n	2dbce0 <_ZN24CustomBillboardSceneNode9onAnimateEj+0x1c>
  2dbf16:	1c20      	adds	r0, r4, #0
  2dbf18:	2100      	movs	r1, #0
  2dbf1a:	f1ba f80b 	bl	495f34 <_ZN6glitch7collada14CRootSceneNode9onAnimateEj>
  2dbf1e:	e6df      	b.n	2dbce0 <_ZN24CustomBillboardSceneNode9onAnimateEj+0x1c>
  2dbf20:	1c20      	adds	r0, r4, #0
  2dbf22:	4651      	mov	r1, sl
  2dbf24:	f1ba f806 	bl	495f34 <_ZN6glitch7collada14CRootSceneNode9onAnimateEj>
  2dbf28:	e6da      	b.n	2dbce0 <_ZN24CustomBillboardSceneNode9onAnimateEj+0x1c>
