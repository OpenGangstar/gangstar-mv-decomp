/* _ZN18BulletTraceManager9onAnimateEj
 * BulletTraceManager::onAnimate(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65371
 * Address: 0x0030aeb5  Size: 0x20c
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:BulletTraceManager
 * Source file candidate: BulletTraceManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65371
 * Status: analysis listing
 */

0030aeb4 <_ZN18BulletTraceManager9onAnimateEj>:
  30aeb4:	b5f0      	push	{r4, r5, r6, r7, lr}
  30aeb6:	465f      	mov	r7, fp
  30aeb8:	4656      	mov	r6, sl
  30aeba:	464d      	mov	r5, r9
  30aebc:	4644      	mov	r4, r8
  30aebe:	b4f0      	push	{r4, r5, r6, r7}
  30aec0:	497d      	ldr	r1, [pc, #500]	(30b0b8 <_ZN18BulletTraceManager9onAnimateEj+0x204>)
  30aec2:	b08d      	sub	sp, #52
  30aec4:	23bb      	movs	r3, #187
  30aec6:	4479      	add	r1, pc
  30aec8:	9103      	str	r1, [sp, #12]
  30aeca:	009b      	lsls	r3, r3, #2
  30aecc:	58c2      	ldr	r2, [r0, r3]
  30aece:	1c05      	adds	r5, r0, #0
  30aed0:	2a00      	cmp	r2, #0
  30aed2:	dc00      	bgt.n	30aed6 <_ZN18BulletTraceManager9onAnimateEj+0x22>
  30aed4:	e093      	b.n	30affe <_ZN18BulletTraceManager9onAnimateEj+0x14a>
  30aed6:	22bf      	movs	r2, #191
  30aed8:	466e      	mov	r6, sp
  30aeda:	466f      	mov	r7, sp
  30aedc:	4699      	mov	r9, r3
  30aede:	3614      	adds	r6, #20
  30aee0:	0093      	lsls	r3, r2, #2
  30aee2:	3724      	adds	r7, #36
  30aee4:	2400      	movs	r4, #0
  30aee6:	469b      	mov	fp, r3
  30aee8:	9601      	str	r6, [sp, #4]
  30aeea:	9702      	str	r7, [sp, #8]
  30aeec:	e005      	b.n	30aefa <_ZN18BulletTraceManager9onAnimateEj+0x46>
  30aeee:	464b      	mov	r3, r9
  30aef0:	58e9      	ldr	r1, [r5, r3]
  30aef2:	3401      	adds	r4, #1
  30aef4:	42a1      	cmp	r1, r4
  30aef6:	dc00      	bgt.n	30aefa <_ZN18BulletTraceManager9onAnimateEj+0x46>
  30aef8:	e081      	b.n	30affe <_ZN18BulletTraceManager9onAnimateEj+0x14a>
  30aefa:	00e0      	lsls	r0, r4, #3
  30aefc:	1b03      	subs	r3, r0, r4
  30aefe:	00db      	lsls	r3, r3, #3
  30af00:	21aa      	movs	r1, #170
  30af02:	22ac      	movs	r2, #172
  30af04:	18ee      	adds	r6, r5, r3
  30af06:	0049      	lsls	r1, r1, #1
  30af08:	0052      	lsls	r2, r2, #1
  30af0a:	1877      	adds	r7, r6, r1
  30af0c:	469a      	mov	sl, r3
  30af0e:	18b3      	adds	r3, r6, r2
  30af10:	6819      	ldr	r1, [r3, #0]
  30af12:	4680      	mov	r8, r0
  30af14:	6838      	ldr	r0, [r7, #0]
  30af16:	f774 e862 	blx	27efdc <_stack+0x1fefdc>
  30af1a:	21fe      	movs	r1, #254
  30af1c:	6038      	str	r0, [r7, #0]
  30af1e:	0589      	lsls	r1, r1, #22
  30af20:	f773 ec8a 	blx	27e838 <_stack+0x1fe838>
  30af24:	2800      	cmp	r0, #0
  30af26:	d0e2      	beq.n	30aeee <_ZN18BulletTraceManager9onAnimateEj+0x3a>
  30af28:	3649      	adds	r6, #73
  30af2a:	36ff      	adds	r6, #255
  30af2c:	7a33      	ldrb	r3, [r6, #8]
  30af2e:	2b00      	cmp	r3, #0
  30af30:	d16c      	bne.n	30b00c <_ZN18BulletTraceManager9onAnimateEj+0x158>
  30af32:	464a      	mov	r2, r9
  30af34:	58a9      	ldr	r1, [r5, r2]
  30af36:	4643      	mov	r3, r8
  30af38:	2696      	movs	r6, #150
  30af3a:	3901      	subs	r1, #1
  30af3c:	50a9      	str	r1, [r5, r2]
  30af3e:	1b1a      	subs	r2, r3, r4
  30af40:	00cb      	lsls	r3, r1, #3
  30af42:	1a5b      	subs	r3, r3, r1
  30af44:	00d2      	lsls	r2, r2, #3
  30af46:	00db      	lsls	r3, r3, #3
  30af48:	18aa      	adds	r2, r5, r2
  30af4a:	18eb      	adds	r3, r5, r3
  30af4c:	0076      	lsls	r6, r6, #1
  30af4e:	1990      	adds	r0, r2, r6
  30af50:	199e      	adds	r6, r3, r6
  30af52:	6836      	ldr	r6, [r6, #0]
  30af54:	2798      	movs	r7, #152
  30af56:	007f      	lsls	r7, r7, #1
  30af58:	6006      	str	r6, [r0, #0]
  30af5a:	19de      	adds	r6, r3, r7
  30af5c:	6836      	ldr	r6, [r6, #0]
  30af5e:	19d0      	adds	r0, r2, r7
  30af60:	3708      	adds	r7, #8
  30af62:	6006      	str	r6, [r0, #0]
  30af64:	269a      	movs	r6, #154
  30af66:	0076      	lsls	r6, r6, #1
  30af68:	1990      	adds	r0, r2, r6
  30af6a:	199e      	adds	r6, r3, r6
  30af6c:	6836      	ldr	r6, [r6, #0]
  30af6e:	3c01      	subs	r4, #1
  30af70:	3401      	adds	r4, #1
  30af72:	6006      	str	r6, [r0, #0]
  30af74:	19de      	adds	r6, r3, r7
  30af76:	6836      	ldr	r6, [r6, #0]
  30af78:	19d0      	adds	r0, r2, r7
  30af7a:	3708      	adds	r7, #8
  30af7c:	6006      	str	r6, [r0, #0]
  30af7e:	269e      	movs	r6, #158
  30af80:	0076      	lsls	r6, r6, #1
  30af82:	1990      	adds	r0, r2, r6
  30af84:	199e      	adds	r6, r3, r6
  30af86:	6836      	ldr	r6, [r6, #0]
  30af88:	6006      	str	r6, [r0, #0]
  30af8a:	19de      	adds	r6, r3, r7
  30af8c:	6836      	ldr	r6, [r6, #0]
  30af8e:	19d0      	adds	r0, r2, r7
  30af90:	3708      	adds	r7, #8
  30af92:	6006      	str	r6, [r0, #0]
  30af94:	26a2      	movs	r6, #162
  30af96:	0076      	lsls	r6, r6, #1
  30af98:	1990      	adds	r0, r2, r6
  30af9a:	199e      	adds	r6, r3, r6
  30af9c:	6836      	ldr	r6, [r6, #0]
  30af9e:	18bf      	adds	r7, r7, r2
  30afa0:	46ba      	mov	sl, r7
  30afa2:	6006      	str	r6, [r0, #0]
  30afa4:	20a4      	movs	r0, #164
  30afa6:	0040      	lsls	r0, r0, #1
  30afa8:	181e      	adds	r6, r3, r0
  30afaa:	6837      	ldr	r7, [r6, #0]
  30afac:	4650      	mov	r0, sl
  30afae:	6007      	str	r7, [r0, #0]
  30afb0:	27a6      	movs	r7, #166
  30afb2:	007f      	lsls	r7, r7, #1
  30afb4:	20a6      	movs	r0, #166
  30afb6:	18bf      	adds	r7, r7, r2
  30afb8:	0040      	lsls	r0, r0, #1
  30afba:	46b8      	mov	r8, r7
  30afbc:	58c7      	ldr	r7, [r0, r3]
  30afbe:	4640      	mov	r0, r8
  30afc0:	6007      	str	r7, [r0, #0]
  30afc2:	7a36      	ldrb	r6, [r6, #8]
  30afc4:	4657      	mov	r7, sl
  30afc6:	723e      	strb	r6, [r7, #8]
  30afc8:	26aa      	movs	r6, #170
  30afca:	0076      	lsls	r6, r6, #1
  30afcc:	1990      	adds	r0, r2, r6
  30afce:	199e      	adds	r6, r3, r6
  30afd0:	6836      	ldr	r6, [r6, #0]
  30afd2:	27ac      	movs	r7, #172
  30afd4:	007f      	lsls	r7, r7, #1
  30afd6:	6006      	str	r6, [r0, #0]
  30afd8:	19de      	adds	r6, r3, r7
  30afda:	6836      	ldr	r6, [r6, #0]
  30afdc:	19d0      	adds	r0, r2, r7
  30afde:	6006      	str	r6, [r0, #0]
  30afe0:	26ae      	movs	r6, #174
  30afe2:	0076      	lsls	r6, r6, #1
  30afe4:	1990      	adds	r0, r2, r6
  30afe6:	199e      	adds	r6, r3, r6
  30afe8:	3361      	adds	r3, #97
  30afea:	33ff      	adds	r3, #255
  30afec:	6836      	ldr	r6, [r6, #0]
  30afee:	681b      	ldr	r3, [r3, #0]
  30aff0:	3261      	adds	r2, #97
  30aff2:	32ff      	adds	r2, #255
  30aff4:	6006      	str	r6, [r0, #0]
  30aff6:	6013      	str	r3, [r2, #0]
  30aff8:	42a1      	cmp	r1, r4
  30affa:	dd00      	ble.n	30affe <_ZN18BulletTraceManager9onAnimateEj+0x14a>
  30affc:	e77d      	b.n	30aefa <_ZN18BulletTraceManager9onAnimateEj+0x46>
  30affe:	b00d      	add	sp, #52
  30b000:	bc3c      	pop	{r2, r3, r4, r5}
  30b002:	4690      	mov	r8, r2
  30b004:	4699      	mov	r9, r3
  30b006:	46a2      	mov	sl, r4
  30b008:	46ab      	mov	fp, r5
  30b00a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30b00c:	465e      	mov	r6, fp
  30b00e:	59ab      	ldr	r3, [r5, r6]
  30b010:	00a7      	lsls	r7, r4, #2
  30b012:	2101      	movs	r1, #1
  30b014:	59d8      	ldr	r0, [r3, r7]
  30b016:	6803      	ldr	r3, [r0, #0]
  30b018:	6c9b      	ldr	r3, [r3, #72]
  30b01a:	4798      	blx	r3
  30b01c:	59ab      	ldr	r3, [r5, r6]
  30b01e:	4652      	mov	r2, sl
  30b020:	18a9      	adds	r1, r5, r2
  30b022:	59d8      	ldr	r0, [r3, r7]
  30b024:	26a4      	movs	r6, #164
  30b026:	3139      	adds	r1, #57
  30b028:	6803      	ldr	r3, [r0, #0]
  30b02a:	31ff      	adds	r1, #255
  30b02c:	599b      	ldr	r3, [r3, r6]
  30b02e:	4798      	blx	r3
  30b030:	9801      	ldr	r0, [sp, #4]
  30b032:	9e02      	ldr	r6, [sp, #8]
  30b034:	22fe      	movs	r2, #254
  30b036:	2100      	movs	r1, #0
  30b038:	0592      	lsls	r2, r2, #22
  30b03a:	4653      	mov	r3, sl
  30b03c:	6001      	str	r1, [r0, #0]
  30b03e:	6041      	str	r1, [r0, #4]
  30b040:	6081      	str	r1, [r0, #8]
  30b042:	60c2      	str	r2, [r0, #12]
  30b044:	18e9      	adds	r1, r5, r3
  30b046:	2000      	movs	r0, #0
  30b048:	6032      	str	r2, [r6, #0]
  30b04a:	6070      	str	r0, [r6, #4]
  30b04c:	60b0      	str	r0, [r6, #8]
  30b04e:	3145      	adds	r1, #69
  30b050:	31ff      	adds	r1, #255
  30b052:	9a02      	ldr	r2, [sp, #8]
  30b054:	9801      	ldr	r0, [sp, #4]
  30b056:	f79d fc8f 	bl	2a8978 <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  30b05a:	4659      	mov	r1, fp
  30b05c:	586b      	ldr	r3, [r5, r1]
  30b05e:	229c      	movs	r2, #156
  30b060:	465e      	mov	r6, fp
  30b062:	59d8      	ldr	r0, [r3, r7]
  30b064:	9901      	ldr	r1, [sp, #4]
  30b066:	6803      	ldr	r3, [r0, #0]
  30b068:	589b      	ldr	r3, [r3, r2]
  30b06a:	4798      	blx	r3
  30b06c:	59ab      	ldr	r3, [r5, r6]
  30b06e:	2101      	movs	r1, #1
  30b070:	59d8      	ldr	r0, [r3, r7]
  30b072:	23b8      	movs	r3, #184
  30b074:	6802      	ldr	r2, [r0, #0]
  30b076:	58d3      	ldr	r3, [r2, r3]
  30b078:	4798      	blx	r3
  30b07a:	59ab      	ldr	r3, [r5, r6]
  30b07c:	59d8      	ldr	r0, [r3, r7]
  30b07e:	f0de fa39 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  30b082:	6803      	ldr	r3, [r0, #0]
  30b084:	6898      	ldr	r0, [r3, #8]
  30b086:	6803      	ldr	r3, [r0, #0]
  30b088:	6c5b      	ldr	r3, [r3, #68]
  30b08a:	4798      	blx	r3
  30b08c:	1e06      	subs	r6, r0, #0
  30b08e:	d100      	bne.n	30b092 <_ZN18BulletTraceManager9onAnimateEj+0x1de>
  30b090:	e74f      	b.n	30af32 <_ZN18BulletTraceManager9onAnimateEj+0x7e>
  30b092:	6833      	ldr	r3, [r6, #0]
  30b094:	1c30      	adds	r0, r6, #0
  30b096:	2100      	movs	r1, #0
  30b098:	6c1b      	ldr	r3, [r3, #64]
  30b09a:	4798      	blx	r3
  30b09c:	6833      	ldr	r3, [r6, #0]
  30b09e:	6931      	ldr	r1, [r6, #16]
  30b0a0:	1c30      	adds	r0, r6, #0
  30b0a2:	68db      	ldr	r3, [r3, #12]
  30b0a4:	4798      	blx	r3
  30b0a6:	4658      	mov	r0, fp
  30b0a8:	582b      	ldr	r3, [r5, r0]
  30b0aa:	9903      	ldr	r1, [sp, #12]
  30b0ac:	4a03      	ldr	r2, [pc, #12]	(30b0bc <_ZN18BulletTraceManager9onAnimateEj+0x208>)
  30b0ae:	59db      	ldr	r3, [r3, r7]
  30b0b0:	588a      	ldr	r2, [r1, r2]
  30b0b2:	60f3      	str	r3, [r6, #12]
  30b0b4:	60b2      	str	r2, [r6, #8]
  30b0b6:	e73c      	b.n	30af32 <_ZN18BulletTraceManager9onAnimateEj+0x7e>
  30b0b8:	00368cbe 	.word	0x00368cbe
  30b0bc:	000010a0 	.word	0x000010a0
