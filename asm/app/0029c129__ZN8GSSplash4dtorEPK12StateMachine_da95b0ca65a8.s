/* _ZN8GSSplash4dtorEPK12StateMachine
 * GSSplash::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70756
 * Address: 0x0029c129  Size: 0xc0
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSSplash
 * Source file candidate: GSSplash.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70756
 * Status: analysis listing
 */

0029c128 <_ZN8GSSplash4dtorEPK12StateMachine>:
  29c128:	b570      	push	{r4, r5, r6, lr}
  29c12a:	4c28      	ldr	r4, [pc, #160]	(29c1cc <_ZN8GSSplash4dtorEPK12StateMachine+0xa4>)
  29c12c:	4b28      	ldr	r3, [pc, #160]	(29c1d0 <_ZN8GSSplash4dtorEPK12StateMachine+0xa8>)
  29c12e:	2201      	movs	r2, #1
  29c130:	447c      	add	r4, pc
  29c132:	58e3      	ldr	r3, [r4, r3]
  29c134:	2501      	movs	r5, #1
  29c136:	426d      	negs	r5, r5
  29c138:	701a      	strb	r2, [r3, #0]
  29c13a:	4b26      	ldr	r3, [pc, #152]	(29c1d4 <_ZN8GSSplash4dtorEPK12StateMachine+0xac>)
  29c13c:	22fe      	movs	r2, #254
  29c13e:	0592      	lsls	r2, r2, #22
  29c140:	58e3      	ldr	r3, [r4, r3]
  29c142:	601a      	str	r2, [r3, #0]
  29c144:	4b24      	ldr	r3, [pc, #144]	(29c1d8 <_ZN8GSSplash4dtorEPK12StateMachine+0xb0>)
  29c146:	58e3      	ldr	r3, [r4, r3]
  29c148:	6818      	ldr	r0, [r3, #0]
  29c14a:	f0cb f877 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  29c14e:	f0b9 fec5 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29c152:	1c2a      	adds	r2, r5, #0
  29c154:	210f      	movs	r1, #15
  29c156:	2300      	movs	r3, #0
  29c158:	f0b9 f88c 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  29c15c:	f0b9 febe 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29c160:	1c2a      	adds	r2, r5, #0
  29c162:	210e      	movs	r1, #14
  29c164:	2300      	movs	r3, #0
  29c166:	f0b9 f885 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  29c16a:	f0b9 feb7 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29c16e:	2300      	movs	r3, #0
  29c170:	1c2a      	adds	r2, r5, #0
  29c172:	2101      	movs	r1, #1
  29c174:	f0b9 f87e 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  29c178:	f0b9 feb0 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29c17c:	2101      	movs	r1, #1
  29c17e:	f0b9 f8d7 	bl	355330 <_ZN11MenuManager3popEb>
  29c182:	f0b9 feab 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29c186:	2101      	movs	r1, #1
  29c188:	f0b9 f8d2 	bl	355330 <_ZN11MenuManager3popEb>
  29c18c:	f0b9 fea6 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29c190:	f0b8 fbee 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29c194:	4911      	ldr	r1, [pc, #68]	(29c1dc <_ZN8GSSplash4dtorEPK12StateMachine+0xb4>)
  29c196:	4d12      	ldr	r5, [pc, #72]	(29c1e0 <_ZN8GSSplash4dtorEPK12StateMachine+0xb8>)
  29c198:	2200      	movs	r2, #0
  29c19a:	1861      	adds	r1, r4, r1
  29c19c:	f115 fbca 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29c1a0:	1965      	adds	r5, r4, r5
  29c1a2:	f0b9 fe9b 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29c1a6:	f0b8 fbe3 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29c1aa:	1c29      	adds	r1, r5, #0
  29c1ac:	2200      	movs	r2, #0
  29c1ae:	f115 fbc1 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29c1b2:	f0b9 fe93 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29c1b6:	f0b8 fbdb 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29c1ba:	1c29      	adds	r1, r5, #0
  29c1bc:	2200      	movs	r2, #0
  29c1be:	f115 fbb9 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29c1c2:	4b08      	ldr	r3, [pc, #32]	(29c1e4 <_ZN8GSSplash4dtorEPK12StateMachine+0xbc>)
  29c1c4:	2200      	movs	r2, #0
  29c1c6:	58e3      	ldr	r3, [r4, r3]
  29c1c8:	701a      	strb	r2, [r3, #0]
  29c1ca:	bd70      	pop	{r4, r5, r6, pc}
  29c1cc:	003d7a54 	.word	0x003d7a54
  29c1d0:	00001718 	.word	0x00001718
  29c1d4:	0000174c 	.word	0x0000174c
  29c1d8:	00000554 	.word	0x00000554
  29c1dc:	fff452b0 	.word	0xfff452b0
  29c1e0:	fff451e8 	.word	0xfff451e8
  29c1e4:	000025e0 	.word	0x000025e0
