/* _ZN7Mission6updateEi
 * Mission::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66626
 * Address: 0x002e4f59  Size: 0x288
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission
 * Source file candidate: Mission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66626
 * Status: analysis listing
 */

002e4f58 <_ZN7Mission6updateEi>:
  2e4f58:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2e4f5a:	4d9d      	ldr	r5, [pc, #628]	(2e51d0 <_ZN7Mission6updateEi+0x278>)
  2e4f5c:	6883      	ldr	r3, [r0, #8]
  2e4f5e:	1c04      	adds	r4, r0, #0
  2e4f60:	447d      	add	r5, pc
  2e4f62:	1c0f      	adds	r7, r1, #0
  2e4f64:	2b00      	cmp	r3, #0
  2e4f66:	dd01      	ble.n	2e4f6c <_ZN7Mission6updateEi+0x14>
  2e4f68:	1a5b      	subs	r3, r3, r1
  2e4f6a:	6083      	str	r3, [r0, #8]
  2e4f6c:	69e3      	ldr	r3, [r4, #28]
  2e4f6e:	2b05      	cmp	r3, #5
  2e4f70:	d90e      	bls.n	2e4f90 <_ZN7Mission6updateEi+0x38>
  2e4f72:	6963      	ldr	r3, [r4, #20]
  2e4f74:	2b00      	cmp	r3, #0
  2e4f76:	db0a      	blt.n	2e4f8e <_ZN7Mission6updateEi+0x36>
  2e4f78:	68e3      	ldr	r3, [r4, #12]
  2e4f7a:	2b00      	cmp	r3, #0
  2e4f7c:	dd02      	ble.n	2e4f84 <_ZN7Mission6updateEi+0x2c>
  2e4f7e:	68a3      	ldr	r3, [r4, #8]
  2e4f80:	2b00      	cmp	r3, #0
  2e4f82:	dc04      	bgt.n	2e4f8e <_ZN7Mission6updateEi+0x36>
  2e4f84:	2101      	movs	r1, #1
  2e4f86:	1c20      	adds	r0, r4, #0
  2e4f88:	4249      	negs	r1, r1
  2e4f8a:	f7ff fe7b 	bl	2e4c84 <_ZN7Mission14setTextToPrintEi>
  2e4f8e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2e4f90:	4a90      	ldr	r2, [pc, #576]	(2e51d4 <_ZN7Mission6updateEi+0x27c>)
  2e4f92:	009b      	lsls	r3, r3, #2
  2e4f94:	18aa      	adds	r2, r5, r2
  2e4f96:	58d3      	ldr	r3, [r2, r3]
  2e4f98:	189a      	adds	r2, r3, r2
  2e4f9a:	4697      	mov	pc, r2
  2e4f9c:	68e3      	ldr	r3, [r4, #12]
  2e4f9e:	2b00      	cmp	r3, #0
  2e4fa0:	dd08      	ble.n	2e4fb4 <_ZN7Mission6updateEi+0x5c>
  2e4fa2:	68a3      	ldr	r3, [r4, #8]
  2e4fa4:	2b00      	cmp	r3, #0
  2e4fa6:	dd05      	ble.n	2e4fb4 <_ZN7Mission6updateEi+0x5c>
  2e4fa8:	f023 feee 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e4fac:	f021 fece 	bl	306d4c <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  2e4fb0:	2800      	cmp	r0, #0
  2e4fb2:	d0de      	beq.n	2e4f72 <_ZN7Mission6updateEi+0x1a>
  2e4fb4:	2300      	movs	r3, #0
  2e4fb6:	61e3      	str	r3, [r4, #28]
  2e4fb8:	f79f fff0 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2e4fbc:	2501      	movs	r5, #1
  2e4fbe:	2388      	movs	r3, #136
  2e4fc0:	58e1      	ldr	r1, [r4, r3]
  2e4fc2:	426d      	negs	r5, r5
  2e4fc4:	f089 fd78 	bl	36eab8 <_ZN12SoundManager16setJustSfxVolumeEf>
  2e4fc8:	1c29      	adds	r1, r5, #0
  2e4fca:	6065      	str	r5, [r4, #4]
  2e4fcc:	1c20      	adds	r0, r4, #0
  2e4fce:	f7ff fe59 	bl	2e4c84 <_ZN7Mission14setTextToPrintEi>
  2e4fd2:	f070 ff83 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e4fd6:	210b      	movs	r1, #11
  2e4fd8:	1c2a      	adds	r2, r5, #0
  2e4fda:	2300      	movs	r3, #0
  2e4fdc:	f070 f94a 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2e4fe0:	e7c7      	b.n	2e4f72 <_ZN7Mission6updateEi+0x1a>
  2e4fe2:	68a3      	ldr	r3, [r4, #8]
  2e4fe4:	2b00      	cmp	r3, #0
  2e4fe6:	dd05      	ble.n	2e4ff4 <_ZN7Mission6updateEi+0x9c>
  2e4fe8:	f023 fece 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e4fec:	f021 feae 	bl	306d4c <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  2e4ff0:	2800      	cmp	r0, #0
  2e4ff2:	d0be      	beq.n	2e4f72 <_ZN7Mission6updateEi+0x1a>
  2e4ff4:	4b78      	ldr	r3, [pc, #480]	(2e51d8 <_ZN7Mission6updateEi+0x280>)
  2e4ff6:	6961      	ldr	r1, [r4, #20]
  2e4ff8:	60a3      	str	r3, [r4, #8]
  2e4ffa:	60e3      	str	r3, [r4, #12]
  2e4ffc:	4b77      	ldr	r3, [pc, #476]	(2e51dc <_ZN7Mission6updateEi+0x284>)
  2e4ffe:	58eb      	ldr	r3, [r5, r3]
  2e5000:	681a      	ldr	r2, [r3, #0]
  2e5002:	23c4      	movs	r3, #196
  2e5004:	58d0      	ldr	r0, [r2, r3]
  2e5006:	2201      	movs	r2, #1
  2e5008:	230c      	movs	r3, #12
  2e500a:	4252      	negs	r2, r2
  2e500c:	f7d6 fa12 	bl	2bb434 <_ZN7Message10setMessageEiiN11MenuManager5eTextE>
  2e5010:	2302      	movs	r3, #2
  2e5012:	61e3      	str	r3, [r4, #28]
  2e5014:	e7ad      	b.n	2e4f72 <_ZN7Mission6updateEi+0x1a>
  2e5016:	68a3      	ldr	r3, [r4, #8]
  2e5018:	2b00      	cmp	r3, #0
  2e501a:	dd05      	ble.n	2e5028 <_ZN7Mission6updateEi+0xd0>
  2e501c:	f023 feb4 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e5020:	f021 fe94 	bl	306d4c <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  2e5024:	2800      	cmp	r0, #0
  2e5026:	d0a4      	beq.n	2e4f72 <_ZN7Mission6updateEi+0x1a>
  2e5028:	2300      	movs	r3, #0
  2e502a:	60a3      	str	r3, [r4, #8]
  2e502c:	60e3      	str	r3, [r4, #12]
  2e502e:	f070 ff55 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e5032:	2681      	movs	r6, #129
  2e5034:	00b6      	lsls	r6, r6, #2
  2e5036:	5983      	ldr	r3, [r0, r6]
  2e5038:	2b03      	cmp	r3, #3
  2e503a:	d000      	beq.n	2e503e <_ZN7Mission6updateEi+0xe6>
  2e503c:	e09c      	b.n	2e5178 <_ZN7Mission6updateEi+0x220>
  2e503e:	2304      	movs	r3, #4
  2e5040:	61e3      	str	r3, [r4, #28]
  2e5042:	f023 fea1 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e5046:	1c06      	adds	r6, r0, #0
  2e5048:	f023 fe9e 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e504c:	6941      	ldr	r1, [r0, #20]
  2e504e:	1c30      	adds	r0, r6, #0
  2e5050:	f021 ff18 	bl	306e84 <_ZNK13ScriptManager16isChapterStartupEPK6Script>
  2e5054:	2320      	movs	r3, #32
  2e5056:	54e0      	strb	r0, [r4, r3]
  2e5058:	4b60      	ldr	r3, [pc, #384]	(2e51dc <_ZN7Mission6updateEi+0x284>)
  2e505a:	58eb      	ldr	r3, [r5, r3]
  2e505c:	681d      	ldr	r5, [r3, #0]
  2e505e:	1c28      	adds	r0, r5, #0
  2e5060:	f7d0 fbe8 	bl	2b5834 <_ZN11CHudManager14activateScreenEv>
  2e5064:	2384      	movs	r3, #132
  2e5066:	5ce3      	ldrb	r3, [r4, r3]
  2e5068:	2b00      	cmp	r3, #0
  2e506a:	d000      	beq.n	2e506e <_ZN7Mission6updateEi+0x116>
  2e506c:	e0a4      	b.n	2e51b8 <_ZN7Mission6updateEi+0x260>
  2e506e:	1c28      	adds	r0, r5, #0
  2e5070:	f7d0 fb6c 	bl	2b574c <_ZN11CHudManager6unlockEv>
  2e5074:	23c4      	movs	r3, #196
  2e5076:	58e8      	ldr	r0, [r5, r3]
  2e5078:	2101      	movs	r1, #1
  2e507a:	f7d6 f9cb 	bl	2bb414 <_ZN7Message12clearMessageEb>
  2e507e:	f79f ff8d 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2e5082:	2388      	movs	r3, #136
  2e5084:	58e1      	ldr	r1, [r4, r3]
  2e5086:	f089 fd17 	bl	36eab8 <_ZN12SoundManager16setJustSfxVolumeEf>
  2e508a:	e772      	b.n	2e4f72 <_ZN7Mission6updateEi+0x1a>
  2e508c:	f023 fe7c 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e5090:	f022 fd7a 	bl	307b88 <_ZN13ScriptManager16checkScreenPressEv>
  2e5094:	2800      	cmp	r0, #0
  2e5096:	d061      	beq.n	2e515c <_ZN7Mission6updateEi+0x204>
  2e5098:	23fa      	movs	r3, #250
  2e509a:	009b      	lsls	r3, r3, #2
  2e509c:	60a3      	str	r3, [r4, #8]
  2e509e:	60e3      	str	r3, [r4, #12]
  2e50a0:	2600      	movs	r6, #0
  2e50a2:	2303      	movs	r3, #3
  2e50a4:	61e3      	str	r3, [r4, #28]
  2e50a6:	6126      	str	r6, [r4, #16]
  2e50a8:	f023 fe6e 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e50ac:	f021 fe4e 	bl	306d4c <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  2e50b0:	2800      	cmp	r0, #0
  2e50b2:	d045      	beq.n	2e5140 <_ZN7Mission6updateEi+0x1e8>
  2e50b4:	2304      	movs	r3, #4
  2e50b6:	61e3      	str	r3, [r4, #28]
  2e50b8:	60a6      	str	r6, [r4, #8]
  2e50ba:	60e6      	str	r6, [r4, #12]
  2e50bc:	f023 fe64 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e50c0:	1c06      	adds	r6, r0, #0
  2e50c2:	f023 fe61 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e50c6:	6941      	ldr	r1, [r0, #20]
  2e50c8:	1c30      	adds	r0, r6, #0
  2e50ca:	f021 fedb 	bl	306e84 <_ZNK13ScriptManager16isChapterStartupEPK6Script>
  2e50ce:	2320      	movs	r3, #32
  2e50d0:	54e0      	strb	r0, [r4, r3]
  2e50d2:	4b42      	ldr	r3, [pc, #264]	(2e51dc <_ZN7Mission6updateEi+0x284>)
  2e50d4:	58eb      	ldr	r3, [r5, r3]
  2e50d6:	681d      	ldr	r5, [r3, #0]
  2e50d8:	1c28      	adds	r0, r5, #0
  2e50da:	f7d0 fbab 	bl	2b5834 <_ZN11CHudManager14activateScreenEv>
  2e50de:	2384      	movs	r3, #132
  2e50e0:	5ce3      	ldrb	r3, [r4, r3]
  2e50e2:	2b00      	cmp	r3, #0
  2e50e4:	d15e      	bne.n	2e51a4 <_ZN7Mission6updateEi+0x24c>
  2e50e6:	23c4      	movs	r3, #196
  2e50e8:	58e8      	ldr	r0, [r5, r3]
  2e50ea:	2100      	movs	r1, #0
  2e50ec:	f7d6 f992 	bl	2bb414 <_ZN7Message12clearMessageEb>
  2e50f0:	e73f      	b.n	2e4f72 <_ZN7Mission6updateEi+0x1a>
  2e50f2:	f070 fef3 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e50f6:	25fc      	movs	r5, #252
  2e50f8:	006d      	lsls	r5, r5, #1
  2e50fa:	5d43      	ldrb	r3, [r0, r5]
  2e50fc:	2b00      	cmp	r3, #0
  2e50fe:	d123      	bne.n	2e5148 <_ZN7Mission6updateEi+0x1f0>
  2e5100:	6fa3      	ldr	r3, [r4, #120]
  2e5102:	2b00      	cmp	r3, #0
  2e5104:	dc00      	bgt.n	2e5108 <_ZN7Mission6updateEi+0x1b0>
  2e5106:	e734      	b.n	2e4f72 <_ZN7Mission6updateEi+0x1a>
  2e5108:	1c26      	adds	r6, r4, #0
  2e510a:	3658      	adds	r6, #88
  2e510c:	2500      	movs	r5, #0
  2e510e:	e005      	b.n	2e511c <_ZN7Mission6updateEi+0x1c4>
  2e5110:	6fa3      	ldr	r3, [r4, #120]
  2e5112:	3501      	adds	r5, #1
  2e5114:	3604      	adds	r6, #4
  2e5116:	42ab      	cmp	r3, r5
  2e5118:	dc00      	bgt.n	2e511c <_ZN7Mission6updateEi+0x1c4>
  2e511a:	e72a      	b.n	2e4f72 <_ZN7Mission6updateEi+0x1a>
  2e511c:	6830      	ldr	r0, [r6, #0]
  2e511e:	1c39      	adds	r1, r7, #0
  2e5120:	6803      	ldr	r3, [r0, #0]
  2e5122:	689b      	ldr	r3, [r3, #8]
  2e5124:	4798      	blx	r3
  2e5126:	2800      	cmp	r0, #0
  2e5128:	d1f2      	bne.n	2e5110 <_ZN7Mission6updateEi+0x1b8>
  2e512a:	3516      	adds	r5, #22
  2e512c:	00ad      	lsls	r5, r5, #2
  2e512e:	5928      	ldr	r0, [r5, r4]
  2e5130:	6803      	ldr	r3, [r0, #0]
  2e5132:	691b      	ldr	r3, [r3, #16]
  2e5134:	4798      	blx	r3
  2e5136:	67e0      	str	r0, [r4, #124]
  2e5138:	1c20      	adds	r0, r4, #0
  2e513a:	f7ff fee3 	bl	2e4f04 <_ZN7Mission4failEv>
  2e513e:	e721      	b.n	2e4f84 <_ZN7Mission6updateEi+0x2c>
  2e5140:	4b26      	ldr	r3, [pc, #152]	(2e51dc <_ZN7Mission6updateEi+0x284>)
  2e5142:	58eb      	ldr	r3, [r5, r3]
  2e5144:	681d      	ldr	r5, [r3, #0]
  2e5146:	e7ce      	b.n	2e50e6 <_ZN7Mission6updateEi+0x18e>
  2e5148:	f79d f95e 	bl	282408 <_ZN11Application11GetInstanceEv>
  2e514c:	2101      	movs	r1, #1
  2e514e:	f79e faf7 	bl	283740 <_ZN11Application10SetDrawAllEb>
  2e5152:	f070 fec3 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e5156:	2300      	movs	r3, #0
  2e5158:	5543      	strb	r3, [r0, r5]
  2e515a:	e7d1      	b.n	2e5100 <_ZN7Mission6updateEi+0x1a8>
  2e515c:	f023 fe14 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e5160:	f021 fdf4 	bl	306d4c <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  2e5164:	2800      	cmp	r0, #0
  2e5166:	d197      	bne.n	2e5098 <_ZN7Mission6updateEi+0x140>
  2e5168:	68e3      	ldr	r3, [r4, #12]
  2e516a:	2b00      	cmp	r3, #0
  2e516c:	dd94      	ble.n	2e5098 <_ZN7Mission6updateEi+0x140>
  2e516e:	68a3      	ldr	r3, [r4, #8]
  2e5170:	2b00      	cmp	r3, #0
  2e5172:	dd00      	ble.n	2e5176 <_ZN7Mission6updateEi+0x21e>
  2e5174:	e6fd      	b.n	2e4f72 <_ZN7Mission6updateEi+0x1a>
  2e5176:	e78f      	b.n	2e5098 <_ZN7Mission6updateEi+0x140>
  2e5178:	f023 fe06 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e517c:	f021 fde6 	bl	306d4c <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  2e5180:	2800      	cmp	r0, #0
  2e5182:	d000      	beq.n	2e5186 <_ZN7Mission6updateEi+0x22e>
  2e5184:	e75b      	b.n	2e503e <_ZN7Mission6updateEi+0xe6>
  2e5186:	f070 fea9 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e518a:	5983      	ldr	r3, [r0, r6]
  2e518c:	2b01      	cmp	r3, #1
  2e518e:	d000      	beq.n	2e5192 <_ZN7Mission6updateEi+0x23a>
  2e5190:	e6ef      	b.n	2e4f72 <_ZN7Mission6updateEi+0x1a>
  2e5192:	f070 fea3 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e5196:	f06f fc93 	bl	354ac0 <_ZN11MenuManager16hideChapterIntroEv>
  2e519a:	23fa      	movs	r3, #250
  2e519c:	005b      	lsls	r3, r3, #1
  2e519e:	60a3      	str	r3, [r4, #8]
  2e51a0:	60e3      	str	r3, [r4, #12]
  2e51a2:	e6e6      	b.n	2e4f72 <_ZN7Mission6updateEi+0x1a>
  2e51a4:	f023 fdf0 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e51a8:	f021 fdd6 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  2e51ac:	2800      	cmp	r0, #0
  2e51ae:	d19a      	bne.n	2e50e6 <_ZN7Mission6updateEi+0x18e>
  2e51b0:	1c28      	adds	r0, r5, #0
  2e51b2:	f7d0 fa8b 	bl	2b56cc <_ZN11CHudManager4showEv>
  2e51b6:	e796      	b.n	2e50e6 <_ZN7Mission6updateEi+0x18e>
  2e51b8:	f023 fde6 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e51bc:	f021 fdcc 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  2e51c0:	2800      	cmp	r0, #0
  2e51c2:	d000      	beq.n	2e51c6 <_ZN7Mission6updateEi+0x26e>
  2e51c4:	e753      	b.n	2e506e <_ZN7Mission6updateEi+0x116>
  2e51c6:	1c28      	adds	r0, r5, #0
  2e51c8:	f7d0 fa80 	bl	2b56cc <_ZN11CHudManager4showEv>
  2e51cc:	e74f      	b.n	2e506e <_ZN7Mission6updateEi+0x116>
  2e51ce:	46c0      	nop			(mov r8, r8)
  2e51d0:	0038ec24 	.word	0x0038ec24
  2e51d4:	fff48030 	.word	0xfff48030
  2e51d8:	00000bb8 	.word	0x00000bb8
  2e51dc:	000034a4 	.word	0x000034a4
