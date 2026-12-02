/* _ZN11MenuManager3popEb
 * MenuManager::pop(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49453
 * Address: 0x00355331  Size: 0x94
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49453
 * Status: analysis listing
 */

00355330 <_ZN11MenuManager3popEb>:
  355330:	b570      	push	{r4, r5, r6, lr}
  355332:	4d21      	ldr	r5, [pc, #132]	(3553b8 <_ZN11MenuManager3popEb+0x88>)
  355334:	b082      	sub	sp, #8
  355336:	1c04      	adds	r4, r0, #0
  355338:	447d      	add	r5, pc
  35533a:	1c0e      	adds	r6, r1, #0
  35533c:	f7ff fb1c 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  355340:	2800      	cmp	r0, #0
  355342:	dd0a      	ble.n	35535a <_ZN11MenuManager3popEb+0x2a>
  355344:	23b4      	movs	r3, #180
  355346:	58e0      	ldr	r0, [r4, r3]
  355348:	f05b fc02 	bl	3b0b50 <_ZN6MenuFX15GetCurrentStateEv>
  35534c:	491b      	ldr	r1, [pc, #108]	(3553bc <_ZN11MenuManager3popEb+0x8c>)
  35534e:	3008      	adds	r0, #8
  355350:	1869      	adds	r1, r5, r1
  355352:	f729 ea84 	blx	27e85c <_stack+0x1fe85c>
  355356:	2800      	cmp	r0, #0
  355358:	d01f      	beq.n	35539a <_ZN11MenuManager3popEb+0x6a>
  35535a:	2500      	movs	r5, #0
  35535c:	2200      	movs	r2, #0
  35535e:	23b8      	movs	r3, #184
  355360:	50e2      	str	r2, [r4, r3]
  355362:	1c20      	adds	r0, r4, #0
  355364:	f7ff fb08 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  355368:	2800      	cmp	r0, #0
  35536a:	dd04      	ble.n	355376 <_ZN11MenuManager3popEb+0x46>
  35536c:	23b4      	movs	r3, #180
  35536e:	58e0      	ldr	r0, [r4, r3]
  355370:	6803      	ldr	r3, [r0, #0]
  355372:	6b1b      	ldr	r3, [r3, #48]
  355374:	4798      	blx	r3
  355376:	1c20      	adds	r0, r4, #0
  355378:	f7ff fafe 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  35537c:	2800      	cmp	r0, #0
  35537e:	dd06      	ble.n	35538e <_ZN11MenuManager3popEb+0x5e>
  355380:	23b4      	movs	r3, #180
  355382:	58e0      	ldr	r0, [r4, r3]
  355384:	f05b fbe4 	bl	3b0b50 <_ZN6MenuFX15GetCurrentStateEv>
  355388:	6803      	ldr	r3, [r0, #0]
  35538a:	6b9b      	ldr	r3, [r3, #56]
  35538c:	4798      	blx	r3
  35538e:	2d00      	cmp	r5, #0
  355390:	d001      	beq.n	355396 <_ZN11MenuManager3popEb+0x66>
  355392:	2e00      	cmp	r6, #0
  355394:	d007      	beq.n	3553a6 <_ZN11MenuManager3popEb+0x76>
  355396:	b002      	add	sp, #8
  355398:	bd70      	pop	{r4, r5, r6, pc}
  35539a:	4b09      	ldr	r3, [pc, #36]	(3553c0 <_ZN11MenuManager3popEb+0x90>)
  35539c:	6460      	str	r0, [r4, #68]
  35539e:	58eb      	ldr	r3, [r5, r3]
  3553a0:	2501      	movs	r5, #1
  3553a2:	7718      	strb	r0, [r3, #28]
  3553a4:	e7da      	b.n	35535c <_ZN11MenuManager3popEb+0x2c>
  3553a6:	f72f fdf9 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  3553aa:	2164      	movs	r1, #100
  3553ac:	2200      	movs	r2, #0
  3553ae:	2300      	movs	r3, #0
  3553b0:	9600      	str	r6, [sp, #0]
  3553b2:	f019 fabb 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  3553b6:	e7ee      	b.n	355396 <_ZN11MenuManager3popEb+0x66>
  3553b8:	0031e84c 	.word	0x0031e84c
  3553bc:	fff43c94 	.word	0xfff43c94
  3553c0:	000005c4 	.word	0x000005c4
