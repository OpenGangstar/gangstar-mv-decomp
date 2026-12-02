/* _ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE
 * DP_Targeting::onKeyboardInput(glitch::SEvent::SKeyInput)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60888
 * Address: 0x00372041  Size: 0x1dc
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:DP_Targeting; source-marker subsystem differs:core
 * Source file candidate: DebugConsole.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60888
 * Status: analysis listing
 */

00372040 <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE>:
  372040:	b5f0      	push	{r4, r5, r6, r7, lr}
  372042:	4647      	mov	r7, r8
  372044:	b480      	push	{r7}
  372046:	b088      	sub	sp, #32
  372048:	af05      	add	r7, sp, #20
  37204a:	60bb      	str	r3, [r7, #8]
  37204c:	9105      	str	r1, [sp, #20]
  37204e:	1c16      	adds	r6, r2, #0
  372050:	607a      	str	r2, [r7, #4]
  372052:	7a3a      	ldrb	r2, [r7, #8]
  372054:	4c6c      	ldr	r4, [pc, #432]	(372208 <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x1c8>)
  372056:	1c05      	adds	r5, r0, #0
  372058:	4690      	mov	r8, r2
  37205a:	1c32      	adds	r2, r6, #0
  37205c:	f000 fda6 	bl	372bac <_ZN12DebugProfile15onKeyboardInputEN6glitch6SEvent9SKeyInputE>
  372060:	2301      	movs	r3, #1
  372062:	4642      	mov	r2, r8
  372064:	4053      	eors	r3, r2
  372066:	061b      	lsls	r3, r3, #24
  372068:	3e25      	subs	r6, #37
  37206a:	447c      	add	r4, pc
  37206c:	0e1b      	lsrs	r3, r3, #24
  37206e:	2e43      	cmp	r6, #67
  372070:	d81c      	bhi.n	3720ac <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6c>
  372072:	4a66      	ldr	r2, [pc, #408]	(37220c <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x1cc>)
  372074:	00b6      	lsls	r6, r6, #2
  372076:	18a2      	adds	r2, r4, r2
  372078:	5991      	ldr	r1, [r2, r6]
  37207a:	188a      	adds	r2, r1, r2
  37207c:	4697      	mov	pc, r2
  37207e:	68e8      	ldr	r0, [r5, #12]
  372080:	4963      	ldr	r1, [pc, #396]	(372210 <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x1d0>)
  372082:	f70c efac 	blx	27efdc <_stack+0x1fefdc>
  372086:	27fe      	movs	r7, #254
  372088:	05bf      	lsls	r7, r7, #22
  37208a:	60e8      	str	r0, [r5, #12]
  37208c:	1c39      	adds	r1, r7, #0
  37208e:	1c06      	adds	r6, r0, #0
  372090:	f70c ebd2 	blx	27e838 <_stack+0x1fe838>
  372094:	2800      	cmp	r0, #0
  372096:	d001      	beq.n	37209c <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x5c>
  372098:	60ef      	str	r7, [r5, #12]
  37209a:	1c3e      	adds	r6, r7, #0
  37209c:	4b5d      	ldr	r3, [pc, #372]	(372214 <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x1d4>)
  37209e:	692a      	ldr	r2, [r5, #16]
  3720a0:	1c31      	adds	r1, r6, #0
  3720a2:	58e3      	ldr	r3, [r4, r3]
  3720a4:	6818      	ldr	r0, [r3, #0]
  3720a6:	3004      	adds	r0, #4
  3720a8:	f7a5 fb7a 	bl	3177a0 <_ZN9Character3aimEff>
  3720ac:	b008      	add	sp, #32
  3720ae:	bc04      	pop	{r2}
  3720b0:	4690      	mov	r8, r2
  3720b2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3720b4:	6928      	ldr	r0, [r5, #16]
  3720b6:	4956      	ldr	r1, [pc, #344]	(372210 <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x1d0>)
  3720b8:	f70c ef90 	blx	27efdc <_stack+0x1fefdc>
  3720bc:	27fe      	movs	r7, #254
  3720be:	05bf      	lsls	r7, r7, #22
  3720c0:	6128      	str	r0, [r5, #16]
  3720c2:	1c39      	adds	r1, r7, #0
  3720c4:	1c06      	adds	r6, r0, #0
  3720c6:	f70c ebb8 	blx	27e838 <_stack+0x1fe838>
  3720ca:	2800      	cmp	r0, #0
  3720cc:	d001      	beq.n	3720d2 <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x92>
  3720ce:	612f      	str	r7, [r5, #16]
  3720d0:	1c3e      	adds	r6, r7, #0
  3720d2:	4b50      	ldr	r3, [pc, #320]	(372214 <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x1d4>)
  3720d4:	68e9      	ldr	r1, [r5, #12]
  3720d6:	1c32      	adds	r2, r6, #0
  3720d8:	58e3      	ldr	r3, [r4, r3]
  3720da:	6818      	ldr	r0, [r3, #0]
  3720dc:	3004      	adds	r0, #4
  3720de:	f7a5 fb5f 	bl	3177a0 <_ZN9Character3aimEff>
  3720e2:	e7e3      	b.n	3720ac <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6c>
  3720e4:	20bf      	movs	r0, #191
  3720e6:	2b00      	cmp	r3, #0
  3720e8:	d0e0      	beq.n	3720ac <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6c>
  3720ea:	f7bb fb47 	bl	32d77c <_ZN10SpawnPoint5spawnEi>
  3720ee:	6803      	ldr	r3, [r0, #0]
  3720f0:	2146      	movs	r1, #70
  3720f2:	2201      	movs	r2, #1
  3720f4:	6b9b      	ldr	r3, [r3, #56]
  3720f6:	4798      	blx	r3
  3720f8:	e7d8      	b.n	3720ac <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6c>
  3720fa:	203c      	movs	r0, #60
  3720fc:	2b00      	cmp	r3, #0
  3720fe:	d0d5      	beq.n	3720ac <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6c>
  372100:	e7f3      	b.n	3720ea <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0xaa>
  372102:	203d      	movs	r0, #61
  372104:	2b00      	cmp	r3, #0
  372106:	d0d1      	beq.n	3720ac <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6c>
  372108:	e7ef      	b.n	3720ea <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0xaa>
  37210a:	2b00      	cmp	r3, #0
  37210c:	d0ce      	beq.n	3720ac <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6c>
  37210e:	208c      	movs	r0, #140
  372110:	f7bb fb34 	bl	32d77c <_ZN10SpawnPoint5spawnEi>
  372114:	e7ca      	b.n	3720ac <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6c>
  372116:	203b      	movs	r0, #59
  372118:	2b00      	cmp	r3, #0
  37211a:	d0c7      	beq.n	3720ac <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6c>
  37211c:	e7e5      	b.n	3720ea <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0xaa>
  37211e:	2b00      	cmp	r3, #0
  372120:	d0c4      	beq.n	3720ac <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6c>
  372122:	4b3c      	ldr	r3, [pc, #240]	(372214 <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x1d4>)
  372124:	21fe      	movs	r1, #254
  372126:	0589      	lsls	r1, r1, #22
  372128:	58e4      	ldr	r4, [r4, r3]
  37212a:	1c0a      	adds	r2, r1, #0
  37212c:	6820      	ldr	r0, [r4, #0]
  37212e:	3004      	adds	r0, #4
  372130:	f7a1 fc50 	bl	3139d4 <_ZN9Character6rotateEff>
  372134:	6823      	ldr	r3, [r4, #0]
  372136:	2106      	movs	r1, #6
  372138:	685a      	ldr	r2, [r3, #4]
  37213a:	9100      	str	r1, [sp, #0]
  37213c:	217d      	movs	r1, #125
  37213e:	9101      	str	r1, [sp, #4]
  372140:	1d18      	adds	r0, r3, #4
  372142:	2100      	movs	r1, #0
  372144:	23c4      	movs	r3, #196
  372146:	9102      	str	r1, [sp, #8]
  372148:	005b      	lsls	r3, r3, #1
  37214a:	58d4      	ldr	r4, [r2, r3]
  37214c:	22fe      	movs	r2, #254
  37214e:	217b      	movs	r1, #123
  372150:	0592      	lsls	r2, r2, #22
  372152:	2300      	movs	r3, #0
  372154:	47a0      	blx	r4
  372156:	e7a9      	b.n	3720ac <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6c>
  372158:	2b00      	cmp	r3, #0
  37215a:	d0a7      	beq.n	3720ac <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6c>
  37215c:	4b2d      	ldr	r3, [pc, #180]	(372214 <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x1d4>)
  37215e:	21fe      	movs	r1, #254
  372160:	0589      	lsls	r1, r1, #22
  372162:	58e4      	ldr	r4, [r4, r3]
  372164:	1c0a      	adds	r2, r1, #0
  372166:	6820      	ldr	r0, [r4, #0]
  372168:	3004      	adds	r0, #4
  37216a:	f7a1 fc33 	bl	3139d4 <_ZN9Character6rotateEff>
  37216e:	6823      	ldr	r3, [r4, #0]
  372170:	2106      	movs	r1, #6
  372172:	685a      	ldr	r2, [r3, #4]
  372174:	9100      	str	r1, [sp, #0]
  372176:	217d      	movs	r1, #125
  372178:	9101      	str	r1, [sp, #4]
  37217a:	1d18      	adds	r0, r3, #4
  37217c:	2100      	movs	r1, #0
  37217e:	23c4      	movs	r3, #196
  372180:	9102      	str	r1, [sp, #8]
  372182:	005b      	lsls	r3, r3, #1
  372184:	58d4      	ldr	r4, [r2, r3]
  372186:	22fe      	movs	r2, #254
  372188:	2103      	movs	r1, #3
  37218a:	0592      	lsls	r2, r2, #22
  37218c:	2300      	movs	r3, #0
  37218e:	47a0      	blx	r4
  372190:	e78c      	b.n	3720ac <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6c>
  372192:	2b00      	cmp	r3, #0
  372194:	d100      	bne.n	372198 <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x158>
  372196:	e789      	b.n	3720ac <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6c>
  372198:	7d2a      	ldrb	r2, [r5, #20]
  37219a:	2301      	movs	r3, #1
  37219c:	4053      	eors	r3, r2
  37219e:	752b      	strb	r3, [r5, #20]
  3721a0:	e784      	b.n	3720ac <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6c>
  3721a2:	2b00      	cmp	r3, #0
  3721a4:	d100      	bne.n	3721a8 <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x168>
  3721a6:	e781      	b.n	3720ac <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6c>
  3721a8:	205c      	movs	r0, #92
  3721aa:	e79e      	b.n	3720ea <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0xaa>
  3721ac:	6928      	ldr	r0, [r5, #16]
  3721ae:	4918      	ldr	r1, [pc, #96]	(372210 <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x1d0>)
  3721b0:	f70c eb78 	blx	27e8a4 <_stack+0x1fe8a4>
  3721b4:	4f18      	ldr	r7, [pc, #96]	(372218 <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x1d8>)
  3721b6:	6128      	str	r0, [r5, #16]
  3721b8:	1c06      	adds	r6, r0, #0
  3721ba:	1c39      	adds	r1, r7, #0
  3721bc:	f70c ed10 	blx	27ebe0 <_stack+0x1febe0>
  3721c0:	2800      	cmp	r0, #0
  3721c2:	d184      	bne.n	3720ce <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x8e>
  3721c4:	e785      	b.n	3720d2 <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x92>
  3721c6:	68e8      	ldr	r0, [r5, #12]
  3721c8:	4911      	ldr	r1, [pc, #68]	(372210 <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x1d0>)
  3721ca:	f70c eb6c 	blx	27e8a4 <_stack+0x1fe8a4>
  3721ce:	4f12      	ldr	r7, [pc, #72]	(372218 <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x1d8>)
  3721d0:	60e8      	str	r0, [r5, #12]
  3721d2:	1c06      	adds	r6, r0, #0
  3721d4:	1c39      	adds	r1, r7, #0
  3721d6:	f70c ed04 	blx	27ebe0 <_stack+0x1febe0>
  3721da:	2800      	cmp	r0, #0
  3721dc:	d000      	beq.n	3721e0 <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x1a0>
  3721de:	e75b      	b.n	372098 <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x58>
  3721e0:	e75c      	b.n	37209c <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x5c>
  3721e2:	2b00      	cmp	r3, #0
  3721e4:	d100      	bne.n	3721e8 <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x1a8>
  3721e6:	e761      	b.n	3720ac <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6c>
  3721e8:	4b0a      	ldr	r3, [pc, #40]	(372214 <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x1d4>)
  3721ea:	58e4      	ldr	r4, [r4, r3]
  3721ec:	6820      	ldr	r0, [r4, #0]
  3721ee:	3004      	adds	r0, #4
  3721f0:	f7a6 fe52 	bl	318e98 <_ZN9Character10drawWeaponEv>
  3721f4:	2200      	movs	r2, #0
  3721f6:	60ea      	str	r2, [r5, #12]
  3721f8:	612a      	str	r2, [r5, #16]
  3721fa:	6820      	ldr	r0, [r4, #0]
  3721fc:	1c11      	adds	r1, r2, #0
  3721fe:	3004      	adds	r0, #4
  372200:	f7a5 face 	bl	3177a0 <_ZN9Character3aimEff>
  372204:	e752      	b.n	3720ac <_ZN12DP_Targeting15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6c>
  372206:	46c0      	nop			(mov r8, r8)
  372208:	00301b1a 	.word	0x00301b1a
  37220c:	fff51b0c 	.word	0xfff51b0c
  372210:	3c23d70a 	.word	0x3c23d70a
  372214:	00002844 	.word	0x00002844
  372218:	bf800000 	.word	0xbf800000
