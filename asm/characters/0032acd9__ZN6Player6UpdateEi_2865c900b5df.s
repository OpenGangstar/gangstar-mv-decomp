/* _ZN6Player6UpdateEi
 * Player::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56719
 * Address: 0x0032acd9  Size: 0x6cc
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56719
 * Status: analysis listing
 */

0032acd8 <_ZN6Player6UpdateEi>:
  32acd8:	b5f0      	push	{r4, r5, r6, r7, lr}
  32acda:	465f      	mov	r7, fp
  32acdc:	4656      	mov	r6, sl
  32acde:	464d      	mov	r5, r9
  32ace0:	4644      	mov	r4, r8
  32ace2:	b4f0      	push	{r4, r5, r6, r7}
  32ace4:	1d02      	adds	r2, r0, #4
  32ace6:	4fc7      	ldr	r7, [pc, #796]	(32b004 <_ZN6Player6UpdateEi+0x32c>)
  32ace8:	4690      	mov	r8, r2
  32acea:	b093      	sub	sp, #76
  32acec:	1c04      	adds	r4, r0, #0
  32acee:	1c10      	adds	r0, r2, #0
  32acf0:	1c0e      	adds	r6, r1, #0
  32acf2:	f7ee fe6f 	bl	3199d4 <_ZN9Character6UpdateEi>
  32acf6:	4640      	mov	r0, r8
  32acf8:	447f      	add	r7, pc
  32acfa:	f7e1 fbb9 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  32acfe:	2800      	cmp	r0, #0
  32ad00:	d100      	bne.n	32ad04 <_ZN6Player6UpdateEi+0x2c>
  32ad02:	e1e8      	b.n	32b0d6 <_ZN6Player6UpdateEi+0x3fe>
  32ad04:	4bc0      	ldr	r3, [pc, #768]	(32b008 <_ZN6Player6UpdateEi+0x330>)
  32ad06:	5ce3      	ldrb	r3, [r4, r3]
  32ad08:	2b00      	cmp	r3, #0
  32ad0a:	d100      	bne.n	32ad0e <_ZN6Player6UpdateEi+0x36>
  32ad0c:	e1ac      	b.n	32b068 <_ZN6Player6UpdateEi+0x390>
  32ad0e:	4bbf      	ldr	r3, [pc, #764]	(32b00c <_ZN6Player6UpdateEi+0x334>)
  32ad10:	2100      	movs	r1, #0
  32ad12:	469a      	mov	sl, r3
  32ad14:	58fb      	ldr	r3, [r7, r3]
  32ad16:	6818      	ldr	r0, [r3, #0]
  32ad18:	f78b fcce 	bl	2b66b8 <_ZN11CHudManager10hideSprintEb>
  32ad1c:	4bbc      	ldr	r3, [pc, #752]	(32b010 <_ZN6Player6UpdateEi+0x338>)
  32ad1e:	58fb      	ldr	r3, [r7, r3]
  32ad20:	681a      	ldr	r2, [r3, #0]
  32ad22:	2a00      	cmp	r2, #0
  32ad24:	dc00      	bgt.n	32ad28 <_ZN6Player6UpdateEi+0x50>
  32ad26:	e2a5      	b.n	32b274 <_ZN6Player6UpdateEi+0x59c>
  32ad28:	1b92      	subs	r2, r2, r6
  32ad2a:	601a      	str	r2, [r3, #0]
  32ad2c:	23b1      	movs	r3, #177
  32ad2e:	00db      	lsls	r3, r3, #3
  32ad30:	58e3      	ldr	r3, [r4, r3]
  32ad32:	045a      	lsls	r2, r3, #17
  32ad34:	d500      	bpl.n	32ad38 <_ZN6Player6UpdateEi+0x60>
  32ad36:	e251      	b.n	32b1dc <_ZN6Player6UpdateEi+0x504>
  32ad38:	f75d fc70 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  32ad3c:	6843      	ldr	r3, [r0, #4]
  32ad3e:	2b05      	cmp	r3, #5
  32ad40:	d100      	bne.n	32ad44 <_ZN6Player6UpdateEi+0x6c>
  32ad42:	e200      	b.n	32b146 <_ZN6Player6UpdateEi+0x46e>
  32ad44:	4640      	mov	r0, r8
  32ad46:	f763 fd03 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  32ad4a:	2800      	cmp	r0, #0
  32ad4c:	d000      	beq.n	32ad50 <_ZN6Player6UpdateEi+0x78>
  32ad4e:	e128      	b.n	32afa2 <_ZN6Player6UpdateEi+0x2ca>
  32ad50:	6863      	ldr	r3, [r4, #4]
  32ad52:	ad0f      	add	r5, sp, #60
  32ad54:	1c28      	adds	r0, r5, #0
  32ad56:	6ddb      	ldr	r3, [r3, #92]
  32ad58:	4641      	mov	r1, r8
  32ad5a:	4798      	blx	r3
  32ad5c:	4bad      	ldr	r3, [pc, #692]	(32b014 <_ZN6Player6UpdateEi+0x33c>)
  32ad5e:	980f      	ldr	r0, [sp, #60]
  32ad60:	58e1      	ldr	r1, [r4, r3]
  32ad62:	f753 eda0 	blx	27e8a4 <_stack+0x1fe8a4>
  32ad66:	23f8      	movs	r3, #248
  32ad68:	00db      	lsls	r3, r3, #3
  32ad6a:	4681      	mov	r9, r0
  32ad6c:	58e1      	ldr	r1, [r4, r3]
  32ad6e:	6868      	ldr	r0, [r5, #4]
  32ad70:	f753 ed98 	blx	27e8a4 <_stack+0x1fe8a4>
  32ad74:	4ba8      	ldr	r3, [pc, #672]	(32b018 <_ZN6Player6UpdateEi+0x340>)
  32ad76:	4683      	mov	fp, r0
  32ad78:	68a8      	ldr	r0, [r5, #8]
  32ad7a:	58e1      	ldr	r1, [r4, r3]
  32ad7c:	f753 ed92 	blx	27e8a4 <_stack+0x1fe8a4>
  32ad80:	4649      	mov	r1, r9
  32ad82:	1c05      	adds	r5, r0, #0
  32ad84:	4648      	mov	r0, r9
  32ad86:	f754 ea02 	blx	27f18c <_stack+0x1ff18c>
  32ad8a:	4659      	mov	r1, fp
  32ad8c:	4681      	mov	r9, r0
  32ad8e:	4658      	mov	r0, fp
  32ad90:	f754 e9fc 	blx	27f18c <_stack+0x1ff18c>
  32ad94:	1c01      	adds	r1, r0, #0
  32ad96:	4648      	mov	r0, r9
  32ad98:	f754 e920 	blx	27efdc <_stack+0x1fefdc>
  32ad9c:	1c29      	adds	r1, r5, #0
  32ad9e:	4681      	mov	r9, r0
  32ada0:	1c28      	adds	r0, r5, #0
  32ada2:	f754 e9f4 	blx	27f18c <_stack+0x1ff18c>
  32ada6:	1c01      	adds	r1, r0, #0
  32ada8:	4648      	mov	r0, r9
  32adaa:	f754 e918 	blx	27efdc <_stack+0x1fefdc>
  32adae:	f753 ef96 	blx	27ecdc <_stack+0x1fecdc>
  32adb2:	f753 ecbe 	blx	27e730 <_stack+0x1fe730>
  32adb6:	f753 eef6 	blx	27eba4 <_stack+0x1feba4>
  32adba:	4998      	ldr	r1, [pc, #608]	(32b01c <_ZN6Player6UpdateEi+0x344>)
  32adbc:	1c05      	adds	r5, r0, #0
  32adbe:	f753 ef10 	blx	27ebe0 <_stack+0x1febe0>
  32adc2:	2800      	cmp	r0, #0
  32adc4:	d000      	beq.n	32adc8 <_ZN6Player6UpdateEi+0xf0>
  32adc6:	e1c5      	b.n	32b154 <_ZN6Player6UpdateEi+0x47c>
  32adc8:	6863      	ldr	r3, [r4, #4]
  32adca:	ad0c      	add	r5, sp, #48
  32adcc:	1c28      	adds	r0, r5, #0
  32adce:	6ddb      	ldr	r3, [r3, #92]
  32add0:	4641      	mov	r1, r8
  32add2:	4798      	blx	r3
  32add4:	9a0c      	ldr	r2, [sp, #48]
  32add6:	4b8f      	ldr	r3, [pc, #572]	(32b014 <_ZN6Player6UpdateEi+0x33c>)
  32add8:	1c20      	adds	r0, r4, #0
  32adda:	50e2      	str	r2, [r4, r3]
  32addc:	686a      	ldr	r2, [r5, #4]
  32adde:	23f8      	movs	r3, #248
  32ade0:	00db      	lsls	r3, r3, #3
  32ade2:	50e2      	str	r2, [r4, r3]
  32ade4:	68aa      	ldr	r2, [r5, #8]
  32ade6:	4b8c      	ldr	r3, [pc, #560]	(32b018 <_ZN6Player6UpdateEi+0x340>)
  32ade8:	50e2      	str	r2, [r4, r3]
  32adea:	6822      	ldr	r2, [r4, #0]
  32adec:	2388      	movs	r3, #136
  32adee:	58d3      	ldr	r3, [r2, r3]
  32adf0:	4798      	blx	r3
  32adf2:	2800      	cmp	r0, #0
  32adf4:	d008      	beq.n	32ae08 <_ZN6Player6UpdateEi+0x130>
  32adf6:	23f7      	movs	r3, #247
  32adf8:	00db      	lsls	r3, r3, #3
  32adfa:	58e2      	ldr	r2, [r4, r3]
  32adfc:	18b6      	adds	r6, r6, r2
  32adfe:	4a88      	ldr	r2, [pc, #544]	(32b020 <_ZN6Player6UpdateEi+0x348>)
  32ae00:	50e6      	str	r6, [r4, r3]
  32ae02:	4296      	cmp	r6, r2
  32ae04:	dd00      	ble.n	32ae08 <_ZN6Player6UpdateEi+0x130>
  32ae06:	e22c      	b.n	32b262 <_ZN6Player6UpdateEi+0x58a>
  32ae08:	4b86      	ldr	r3, [pc, #536]	(32b024 <_ZN6Player6UpdateEi+0x34c>)
  32ae0a:	58fb      	ldr	r3, [r7, r3]
  32ae0c:	781b      	ldrb	r3, [r3, #0]
  32ae0e:	2b00      	cmp	r3, #0
  32ae10:	d000      	beq.n	32ae14 <_ZN6Player6UpdateEi+0x13c>
  32ae12:	e15a      	b.n	32b0ca <_ZN6Player6UpdateEi+0x3f2>
  32ae14:	4b84      	ldr	r3, [pc, #528]	(32b028 <_ZN6Player6UpdateEi+0x350>)
  32ae16:	4a85      	ldr	r2, [pc, #532]	(32b02c <_ZN6Player6UpdateEi+0x354>)
  32ae18:	58e3      	ldr	r3, [r4, r3]
  32ae1a:	58ba      	ldr	r2, [r7, r2]
  32ae1c:	6013      	str	r3, [r2, #0]
  32ae1e:	f757 faf3 	bl	282408 <_ZN11Application11GetInstanceEv>
  32ae22:	4b83      	ldr	r3, [pc, #524]	(32b030 <_ZN6Player6UpdateEi+0x358>)
  32ae24:	6822      	ldr	r2, [r4, #0]
  32ae26:	4681      	mov	r9, r0
  32ae28:	58c5      	ldr	r5, [r0, r3]
  32ae2a:	2388      	movs	r3, #136
  32ae2c:	58d3      	ldr	r3, [r2, r3]
  32ae2e:	1c20      	adds	r0, r4, #0
  32ae30:	4798      	blx	r3
  32ae32:	f757 fae9 	bl	282408 <_ZN11Application11GetInstanceEv>
  32ae36:	4b7f      	ldr	r3, [pc, #508]	(32b034 <_ZN6Player6UpdateEi+0x35c>)
  32ae38:	58c0      	ldr	r0, [r0, r3]
  32ae3a:	f796 f96b 	bl	2c1114 <_ZN15CControlManager14isInTransitionEv>
  32ae3e:	2800      	cmp	r0, #0
  32ae40:	d118      	bne.n	32ae74 <_ZN6Player6UpdateEi+0x19c>
  32ae42:	4b71      	ldr	r3, [pc, #452]	(32b008 <_ZN6Player6UpdateEi+0x330>)
  32ae44:	5ce3      	ldrb	r3, [r4, r3]
  32ae46:	2b00      	cmp	r3, #0
  32ae48:	d114      	bne.n	32ae74 <_ZN6Player6UpdateEi+0x19c>
  32ae4a:	4a7b      	ldr	r2, [pc, #492]	(32b038 <_ZN6Player6UpdateEi+0x360>)
  32ae4c:	2301      	movs	r3, #1
  32ae4e:	5ca2      	ldrb	r2, [r4, r2]
  32ae50:	405a      	eors	r2, r3
  32ae52:	0612      	lsls	r2, r2, #24
  32ae54:	2a00      	cmp	r2, #0
  32ae56:	d00d      	beq.n	32ae74 <_ZN6Player6UpdateEi+0x19c>
  32ae58:	4a78      	ldr	r2, [pc, #480]	(32b03c <_ZN6Player6UpdateEi+0x364>)
  32ae5a:	5ca2      	ldrb	r2, [r4, r2]
  32ae5c:	4053      	eors	r3, r2
  32ae5e:	061b      	lsls	r3, r3, #24
  32ae60:	2b00      	cmp	r3, #0
  32ae62:	d007      	beq.n	32ae74 <_ZN6Player6UpdateEi+0x19c>
  32ae64:	23b1      	movs	r3, #177
  32ae66:	00db      	lsls	r3, r3, #3
  32ae68:	58e3      	ldr	r3, [r4, r3]
  32ae6a:	049a      	lsls	r2, r3, #18
  32ae6c:	d402      	bmi.n	32ae74 <_ZN6Player6UpdateEi+0x19c>
  32ae6e:	1c20      	adds	r0, r4, #0
  32ae70:	f7ff fe7a 	bl	32ab68 <_ZN6Player16updateLockTargetEv>
  32ae74:	6a28      	ldr	r0, [r5, #32]
  32ae76:	6803      	ldr	r3, [r0, #0]
  32ae78:	68db      	ldr	r3, [r3, #12]
  32ae7a:	4798      	blx	r3
  32ae7c:	4b70      	ldr	r3, [pc, #448]	(32b040 <_ZN6Player6UpdateEi+0x368>)
  32ae7e:	9000      	str	r0, [sp, #0]
  32ae80:	58e3      	ldr	r3, [r4, r3]
  32ae82:	1ac2      	subs	r2, r0, r3
  32ae84:	4640      	mov	r0, r8
  32ae86:	4693      	mov	fp, r2
  32ae88:	f763 fc62 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  32ae8c:	2800      	cmp	r0, #0
  32ae8e:	d007      	beq.n	32aea0 <_ZN6Player6UpdateEi+0x1c8>
  32ae90:	4d6c      	ldr	r5, [pc, #432]	(32b044 <_ZN6Player6UpdateEi+0x36c>)
  32ae92:	2392      	movs	r3, #146
  32ae94:	005b      	lsls	r3, r3, #1
  32ae96:	5961      	ldr	r1, [r4, r5]
  32ae98:	5ccb      	ldrb	r3, [r1, r3]
  32ae9a:	2b00      	cmp	r3, #0
  32ae9c:	d000      	beq.n	32aea0 <_ZN6Player6UpdateEi+0x1c8>
  32ae9e:	e166      	b.n	32b16e <_ZN6Player6UpdateEi+0x496>
  32aea0:	69e3      	ldr	r3, [r4, #28]
  32aea2:	6b1b      	ldr	r3, [r3, #48]
  32aea4:	881a      	ldrh	r2, [r3, #0]
  32aea6:	4b68      	ldr	r3, [pc, #416]	(32b048 <_ZN6Player6UpdateEi+0x370>)
  32aea8:	58fb      	ldr	r3, [r7, r3]
  32aeaa:	681b      	ldr	r3, [r3, #0]
  32aeac:	429a      	cmp	r2, r3
  32aeae:	d100      	bne.n	32aeb2 <_ZN6Player6UpdateEi+0x1da>
  32aeb0:	e179      	b.n	32b1a6 <_ZN6Player6UpdateEi+0x4ce>
  32aeb2:	23b1      	movs	r3, #177
  32aeb4:	00db      	lsls	r3, r3, #3
  32aeb6:	58e3      	ldr	r3, [r4, r3]
  32aeb8:	045a      	lsls	r2, r3, #17
  32aeba:	d500      	bpl.n	32aebe <_ZN6Player6UpdateEi+0x1e6>
  32aebc:	e17c      	b.n	32b1b8 <_ZN6Player6UpdateEi+0x4e0>
  32aebe:	4b63      	ldr	r3, [pc, #396]	(32b04c <_ZN6Player6UpdateEi+0x374>)
  32aec0:	2200      	movs	r2, #0
  32aec2:	1c20      	adds	r0, r4, #0
  32aec4:	58e3      	ldr	r3, [r4, r3]
  32aec6:	649a      	str	r2, [r3, #72]
  32aec8:	6823      	ldr	r3, [r4, #0]
  32aeca:	695b      	ldr	r3, [r3, #20]
  32aecc:	4798      	blx	r3
  32aece:	2800      	cmp	r0, #0
  32aed0:	d000      	beq.n	32aed4 <_ZN6Player6UpdateEi+0x1fc>
  32aed2:	e112      	b.n	32b0fa <_ZN6Player6UpdateEi+0x422>
  32aed4:	23b1      	movs	r3, #177
  32aed6:	00db      	lsls	r3, r3, #3
  32aed8:	58e3      	ldr	r3, [r4, r3]
  32aeda:	051a      	lsls	r2, r3, #20
  32aedc:	d500      	bpl.n	32aee0 <_ZN6Player6UpdateEi+0x208>
  32aede:	e119      	b.n	32b114 <_ZN6Player6UpdateEi+0x43c>
  32aee0:	4b5b      	ldr	r3, [pc, #364]	(32b050 <_ZN6Player6UpdateEi+0x378>)
  32aee2:	58e2      	ldr	r2, [r4, r3]
  32aee4:	2a01      	cmp	r2, #1
  32aee6:	d100      	bne.n	32aeea <_ZN6Player6UpdateEi+0x212>
  32aee8:	e1af      	b.n	32b24a <_ZN6Player6UpdateEi+0x572>
  32aeea:	4b5a      	ldr	r3, [pc, #360]	(32b054 <_ZN6Player6UpdateEi+0x37c>)
  32aeec:	5ce3      	ldrb	r3, [r4, r3]
  32aeee:	2b00      	cmp	r3, #0
  32aef0:	d100      	bne.n	32aef4 <_ZN6Player6UpdateEi+0x21c>
  32aef2:	e19a      	b.n	32b22a <_ZN6Player6UpdateEi+0x552>
  32aef4:	6960      	ldr	r0, [r4, #20]
  32aef6:	238e      	movs	r3, #142
  32aef8:	005b      	lsls	r3, r3, #1
  32aefa:	58c3      	ldr	r3, [r0, r3]
  32aefc:	07da      	lsls	r2, r3, #31
  32aefe:	d400      	bmi.n	32af02 <_ZN6Player6UpdateEi+0x22a>
  32af00:	e19e      	b.n	32b240 <_ZN6Player6UpdateEi+0x568>
  32af02:	4658      	mov	r0, fp
  32af04:	f753 ef44 	blx	27ed90 <_stack+0x1fed90>
  32af08:	1c01      	adds	r1, r0, #0
  32af0a:	1c20      	adds	r0, r4, #0
  32af0c:	f7fd fcdc 	bl	3288c8 <_ZN6Player10updateAnimEf>
  32af10:	6863      	ldr	r3, [r4, #4]
  32af12:	4640      	mov	r0, r8
  32af14:	6fdb      	ldr	r3, [r3, #124]
  32af16:	4798      	blx	r3
  32af18:	6e45      	ldr	r5, [r0, #100]
  32af1a:	2d00      	cmp	r5, #0
  32af1c:	d008      	beq.n	32af30 <_ZN6Player6UpdateEi+0x258>
  32af1e:	4b4e      	ldr	r3, [pc, #312]	(32b058 <_ZN6Player6UpdateEi+0x380>)
  32af20:	58fe      	ldr	r6, [r7, r3]
  32af22:	1c29      	adds	r1, r5, #0
  32af24:	6830      	ldr	r0, [r6, #0]
  32af26:	f241 fd45 	bl	56c9b4 <_ZN7b2World8RefilterEP7b2Shape>
  32af2a:	68ad      	ldr	r5, [r5, #8]
  32af2c:	2d00      	cmp	r5, #0
  32af2e:	d1f8      	bne.n	32af22 <_ZN6Player6UpdateEi+0x24a>
  32af30:	6862      	ldr	r2, [r4, #4]
  32af32:	23fc      	movs	r3, #252
  32af34:	4640      	mov	r0, r8
  32af36:	58d3      	ldr	r3, [r2, r3]
  32af38:	4659      	mov	r1, fp
  32af3a:	4798      	blx	r3
  32af3c:	4b3d      	ldr	r3, [pc, #244]	(32b034 <_ZN6Player6UpdateEi+0x35c>)
  32af3e:	464a      	mov	r2, r9
  32af40:	58d0      	ldr	r0, [r2, r3]
  32af42:	f796 fa55 	bl	2c13f0 <_ZN15CControlManager6updateEv>
  32af46:	8923      	ldrh	r3, [r4, #8]
  32af48:	06da      	lsls	r2, r3, #27
  32af4a:	d400      	bmi.n	32af4e <_ZN6Player6UpdateEi+0x276>
  32af4c:	e0b9      	b.n	32b0c2 <_ZN6Player6UpdateEi+0x3ea>
  32af4e:	4b3d      	ldr	r3, [pc, #244]	(32b044 <_ZN6Player6UpdateEi+0x36c>)
  32af50:	58e0      	ldr	r0, [r4, r3]
  32af52:	238c      	movs	r3, #140
  32af54:	6802      	ldr	r2, [r0, #0]
  32af56:	58d3      	ldr	r3, [r2, r3]
  32af58:	4798      	blx	r3
  32af5a:	4b40      	ldr	r3, [pc, #256]	(32b05c <_ZN6Player6UpdateEi+0x384>)
  32af5c:	50e0      	str	r0, [r4, r3]
  32af5e:	4652      	mov	r2, sl
  32af60:	58bb      	ldr	r3, [r7, r2]
  32af62:	4e3f      	ldr	r6, [pc, #252]	(32b060 <_ZN6Player6UpdateEi+0x388>)
  32af64:	681b      	ldr	r3, [r3, #0]
  32af66:	59a5      	ldr	r5, [r4, r6]
  32af68:	469a      	mov	sl, r3
  32af6a:	2d00      	cmp	r5, #0
  32af6c:	d004      	beq.n	32af78 <_ZN6Player6UpdateEi+0x2a0>
  32af6e:	4b3d      	ldr	r3, [pc, #244]	(32b064 <_ZN6Player6UpdateEi+0x38c>)
  32af70:	58e7      	ldr	r7, [r4, r3]
  32af72:	2f00      	cmp	r7, #0
  32af74:	d100      	bne.n	32af78 <_ZN6Player6UpdateEi+0x2a0>
  32af76:	e19a      	b.n	32b2ae <_ZN6Player6UpdateEi+0x5d6>
  32af78:	4650      	mov	r0, sl
  32af7a:	f78b fbf5 	bl	2b6768 <_ZNK11CHudManager10isNearShopEv>
  32af7e:	2800      	cmp	r0, #0
  32af80:	d005      	beq.n	32af8e <_ZN6Player6UpdateEi+0x2b6>
  32af82:	4650      	mov	r0, sl
  32af84:	f78b fbfe 	bl	2b6784 <_ZN11CHudManager11notNearShopEv>
  32af88:	4b35      	ldr	r3, [pc, #212]	(32b060 <_ZN6Player6UpdateEi+0x388>)
  32af8a:	2200      	movs	r2, #0
  32af8c:	50e2      	str	r2, [r4, r3]
  32af8e:	4b2c      	ldr	r3, [pc, #176]	(32b040 <_ZN6Player6UpdateEi+0x368>)
  32af90:	9a00      	ldr	r2, [sp, #0]
  32af92:	50e2      	str	r2, [r4, r3]
  32af94:	b013      	add	sp, #76
  32af96:	bc3c      	pop	{r2, r3, r4, r5}
  32af98:	4690      	mov	r8, r2
  32af9a:	4699      	mov	r9, r3
  32af9c:	46a2      	mov	sl, r4
  32af9e:	46ab      	mov	fp, r5
  32afa0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32afa2:	4d28      	ldr	r5, [pc, #160]	(32b044 <_ZN6Player6UpdateEi+0x36c>)
  32afa4:	5960      	ldr	r0, [r4, r5]
  32afa6:	f773 faad 	bl	29e504 <_ZN17GameObjectManager6isMotoEP11LevelObject>
  32afaa:	2800      	cmp	r0, #0
  32afac:	d100      	bne.n	32afb0 <_ZN6Player6UpdateEi+0x2d8>
  32afae:	e70b      	b.n	32adc8 <_ZN6Player6UpdateEi+0xf0>
  32afb0:	5960      	ldr	r0, [r4, r5]
  32afb2:	2392      	movs	r3, #146
  32afb4:	005b      	lsls	r3, r3, #1
  32afb6:	5cc3      	ldrb	r3, [r0, r3]
  32afb8:	2b00      	cmp	r3, #0
  32afba:	d100      	bne.n	32afbe <_ZN6Player6UpdateEi+0x2e6>
  32afbc:	e704      	b.n	32adc8 <_ZN6Player6UpdateEi+0xf0>
  32afbe:	f01b fac3 	bl	346548 <_ZNK7Vehicle20isCompletelyGroundedEv>
  32afc2:	2800      	cmp	r0, #0
  32afc4:	d100      	bne.n	32afc8 <_ZN6Player6UpdateEi+0x2f0>
  32afc6:	e6ff      	b.n	32adc8 <_ZN6Player6UpdateEi+0xf0>
  32afc8:	f025 ff50 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  32afcc:	2100      	movs	r1, #0
  32afce:	f025 fdf1 	bl	350bb4 <_ZN13CameraManager14updateUpVectorEf>
  32afd2:	5963      	ldr	r3, [r4, r5]
  32afd4:	2296      	movs	r2, #150
  32afd6:	0052      	lsls	r2, r2, #1
  32afd8:	469b      	mov	fp, r3
  32afda:	681b      	ldr	r3, [r3, #0]
  32afdc:	4640      	mov	r0, r8
  32afde:	4691      	mov	r9, r2
  32afe0:	589b      	ldr	r3, [r3, r2]
  32afe2:	9300      	str	r3, [sp, #0]
  32afe4:	6863      	ldr	r3, [r4, #4]
  32afe6:	6fdb      	ldr	r3, [r3, #124]
  32afe8:	4798      	blx	r3
  32afea:	2101      	movs	r1, #1
  32afec:	1c02      	adds	r2, r0, #0
  32afee:	9b00      	ldr	r3, [sp, #0]
  32aff0:	4658      	mov	r0, fp
  32aff2:	4798      	blx	r3
  32aff4:	2800      	cmp	r0, #0
  32aff6:	d100      	bne.n	32affa <_ZN6Player6UpdateEi+0x322>
  32aff8:	e145      	b.n	32b286 <_ZN6Player6UpdateEi+0x5ae>
  32affa:	1c20      	adds	r0, r4, #0
  32affc:	2101      	movs	r1, #1
  32affe:	f7fe fa55 	bl	3294ac <_ZN6Player11stopDrivingEb>
  32b002:	e6e1      	b.n	32adc8 <_ZN6Player6UpdateEi+0xf0>
  32b004:	00348e8c 	.word	0x00348e8c
  32b008:	00000669 	.word	0x00000669
  32b00c:	000034a4 	.word	0x000034a4
  32b010:	00002fec 	.word	0x00002fec
  32b014:	000007bc 	.word	0x000007bc
  32b018:	000007c4 	.word	0x000007c4
  32b01c:	43960000 	.word	0x43960000
  32b020:	0000ea60 	.word	0x0000ea60
  32b024:	00002958 	.word	0x00002958
  32b028:	0000057c 	.word	0x0000057c
  32b02c:	00002398 	.word	0x00002398
  32b030:	000179bc 	.word	0x000179bc
  32b034:	000179e4 	.word	0x000179e4
  32b038:	00000459 	.word	0x00000459
  32b03c:	0000045a 	.word	0x0000045a
  32b040:	0000072c 	.word	0x0000072c
  32b044:	0000055c 	.word	0x0000055c
  32b048:	00003674 	.word	0x00003674
  32b04c:	00000554 	.word	0x00000554
  32b050:	0000079c 	.word	0x0000079c
  32b054:	00000714 	.word	0x00000714
  32b058:	000012ac 	.word	0x000012ac
  32b05c:	00000744 	.word	0x00000744
  32b060:	0000070c 	.word	0x0000070c
  32b064:	00000704 	.word	0x00000704
  32b068:	4abf      	ldr	r2, [pc, #764]	(32b368 <_ZN6Player6UpdateEi+0x690>)
  32b06a:	2301      	movs	r3, #1
  32b06c:	5ca2      	ldrb	r2, [r4, r2]
  32b06e:	405a      	eors	r2, r3
  32b070:	0612      	lsls	r2, r2, #24
  32b072:	2a00      	cmp	r2, #0
  32b074:	d100      	bne.n	32b078 <_ZN6Player6UpdateEi+0x3a0>
  32b076:	e64a      	b.n	32ad0e <_ZN6Player6UpdateEi+0x36>
  32b078:	4abc      	ldr	r2, [pc, #752]	(32b36c <_ZN6Player6UpdateEi+0x694>)
  32b07a:	5ca2      	ldrb	r2, [r4, r2]
  32b07c:	4053      	eors	r3, r2
  32b07e:	061b      	lsls	r3, r3, #24
  32b080:	2b00      	cmp	r3, #0
  32b082:	d100      	bne.n	32b086 <_ZN6Player6UpdateEi+0x3ae>
  32b084:	e643      	b.n	32ad0e <_ZN6Player6UpdateEi+0x36>
  32b086:	4bba      	ldr	r3, [pc, #744]	(32b370 <_ZN6Player6UpdateEi+0x698>)
  32b088:	5ce3      	ldrb	r3, [r4, r3]
  32b08a:	2b00      	cmp	r3, #0
  32b08c:	d000      	beq.n	32b090 <_ZN6Player6UpdateEi+0x3b8>
  32b08e:	e63e      	b.n	32ad0e <_ZN6Player6UpdateEi+0x36>
  32b090:	6822      	ldr	r2, [r4, #0]
  32b092:	2388      	movs	r3, #136
  32b094:	1c20      	adds	r0, r4, #0
  32b096:	58d3      	ldr	r3, [r2, r3]
  32b098:	4798      	blx	r3
  32b09a:	2800      	cmp	r0, #0
  32b09c:	d000      	beq.n	32b0a0 <_ZN6Player6UpdateEi+0x3c8>
  32b09e:	e636      	b.n	32ad0e <_ZN6Player6UpdateEi+0x36>
  32b0a0:	4bb4      	ldr	r3, [pc, #720]	(32b374 <_ZN6Player6UpdateEi+0x69c>)
  32b0a2:	5ce3      	ldrb	r3, [r4, r3]
  32b0a4:	2b00      	cmp	r3, #0
  32b0a6:	d105      	bne.n	32b0b4 <_ZN6Player6UpdateEi+0x3dc>
  32b0a8:	4bb3      	ldr	r3, [pc, #716]	(32b378 <_ZN6Player6UpdateEi+0x6a0>)
  32b0aa:	58e2      	ldr	r2, [r4, r3]
  32b0ac:	2382      	movs	r3, #130
  32b0ae:	421a      	tst	r2, r3
  32b0b0:	d100      	bne.n	32b0b4 <_ZN6Player6UpdateEi+0x3dc>
  32b0b2:	e62c      	b.n	32ad0e <_ZN6Player6UpdateEi+0x36>
  32b0b4:	4bb1      	ldr	r3, [pc, #708]	(32b37c <_ZN6Player6UpdateEi+0x6a4>)
  32b0b6:	469a      	mov	sl, r3
  32b0b8:	58fb      	ldr	r3, [r7, r3]
  32b0ba:	6818      	ldr	r0, [r3, #0]
  32b0bc:	f78b fb1a 	bl	2b66f4 <_ZN11CHudManager10showSprintEv>
  32b0c0:	e62c      	b.n	32ad1c <_ZN6Player6UpdateEi+0x44>
  32b0c2:	1c20      	adds	r0, r4, #0
  32b0c4:	f7ff fb6c 	bl	32a7a0 <_ZN6Player8SetSpeedEv>
  32b0c8:	e749      	b.n	32af5e <_ZN6Player6UpdateEi+0x286>
  32b0ca:	4aad      	ldr	r2, [pc, #692]	(32b380 <_ZN6Player6UpdateEi+0x6a8>)
  32b0cc:	49ad      	ldr	r1, [pc, #692]	(32b384 <_ZN6Player6UpdateEi+0x6ac>)
  32b0ce:	58bb      	ldr	r3, [r7, r2]
  32b0d0:	681b      	ldr	r3, [r3, #0]
  32b0d2:	5063      	str	r3, [r4, r1]
  32b0d4:	e6a1      	b.n	32ae1a <_ZN6Player6UpdateEi+0x142>
  32b0d6:	4bac      	ldr	r3, [pc, #688]	(32b388 <_ZN6Player6UpdateEi+0x6b0>)
  32b0d8:	2200      	movs	r2, #0
  32b0da:	1c30      	adds	r0, r6, #0
  32b0dc:	58e3      	ldr	r3, [r4, r3]
  32b0de:	649a      	str	r2, [r3, #72]
  32b0e0:	f753 ee56 	blx	27ed90 <_stack+0x1fed90>
  32b0e4:	1c01      	adds	r1, r0, #0
  32b0e6:	1c20      	adds	r0, r4, #0
  32b0e8:	f7fd fbee 	bl	3288c8 <_ZN6Player10updateAnimEf>
  32b0ec:	6862      	ldr	r2, [r4, #4]
  32b0ee:	23fc      	movs	r3, #252
  32b0f0:	4640      	mov	r0, r8
  32b0f2:	58d3      	ldr	r3, [r2, r3]
  32b0f4:	1c31      	adds	r1, r6, #0
  32b0f6:	4798      	blx	r3
  32b0f8:	e74c      	b.n	32af94 <_ZN6Player6UpdateEi+0x2bc>
  32b0fa:	4658      	mov	r0, fp
  32b0fc:	f753 ee48 	blx	27ed90 <_stack+0x1fed90>
  32b100:	1c01      	adds	r1, r0, #0
  32b102:	1c20      	adds	r0, r4, #0
  32b104:	f7fd fbe0 	bl	3288c8 <_ZN6Player10updateAnimEf>
  32b108:	23b1      	movs	r3, #177
  32b10a:	00db      	lsls	r3, r3, #3
  32b10c:	58e3      	ldr	r3, [r4, r3]
  32b10e:	051a      	lsls	r2, r3, #20
  32b110:	d400      	bmi.n	32b114 <_ZN6Player6UpdateEi+0x43c>
  32b112:	e6e5      	b.n	32aee0 <_ZN6Player6UpdateEi+0x208>
  32b114:	4b9d      	ldr	r3, [pc, #628]	(32b38c <_ZN6Player6UpdateEi+0x6b4>)
  32b116:	58e3      	ldr	r3, [r4, r3]
  32b118:	2b00      	cmp	r3, #0
  32b11a:	d100      	bne.n	32b11e <_ZN6Player6UpdateEi+0x446>
  32b11c:	e70e      	b.n	32af3c <_ZN6Player6UpdateEi+0x264>
  32b11e:	6962      	ldr	r2, [r4, #20]
  32b120:	238e      	movs	r3, #142
  32b122:	005b      	lsls	r3, r3, #1
  32b124:	58d1      	ldr	r1, [r2, r3]
  32b126:	2201      	movs	r2, #1
  32b128:	4211      	tst	r1, r2
  32b12a:	d100      	bne.n	32b12e <_ZN6Player6UpdateEi+0x456>
  32b12c:	e706      	b.n	32af3c <_ZN6Player6UpdateEi+0x264>
  32b12e:	21bd      	movs	r1, #189
  32b130:	0089      	lsls	r1, r1, #2
  32b132:	5860      	ldr	r0, [r4, r1]
  32b134:	58c3      	ldr	r3, [r0, r3]
  32b136:	4213      	tst	r3, r2
  32b138:	d100      	bne.n	32b13c <_ZN6Player6UpdateEi+0x464>
  32b13a:	e6ff      	b.n	32af3c <_ZN6Player6UpdateEi+0x264>
  32b13c:	6803      	ldr	r3, [r0, #0]
  32b13e:	2100      	movs	r1, #0
  32b140:	6c9b      	ldr	r3, [r3, #72]
  32b142:	4798      	blx	r3
  32b144:	e6fa      	b.n	32af3c <_ZN6Player6UpdateEi+0x264>
  32b146:	4b92      	ldr	r3, [pc, #584]	(32b390 <_ZN6Player6UpdateEi+0x6b8>)
  32b148:	2105      	movs	r1, #5
  32b14a:	58fb      	ldr	r3, [r7, r3]
  32b14c:	6818      	ldr	r0, [r3, #0]
  32b14e:	f7a2 f911 	bl	2cd374 <_ZN18AchievementManager17recordWantedLevelEi>
  32b152:	e5f7      	b.n	32ad44 <_ZN6Player6UpdateEi+0x6c>
  32b154:	1c28      	adds	r0, r5, #0
  32b156:	2100      	movs	r1, #0
  32b158:	f753 eb6e 	blx	27e838 <_stack+0x1fe838>
  32b15c:	2800      	cmp	r0, #0
  32b15e:	d100      	bne.n	32b162 <_ZN6Player6UpdateEi+0x48a>
  32b160:	e632      	b.n	32adc8 <_ZN6Player6UpdateEi+0xf0>
  32b162:	1c20      	adds	r0, r4, #0
  32b164:	1c29      	adds	r1, r5, #0
  32b166:	2200      	movs	r2, #0
  32b168:	f7fd f818 	bl	32819c <_ZN6Player20addDistanceTravelledEfi>
  32b16c:	e62c      	b.n	32adc8 <_ZN6Player6UpdateEi+0xf0>
  32b16e:	680b      	ldr	r3, [r1, #0]
  32b170:	ae09      	add	r6, sp, #36
  32b172:	1c30      	adds	r0, r6, #0
  32b174:	6ddb      	ldr	r3, [r3, #92]
  32b176:	4798      	blx	r3
  32b178:	4b86      	ldr	r3, [pc, #536]	(32b394 <_ZN6Player6UpdateEi+0x6bc>)
  32b17a:	5965      	ldr	r5, [r4, r5]
  32b17c:	68b6      	ldr	r6, [r6, #8]
  32b17e:	58fa      	ldr	r2, [r7, r3]
  32b180:	2324      	movs	r3, #36
  32b182:	5ceb      	ldrb	r3, [r5, r3]
  32b184:	56d3      	ldrsb	r3, [r2, r3]
  32b186:	2b04      	cmp	r3, #4
  32b188:	d135      	bne.n	32b1f6 <_ZN6Player6UpdateEi+0x51e>
  32b18a:	1c30      	adds	r0, r6, #0
  32b18c:	4982      	ldr	r1, [pc, #520]	(32b398 <_ZN6Player6UpdateEi+0x6c0>)
  32b18e:	f753 ed28 	blx	27ebe0 <_stack+0x1febe0>
  32b192:	2800      	cmp	r0, #0
  32b194:	d02f      	beq.n	32b1f6 <_ZN6Player6UpdateEi+0x51e>
  32b196:	6823      	ldr	r3, [r4, #0]
  32b198:	1c20      	adds	r0, r4, #0
  32b19a:	2101      	movs	r1, #1
  32b19c:	6bdd      	ldr	r5, [r3, #60]
  32b19e:	2205      	movs	r2, #5
  32b1a0:	2300      	movs	r3, #0
  32b1a2:	47a8      	blx	r5
  32b1a4:	e67c      	b.n	32aea0 <_ZN6Player6UpdateEi+0x1c8>
  32b1a6:	4b77      	ldr	r3, [pc, #476]	(32b384 <_ZN6Player6UpdateEi+0x6ac>)
  32b1a8:	2200      	movs	r2, #0
  32b1aa:	50e2      	str	r2, [r4, r3]
  32b1ac:	23b1      	movs	r3, #177
  32b1ae:	00db      	lsls	r3, r3, #3
  32b1b0:	58e3      	ldr	r3, [r4, r3]
  32b1b2:	045a      	lsls	r2, r3, #17
  32b1b4:	d400      	bmi.n	32b1b8 <_ZN6Player6UpdateEi+0x4e0>
  32b1b6:	e682      	b.n	32aebe <_ZN6Player6UpdateEi+0x1e6>
  32b1b8:	049a      	lsls	r2, r3, #18
  32b1ba:	d500      	bpl.n	32b1be <_ZN6Player6UpdateEi+0x4e6>
  32b1bc:	e67f      	b.n	32aebe <_ZN6Player6UpdateEi+0x1e6>
  32b1be:	6862      	ldr	r2, [r4, #4]
  32b1c0:	23ba      	movs	r3, #186
  32b1c2:	005b      	lsls	r3, r3, #1
  32b1c4:	58d3      	ldr	r3, [r2, r3]
  32b1c6:	4640      	mov	r0, r8
  32b1c8:	4798      	blx	r3
  32b1ca:	2800      	cmp	r0, #0
  32b1cc:	d000      	beq.n	32b1d0 <_ZN6Player6UpdateEi+0x4f8>
  32b1ce:	e676      	b.n	32aebe <_ZN6Player6UpdateEi+0x1e6>
  32b1d0:	f75d fa24 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  32b1d4:	2100      	movs	r1, #0
  32b1d6:	f79e fe61 	bl	2c9e9c <_ZN18WantedLevelManager16forceWantedLevelEi>
  32b1da:	e670      	b.n	32aebe <_ZN6Player6UpdateEi+0x1e6>
  32b1dc:	049a      	lsls	r2, r3, #18
  32b1de:	d500      	bpl.n	32b1e2 <_ZN6Player6UpdateEi+0x50a>
  32b1e0:	e5aa      	b.n	32ad38 <_ZN6Player6UpdateEi+0x60>
  32b1e2:	6862      	ldr	r2, [r4, #4]
  32b1e4:	23ba      	movs	r3, #186
  32b1e6:	005b      	lsls	r3, r3, #1
  32b1e8:	58d3      	ldr	r3, [r2, r3]
  32b1ea:	4640      	mov	r0, r8
  32b1ec:	4798      	blx	r3
  32b1ee:	2800      	cmp	r0, #0
  32b1f0:	d100      	bne.n	32b1f4 <_ZN6Player6UpdateEi+0x51c>
  32b1f2:	e5a7      	b.n	32ad44 <_ZN6Player6UpdateEi+0x6c>
  32b1f4:	e5a0      	b.n	32ad38 <_ZN6Player6UpdateEi+0x60>
  32b1f6:	1c28      	adds	r0, r5, #0
  32b1f8:	f01b f97a 	bl	3464f0 <_ZNK7Vehicle12isLowVehicleEv>
  32b1fc:	2800      	cmp	r0, #0
  32b1fe:	d005      	beq.n	32b20c <_ZN6Player6UpdateEi+0x534>
  32b200:	1c30      	adds	r0, r6, #0
  32b202:	4965      	ldr	r1, [pc, #404]	(32b398 <_ZN6Player6UpdateEi+0x6c0>)
  32b204:	f753 ecec 	blx	27ebe0 <_stack+0x1febe0>
  32b208:	2800      	cmp	r0, #0
  32b20a:	d1c4      	bne.n	32b196 <_ZN6Player6UpdateEi+0x4be>
  32b20c:	4b5f      	ldr	r3, [pc, #380]	(32b38c <_ZN6Player6UpdateEi+0x6b4>)
  32b20e:	58e0      	ldr	r0, [r4, r3]
  32b210:	f01b f972 	bl	3464f8 <_ZNK7Vehicle11isHiVehicleEv>
  32b214:	2800      	cmp	r0, #0
  32b216:	d100      	bne.n	32b21a <_ZN6Player6UpdateEi+0x542>
  32b218:	e642      	b.n	32aea0 <_ZN6Player6UpdateEi+0x1c8>
  32b21a:	1c30      	adds	r0, r6, #0
  32b21c:	495e      	ldr	r1, [pc, #376]	(32b398 <_ZN6Player6UpdateEi+0x6c0>)
  32b21e:	f753 ece0 	blx	27ebe0 <_stack+0x1febe0>
  32b222:	2800      	cmp	r0, #0
  32b224:	d100      	bne.n	32b228 <_ZN6Player6UpdateEi+0x550>
  32b226:	e63b      	b.n	32aea0 <_ZN6Player6UpdateEi+0x1c8>
  32b228:	e7b5      	b.n	32b196 <_ZN6Player6UpdateEi+0x4be>
  32b22a:	6823      	ldr	r3, [r4, #0]
  32b22c:	1c20      	adds	r0, r4, #0
  32b22e:	6d5b      	ldr	r3, [r3, #84]
  32b230:	4798      	blx	r3
  32b232:	6960      	ldr	r0, [r4, #20]
  32b234:	238e      	movs	r3, #142
  32b236:	005b      	lsls	r3, r3, #1
  32b238:	58c3      	ldr	r3, [r0, r3]
  32b23a:	07da      	lsls	r2, r3, #31
  32b23c:	d500      	bpl.n	32b240 <_ZN6Player6UpdateEi+0x568>
  32b23e:	e660      	b.n	32af02 <_ZN6Player6UpdateEi+0x22a>
  32b240:	6803      	ldr	r3, [r0, #0]
  32b242:	2101      	movs	r1, #1
  32b244:	6c9b      	ldr	r3, [r3, #72]
  32b246:	4798      	blx	r3
  32b248:	e65b      	b.n	32af02 <_ZN6Player6UpdateEi+0x22a>
  32b24a:	4a54      	ldr	r2, [pc, #336]	(32b39c <_ZN6Player6UpdateEi+0x6c4>)
  32b24c:	5ca2      	ldrb	r2, [r4, r2]
  32b24e:	2a00      	cmp	r2, #0
  32b250:	d100      	bne.n	32b254 <_ZN6Player6UpdateEi+0x57c>
  32b252:	e64a      	b.n	32aeea <_ZN6Player6UpdateEi+0x212>
  32b254:	2202      	movs	r2, #2
  32b256:	50e2      	str	r2, [r4, r3]
  32b258:	6823      	ldr	r3, [r4, #0]
  32b25a:	1c20      	adds	r0, r4, #0
  32b25c:	6fdb      	ldr	r3, [r3, #124]
  32b25e:	4798      	blx	r3
  32b260:	e643      	b.n	32aeea <_ZN6Player6UpdateEi+0x212>
  32b262:	2200      	movs	r2, #0
  32b264:	50e2      	str	r2, [r4, r3]
  32b266:	4b4a      	ldr	r3, [pc, #296]	(32b390 <_ZN6Player6UpdateEi+0x6b8>)
  32b268:	2101      	movs	r1, #1
  32b26a:	58fb      	ldr	r3, [r7, r3]
  32b26c:	6818      	ldr	r0, [r3, #0]
  32b26e:	f7a2 f9a5 	bl	2cd5bc <_ZN18AchievementManager17recordTimeInCoverEi>
  32b272:	e5c9      	b.n	32ae08 <_ZN6Player6UpdateEi+0x130>
  32b274:	f02a fe32 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  32b278:	2201      	movs	r2, #1
  32b27a:	2113      	movs	r1, #19
  32b27c:	4252      	negs	r2, r2
  32b27e:	2300      	movs	r3, #0
  32b280:	f029 fff8 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  32b284:	e552      	b.n	32ad2c <_ZN6Player6UpdateEi+0x54>
  32b286:	5965      	ldr	r5, [r4, r5]
  32b288:	464a      	mov	r2, r9
  32b28a:	4640      	mov	r0, r8
  32b28c:	682b      	ldr	r3, [r5, #0]
  32b28e:	589b      	ldr	r3, [r3, r2]
  32b290:	4699      	mov	r9, r3
  32b292:	6863      	ldr	r3, [r4, #4]
  32b294:	6fdb      	ldr	r3, [r3, #124]
  32b296:	4798      	blx	r3
  32b298:	2100      	movs	r1, #0
  32b29a:	1c02      	adds	r2, r0, #0
  32b29c:	1c28      	adds	r0, r5, #0
  32b29e:	47c8      	blx	r9
  32b2a0:	2800      	cmp	r0, #0
  32b2a2:	d04e      	beq.n	32b342 <_ZN6Player6UpdateEi+0x66a>
  32b2a4:	1c20      	adds	r0, r4, #0
  32b2a6:	2100      	movs	r1, #0
  32b2a8:	f7fe f900 	bl	3294ac <_ZN6Player11stopDrivingEb>
  32b2ac:	e58c      	b.n	32adc8 <_ZN6Player6UpdateEi+0xf0>
  32b2ae:	6ce8      	ldr	r0, [r5, #76]
  32b2b0:	1c03      	adds	r3, r0, #0
  32b2b2:	4358      	muls	r0, r3
  32b2b4:	f753 ed6c 	blx	27ed90 <_stack+0x1fed90>
  32b2b8:	9001      	str	r0, [sp, #4]
  32b2ba:	682b      	ldr	r3, [r5, #0]
  32b2bc:	aa06      	add	r2, sp, #24
  32b2be:	1c10      	adds	r0, r2, #0
  32b2c0:	1c29      	adds	r1, r5, #0
  32b2c2:	6ddb      	ldr	r3, [r3, #92]
  32b2c4:	4691      	mov	r9, r2
  32b2c6:	4798      	blx	r3
  32b2c8:	6863      	ldr	r3, [r4, #4]
  32b2ca:	ad03      	add	r5, sp, #12
  32b2cc:	1c28      	adds	r0, r5, #0
  32b2ce:	6ddb      	ldr	r3, [r3, #92]
  32b2d0:	4641      	mov	r1, r8
  32b2d2:	4798      	blx	r3
  32b2d4:	9903      	ldr	r1, [sp, #12]
  32b2d6:	9806      	ldr	r0, [sp, #24]
  32b2d8:	f753 eae4 	blx	27e8a4 <_stack+0x1fe8a4>
  32b2dc:	464b      	mov	r3, r9
  32b2de:	4680      	mov	r8, r0
  32b2e0:	6869      	ldr	r1, [r5, #4]
  32b2e2:	6858      	ldr	r0, [r3, #4]
  32b2e4:	f753 eade 	blx	27e8a4 <_stack+0x1fe8a4>
  32b2e8:	464a      	mov	r2, r9
  32b2ea:	4683      	mov	fp, r0
  32b2ec:	68a9      	ldr	r1, [r5, #8]
  32b2ee:	6890      	ldr	r0, [r2, #8]
  32b2f0:	f753 ead8 	blx	27e8a4 <_stack+0x1fe8a4>
  32b2f4:	4641      	mov	r1, r8
  32b2f6:	1c05      	adds	r5, r0, #0
  32b2f8:	4640      	mov	r0, r8
  32b2fa:	f753 ef48 	blx	27f18c <_stack+0x1ff18c>
  32b2fe:	4659      	mov	r1, fp
  32b300:	4680      	mov	r8, r0
  32b302:	4658      	mov	r0, fp
  32b304:	f753 ef42 	blx	27f18c <_stack+0x1ff18c>
  32b308:	1c01      	adds	r1, r0, #0
  32b30a:	4640      	mov	r0, r8
  32b30c:	f753 ee66 	blx	27efdc <_stack+0x1fefdc>
  32b310:	1c29      	adds	r1, r5, #0
  32b312:	4680      	mov	r8, r0
  32b314:	1c28      	adds	r0, r5, #0
  32b316:	f753 ef3a 	blx	27f18c <_stack+0x1ff18c>
  32b31a:	1c01      	adds	r1, r0, #0
  32b31c:	4640      	mov	r0, r8
  32b31e:	f753 ee5e 	blx	27efdc <_stack+0x1fefdc>
  32b322:	1c01      	adds	r1, r0, #0
  32b324:	9801      	ldr	r0, [sp, #4]
  32b326:	f753 ea88 	blx	27e838 <_stack+0x1fe838>
  32b32a:	2800      	cmp	r0, #0
  32b32c:	d010      	beq.n	32b350 <_ZN6Player6UpdateEi+0x678>
  32b32e:	4650      	mov	r0, sl
  32b330:	f78b fa1a 	bl	2b6768 <_ZNK11CHudManager10isNearShopEv>
  32b334:	2800      	cmp	r0, #0
  32b336:	d000      	beq.n	32b33a <_ZN6Player6UpdateEi+0x662>
  32b338:	e629      	b.n	32af8e <_ZN6Player6UpdateEi+0x2b6>
  32b33a:	4650      	mov	r0, sl
  32b33c:	f78b fa2e 	bl	2b679c <_ZN11CHudManager8nearShopEv>
  32b340:	e625      	b.n	32af8e <_ZN6Player6UpdateEi+0x2b6>
  32b342:	4b17      	ldr	r3, [pc, #92]	(32b3a0 <_ZN6Player6UpdateEi+0x6c8>)
  32b344:	4640      	mov	r0, r8
  32b346:	58fb      	ldr	r3, [r7, r3]
  32b348:	8819      	ldrh	r1, [r3, #0]
  32b34a:	f7eb f9ed 	bl	316728 <_ZN9Character25teleportToNearestTriangleEt>
  32b34e:	e53b      	b.n	32adc8 <_ZN6Player6UpdateEi+0xf0>
  32b350:	4650      	mov	r0, sl
  32b352:	f78b fa09 	bl	2b6768 <_ZNK11CHudManager10isNearShopEv>
  32b356:	2800      	cmp	r0, #0
  32b358:	d100      	bne.n	32b35c <_ZN6Player6UpdateEi+0x684>
  32b35a:	e618      	b.n	32af8e <_ZN6Player6UpdateEi+0x2b6>
  32b35c:	4650      	mov	r0, sl
  32b35e:	f78b fa11 	bl	2b6784 <_ZN11CHudManager11notNearShopEv>
  32b362:	51a7      	str	r7, [r4, r6]
  32b364:	e613      	b.n	32af8e <_ZN6Player6UpdateEi+0x2b6>
  32b366:	46c0      	nop			(mov r8, r8)
  32b368:	00000459 	.word	0x00000459
  32b36c:	0000045a 	.word	0x0000045a
  32b370:	000006f4 	.word	0x000006f4
  32b374:	0000071c 	.word	0x0000071c
  32b378:	00000464 	.word	0x00000464
  32b37c:	000034a4 	.word	0x000034a4
  32b380:	00002398 	.word	0x00002398
  32b384:	0000057c 	.word	0x0000057c
  32b388:	00000554 	.word	0x00000554
  32b38c:	0000055c 	.word	0x0000055c
  32b390:	00000950 	.word	0x00000950
  32b394:	000005a4 	.word	0x000005a4
  32b398:	43480000 	.word	0x43480000
  32b39c:	0000064c 	.word	0x0000064c
  32b3a0:	00001b2c 	.word	0x00001b2c
