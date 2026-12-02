/* _ZN11Application15IntterruptPauseEv
 * Application::IntterruptPause()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47074
 * Address: 0x002850f5  Size: 0x1f8
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47074
 * Status: analysis listing
 */

002850f4 <_ZN11Application15IntterruptPauseEv>:
  2850f4:	b570      	push	{r4, r5, r6, lr}
  2850f6:	4c71      	ldr	r4, [pc, #452]	(2852bc <_ZN11Application15IntterruptPauseEv+0x1c8>)
  2850f8:	4b71      	ldr	r3, [pc, #452]	(2852c0 <_ZN11Application15IntterruptPauseEv+0x1cc>)
  2850fa:	1c05      	adds	r5, r0, #0
  2850fc:	447c      	add	r4, pc
  2850fe:	58e3      	ldr	r3, [r4, r3]
  285100:	4870      	ldr	r0, [pc, #448]	(2852c4 <_ZN11Application15IntterruptPauseEv+0x1d0>)
  285102:	4971      	ldr	r1, [pc, #452]	(2852c8 <_ZN11Application15IntterruptPauseEv+0x1d4>)
  285104:	681a      	ldr	r2, [r3, #0]
  285106:	1820      	adds	r0, r4, r0
  285108:	1861      	adds	r1, r4, r1
  28510a:	3201      	adds	r2, #1
  28510c:	601a      	str	r2, [r3, #0]
  28510e:	f0ee fb87 	bl	373820 <appDebugLog>
  285112:	4b6e      	ldr	r3, [pc, #440]	(2852cc <_ZN11Application15IntterruptPauseEv+0x1d8>)
  285114:	58e3      	ldr	r3, [r4, r3]
  285116:	781b      	ldrb	r3, [r3, #0]
  285118:	2b00      	cmp	r3, #0
  28511a:	d000      	beq.n	28511e <_ZN11Application15IntterruptPauseEv+0x2a>
  28511c:	bd70      	pop	{r4, r5, r6, pc}
  28511e:	f7ff ff3d 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  285122:	2102      	movs	r1, #2
  285124:	f0ea fcf2 	bl	36fb0c <_ZN12SoundManager13stopAllSoundsEi>
  285128:	f7ff ff38 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  28512c:	2101      	movs	r1, #1
  28512e:	f0e9 f8ad 	bl	36e28c <_ZN12SoundManager11BlockSoundsEb>
  285132:	f7ff ff51 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  285136:	6903      	ldr	r3, [r0, #16]
  285138:	2104      	movs	r1, #4
  28513a:	3b04      	subs	r3, #4
  28513c:	6818      	ldr	r0, [r3, #0]
  28513e:	6803      	ldr	r3, [r0, #0]
  285140:	6adb      	ldr	r3, [r3, #44]
  285142:	4798      	blx	r3
  285144:	2800      	cmp	r0, #0
  285146:	d13a      	bne.n	2851be <_ZN11Application15IntterruptPauseEv+0xca>
  285148:	4b61      	ldr	r3, [pc, #388]	(2852d0 <_ZN11Application15IntterruptPauseEv+0x1dc>)
  28514a:	58e3      	ldr	r3, [r4, r3]
  28514c:	781b      	ldrb	r3, [r3, #0]
  28514e:	2b00      	cmp	r3, #0
  285150:	d124      	bne.n	28519c <_ZN11Application15IntterruptPauseEv+0xa8>
  285152:	4b60      	ldr	r3, [pc, #384]	(2852d4 <_ZN11Application15IntterruptPauseEv+0x1e0>)
  285154:	58e3      	ldr	r3, [r4, r3]
  285156:	681a      	ldr	r2, [r3, #0]
  285158:	23e9      	movs	r3, #233
  28515a:	5cd3      	ldrb	r3, [r2, r3]
  28515c:	2b00      	cmp	r3, #0
  28515e:	d055      	beq.n	28520c <_ZN11Application15IntterruptPauseEv+0x118>
  285160:	f7ff ff3a 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  285164:	6903      	ldr	r3, [r0, #16]
  285166:	2103      	movs	r1, #3
  285168:	3b04      	subs	r3, #4
  28516a:	6818      	ldr	r0, [r3, #0]
  28516c:	6803      	ldr	r3, [r0, #0]
  28516e:	6adb      	ldr	r3, [r3, #44]
  285170:	4798      	blx	r3
  285172:	2800      	cmp	r0, #0
  285174:	d105      	bne.n	285182 <_ZN11Application15IntterruptPauseEv+0x8e>
  285176:	e08f      	b.n	285298 <_ZN11Application15IntterruptPauseEv+0x1a4>
  285178:	f0d0 feb0 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  28517c:	2100      	movs	r1, #0
  28517e:	f0d0 f8d7 	bl	355330 <_ZN11MenuManager3popEb>
  285182:	f0d0 feab 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  285186:	f0cf fbf7 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  28518a:	2801      	cmp	r0, #1
  28518c:	dcf4      	bgt.n	285178 <_ZN11Application15IntterruptPauseEv+0x84>
  28518e:	f0d0 fea5 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  285192:	4951      	ldr	r1, [pc, #324]	(2852d8 <_ZN11Application15IntterruptPauseEv+0x1e4>)
  285194:	2200      	movs	r2, #0
  285196:	1861      	adds	r1, r4, r1
  285198:	f0d0 f964 	bl	355464 <_ZN11MenuManager4pushEPKcb>
  28519c:	4b4f      	ldr	r3, [pc, #316]	(2852dc <_ZN11Application15IntterruptPauseEv+0x1e8>)
  28519e:	58eb      	ldr	r3, [r5, r3]
  2851a0:	691a      	ldr	r2, [r3, #16]
  2851a2:	23e0      	movs	r3, #224
  2851a4:	58d0      	ldr	r0, [r2, r3]
  2851a6:	f1c0 ff19 	bl	445fdc <_ZNK6glitch5video15CTextureManager16unloadAllTextureEv>
  2851aa:	4b4d      	ldr	r3, [pc, #308]	(2852e0 <_ZN11Application15IntterruptPauseEv+0x1ec>)
  2851ac:	50e8      	str	r0, [r5, r3]
  2851ae:	4b4d      	ldr	r3, [pc, #308]	(2852e4 <_ZN11Application15IntterruptPauseEv+0x1f0>)
  2851b0:	58e0      	ldr	r0, [r4, r3]
  2851b2:	f1a6 fc33 	bl	42ba1c <_ZN13ResumeManager15DeleteBOBuffersEv>
  2851b6:	1c28      	adds	r0, r5, #0
  2851b8:	f7fe fae6 	bl	283788 <_ZN11Application11suspendGameEv>
  2851bc:	e7ae      	b.n	28511c <_ZN11Application15IntterruptPauseEv+0x28>
  2851be:	f7ff ff0b 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  2851c2:	6903      	ldr	r3, [r0, #16]
  2851c4:	2101      	movs	r1, #1
  2851c6:	3b04      	subs	r3, #4
  2851c8:	6818      	ldr	r0, [r3, #0]
  2851ca:	6803      	ldr	r3, [r0, #0]
  2851cc:	6adb      	ldr	r3, [r3, #44]
  2851ce:	4798      	blx	r3
  2851d0:	2800      	cmp	r0, #0
  2851d2:	d1b9      	bne.n	285148 <_ZN11Application15IntterruptPauseEv+0x54>
  2851d4:	f7ff ff00 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  2851d8:	6903      	ldr	r3, [r0, #16]
  2851da:	2105      	movs	r1, #5
  2851dc:	3b04      	subs	r3, #4
  2851de:	6818      	ldr	r0, [r3, #0]
  2851e0:	6803      	ldr	r3, [r0, #0]
  2851e2:	6adb      	ldr	r3, [r3, #44]
  2851e4:	4798      	blx	r3
  2851e6:	2800      	cmp	r0, #0
  2851e8:	d005      	beq.n	2851f6 <_ZN11Application15IntterruptPauseEv+0x102>
  2851ea:	e7ad      	b.n	285148 <_ZN11Application15IntterruptPauseEv+0x54>
  2851ec:	f0d0 fe76 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2851f0:	2100      	movs	r1, #0
  2851f2:	f0d0 f89d 	bl	355330 <_ZN11MenuManager3popEb>
  2851f6:	f0d0 fe71 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2851fa:	f0cf fbbd 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  2851fe:	2800      	cmp	r0, #0
  285200:	dcf4      	bgt.n	2851ec <_ZN11Application15IntterruptPauseEv+0xf8>
  285202:	4b39      	ldr	r3, [pc, #228]	(2852e8 <_ZN11Application15IntterruptPauseEv+0x1f4>)
  285204:	2201      	movs	r2, #1
  285206:	58e3      	ldr	r3, [r4, r3]
  285208:	701a      	strb	r2, [r3, #0]
  28520a:	e7c7      	b.n	28519c <_ZN11Application15IntterruptPauseEv+0xa8>
  28520c:	f7ff fee4 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  285210:	6903      	ldr	r3, [r0, #16]
  285212:	2101      	movs	r1, #1
  285214:	3b04      	subs	r3, #4
  285216:	6818      	ldr	r0, [r3, #0]
  285218:	6803      	ldr	r3, [r0, #0]
  28521a:	6adb      	ldr	r3, [r3, #44]
  28521c:	4798      	blx	r3
  28521e:	2800      	cmp	r0, #0
  285220:	d19e      	bne.n	285160 <_ZN11Application15IntterruptPauseEv+0x6c>
  285222:	f7ff fed9 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  285226:	6903      	ldr	r3, [r0, #16]
  285228:	2102      	movs	r1, #2
  28522a:	3b04      	subs	r3, #4
  28522c:	6818      	ldr	r0, [r3, #0]
  28522e:	6803      	ldr	r3, [r0, #0]
  285230:	6adb      	ldr	r3, [r3, #44]
  285232:	4798      	blx	r3
  285234:	2800      	cmp	r0, #0
  285236:	d193      	bne.n	285160 <_ZN11Application15IntterruptPauseEv+0x6c>
  285238:	f7ff fece 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  28523c:	6903      	ldr	r3, [r0, #16]
  28523e:	2103      	movs	r1, #3
  285240:	3b04      	subs	r3, #4
  285242:	6818      	ldr	r0, [r3, #0]
  285244:	6803      	ldr	r3, [r0, #0]
  285246:	6adb      	ldr	r3, [r3, #44]
  285248:	4798      	blx	r3
  28524a:	2800      	cmp	r0, #0
  28524c:	d188      	bne.n	285160 <_ZN11Application15IntterruptPauseEv+0x6c>
  28524e:	f7ff fec3 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  285252:	6903      	ldr	r3, [r0, #16]
  285254:	2104      	movs	r1, #4
  285256:	3b04      	subs	r3, #4
  285258:	6818      	ldr	r0, [r3, #0]
  28525a:	6803      	ldr	r3, [r0, #0]
  28525c:	6adb      	ldr	r3, [r3, #44]
  28525e:	4798      	blx	r3
  285260:	2800      	cmp	r0, #0
  285262:	d000      	beq.n	285266 <_ZN11Application15IntterruptPauseEv+0x172>
  285264:	e77c      	b.n	285160 <_ZN11Application15IntterruptPauseEv+0x6c>
  285266:	f7ff feb7 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  28526a:	6903      	ldr	r3, [r0, #16]
  28526c:	2105      	movs	r1, #5
  28526e:	3b04      	subs	r3, #4
  285270:	6818      	ldr	r0, [r3, #0]
  285272:	6803      	ldr	r3, [r0, #0]
  285274:	6adb      	ldr	r3, [r3, #44]
  285276:	4798      	blx	r3
  285278:	2800      	cmp	r0, #0
  28527a:	d000      	beq.n	28527e <_ZN11Application15IntterruptPauseEv+0x18a>
  28527c:	e770      	b.n	285160 <_ZN11Application15IntterruptPauseEv+0x6c>
  28527e:	f7ff feab 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  285282:	6903      	ldr	r3, [r0, #16]
  285284:	2100      	movs	r1, #0
  285286:	3b04      	subs	r3, #4
  285288:	6818      	ldr	r0, [r3, #0]
  28528a:	6803      	ldr	r3, [r0, #0]
  28528c:	6adb      	ldr	r3, [r3, #44]
  28528e:	4798      	blx	r3
  285290:	2800      	cmp	r0, #0
  285292:	d000      	beq.n	285296 <_ZN11Application15IntterruptPauseEv+0x1a2>
  285294:	e764      	b.n	285160 <_ZN11Application15IntterruptPauseEv+0x6c>
  285296:	e7b4      	b.n	285202 <_ZN11Application15IntterruptPauseEv+0x10e>
  285298:	f7ff fe9e 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  28529c:	6903      	ldr	r3, [r0, #16]
  28529e:	2105      	movs	r1, #5
  2852a0:	3b04      	subs	r3, #4
  2852a2:	6818      	ldr	r0, [r3, #0]
  2852a4:	6803      	ldr	r3, [r0, #0]
  2852a6:	6adb      	ldr	r3, [r3, #44]
  2852a8:	4798      	blx	r3
  2852aa:	2800      	cmp	r0, #0
  2852ac:	d100      	bne.n	2852b0 <_ZN11Application15IntterruptPauseEv+0x1bc>
  2852ae:	e775      	b.n	28519c <_ZN11Application15IntterruptPauseEv+0xa8>
  2852b0:	f7ff fe92 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  2852b4:	f008 ffde 	bl	28e274 <_ZN12StateMachine8popStateEv>
  2852b8:	e770      	b.n	28519c <_ZN11Application15IntterruptPauseEv+0xa8>
  2852ba:	46c0      	nop			(mov r8, r8)
  2852bc:	003eea88 	.word	0x003eea88
  2852c0:	0000155c 	.word	0x0000155c
  2852c4:	fff43a64 	.word	0xfff43a64
  2852c8:	fff43b0c 	.word	0xfff43b0c
  2852cc:	000034f0 	.word	0x000034f0
  2852d0:	00001f50 	.word	0x00001f50
  2852d4:	000034a4 	.word	0x000034a4
  2852d8:	fff43b30 	.word	0xfff43b30
  2852dc:	000179bc 	.word	0x000179bc
  2852e0:	00017a0c 	.word	0x00017a0c
  2852e4:	00000f8c 	.word	0x00000f8c
  2852e8:	00002500 	.word	0x00002500
