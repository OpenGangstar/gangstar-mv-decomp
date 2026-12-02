/* _ZN14ScriptCommands10CamDefault5setupEv
 * ScriptCommands::CamDefault::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54093
 * Address: 0x002fa591  Size: 0xbc
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54093
 * Status: analysis listing
 */

002fa590 <_ZN14ScriptCommands10CamDefault5setupEv>:
  2fa590:	b5f0      	push	{r4, r5, r6, r7, lr}
  2fa592:	4657      	mov	r7, sl
  2fa594:	4646      	mov	r6, r8
  2fa596:	b4c0      	push	{r6, r7}
  2fa598:	b083      	sub	sp, #12
  2fa59a:	4680      	mov	r8, r0
  2fa59c:	f056 fc66 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2fa5a0:	4c26      	ldr	r4, [pc, #152]	(2fa63c <_ZN14ScriptCommands10CamDefault5setupEv+0xac>)
  2fa5a2:	4f27      	ldr	r7, [pc, #156]	(2fa640 <_ZN14ScriptCommands10CamDefault5setupEv+0xb0>)
  2fa5a4:	2300      	movs	r3, #0
  2fa5a6:	447c      	add	r4, pc
  2fa5a8:	59e6      	ldr	r6, [r4, r7]
  2fa5aa:	6203      	str	r3, [r0, #32]
  2fa5ac:	469a      	mov	sl, r3
  2fa5ae:	6830      	ldr	r0, [r6, #0]
  2fa5b0:	6803      	ldr	r3, [r0, #0]
  2fa5b2:	6c5b      	ldr	r3, [r3, #68]
  2fa5b4:	4798      	blx	r3
  2fa5b6:	1e05      	subs	r5, r0, #0
  2fa5b8:	d004      	beq.n	2fa5c4 <_ZN14ScriptCommands10CamDefault5setupEv+0x34>
  2fa5ba:	1c28      	adds	r0, r5, #0
  2fa5bc:	f7a5 f8b0 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  2fa5c0:	2800      	cmp	r0, #0
  2fa5c2:	d11d      	bne.n	2fa600 <_ZN14ScriptCommands10CamDefault5setupEv+0x70>
  2fa5c4:	f056 fc52 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2fa5c8:	59e3      	ldr	r3, [r4, r7]
  2fa5ca:	1c05      	adds	r5, r0, #0
  2fa5cc:	681b      	ldr	r3, [r3, #0]
  2fa5ce:	1d1c      	adds	r4, r3, #4
  2fa5d0:	1e5a      	subs	r2, r3, #1
  2fa5d2:	4193      	sbcs	r3, r2
  2fa5d4:	425b      	negs	r3, r3
  2fa5d6:	401c      	ands	r4, r3
  2fa5d8:	4643      	mov	r3, r8
  2fa5da:	6918      	ldr	r0, [r3, #16]
  2fa5dc:	f784 ebd8 	blx	27ed90 <_stack+0x1fed90>
  2fa5e0:	4918      	ldr	r1, [pc, #96]	(2fa644 <_ZN14ScriptCommands10CamDefault5setupEv+0xb4>)
  2fa5e2:	f784 ed68 	blx	27f0b4 <_stack+0x1ff0b4>
  2fa5e6:	2200      	movs	r2, #0
  2fa5e8:	1c03      	adds	r3, r0, #0
  2fa5ea:	9200      	str	r2, [sp, #0]
  2fa5ec:	1c28      	adds	r0, r5, #0
  2fa5ee:	2100      	movs	r1, #0
  2fa5f0:	1c22      	adds	r2, r4, #0
  2fa5f2:	f056 f9d9 	bl	3509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  2fa5f6:	b003      	add	sp, #12
  2fa5f8:	bc0c      	pop	{r2, r3}
  2fa5fa:	4690      	mov	r8, r2
  2fa5fc:	469a      	mov	sl, r3
  2fa5fe:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2fa600:	6830      	ldr	r0, [r6, #0]
  2fa602:	3004      	adds	r0, #4
  2fa604:	f794 f8a4 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  2fa608:	2800      	cmp	r0, #0
  2fa60a:	d0db      	beq.n	2fa5c4 <_ZN14ScriptCommands10CamDefault5setupEv+0x34>
  2fa60c:	1c28      	adds	r0, r5, #0
  2fa60e:	f7a3 ff6d 	bl	29e4ec <_ZN17GameObjectManager12isHelicopterEP11LevelObject>
  2fa612:	1e04      	subs	r4, r0, #0
  2fa614:	d009      	beq.n	2fa62a <_ZN14ScriptCommands10CamDefault5setupEv+0x9a>
  2fa616:	f056 fc29 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2fa61a:	4653      	mov	r3, sl
  2fa61c:	9300      	str	r3, [sp, #0]
  2fa61e:	2102      	movs	r1, #2
  2fa620:	1c2a      	adds	r2, r5, #0
  2fa622:	4b09      	ldr	r3, [pc, #36]	(2fa648 <_ZN14ScriptCommands10CamDefault5setupEv+0xb8>)
  2fa624:	f056 f9c0 	bl	3509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  2fa628:	e7e5      	b.n	2fa5f6 <_ZN14ScriptCommands10CamDefault5setupEv+0x66>
  2fa62a:	f056 fc1f 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2fa62e:	2101      	movs	r1, #1
  2fa630:	1c2a      	adds	r2, r5, #0
  2fa632:	4b05      	ldr	r3, [pc, #20]	(2fa648 <_ZN14ScriptCommands10CamDefault5setupEv+0xb8>)
  2fa634:	9400      	str	r4, [sp, #0]
  2fa636:	f056 f9b7 	bl	3509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  2fa63a:	e7dc      	b.n	2fa5f6 <_ZN14ScriptCommands10CamDefault5setupEv+0x66>
  2fa63c:	003795de 	.word	0x003795de
  2fa640:	00002844 	.word	0x00002844
  2fa644:	447a0000 	.word	0x447a0000
  2fa648:	3dcccccd 	.word	0x3dcccccd
