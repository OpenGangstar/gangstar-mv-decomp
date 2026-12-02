/* _ZN14ScriptCommands10ActorGetIn4skipEv
 * ScriptCommands::ActorGetIn::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65493
 * Address: 0x002f3409  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65493
 * Status: analysis listing
 */

002f3408 <_ZN14ScriptCommands10ActorGetIn4skipEv>:
  2f3408:	b570      	push	{r4, r5, r6, lr}
  2f340a:	1c04      	adds	r4, r0, #0
  2f340c:	69a1      	ldr	r1, [r4, #24]
  2f340e:	6840      	ldr	r0, [r0, #4]
  2f3410:	f7f4 fd32 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3414:	6a21      	ldr	r1, [r4, #32]
  2f3416:	1c06      	adds	r6, r0, #0
  2f3418:	6860      	ldr	r0, [r4, #4]
  2f341a:	f7f4 fd2d 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f341e:	4d13      	ldr	r5, [pc, #76]	(2f346c <_ZN14ScriptCommands10ActorGetIn4skipEv+0x64>)
  2f3420:	7c63      	ldrb	r3, [r4, #17]
  2f3422:	1c01      	adds	r1, r0, #0
  2f3424:	447d      	add	r5, pc
  2f3426:	2b00      	cmp	r3, #0
  2f3428:	d016      	beq.n	2f3458 <_ZN14ScriptCommands10ActorGetIn4skipEv+0x50>
  2f342a:	23ce      	movs	r3, #206
  2f342c:	00db      	lsls	r3, r3, #3
  2f342e:	2201      	movs	r2, #1
  2f3430:	50f2      	str	r2, [r6, r3]
  2f3432:	4b0f      	ldr	r3, [pc, #60]	(2f3470 <_ZN14ScriptCommands10ActorGetIn4skipEv+0x68>)
  2f3434:	58ea      	ldr	r2, [r5, r3]
  2f3436:	2324      	movs	r3, #36
  2f3438:	5cf3      	ldrb	r3, [r6, r3]
  2f343a:	5cd3      	ldrb	r3, [r2, r3]
  2f343c:	061b      	lsls	r3, r3, #24
  2f343e:	161b      	asrs	r3, r3, #24
  2f3440:	2b08      	cmp	r3, #8
  2f3442:	d00e      	beq.n	2f3462 <_ZN14ScriptCommands10ActorGetIn4skipEv+0x5a>
  2f3444:	2b0b      	cmp	r3, #11
  2f3446:	d103      	bne.n	2f3450 <_ZN14ScriptCommands10ActorGetIn4skipEv+0x48>
  2f3448:	1f30      	subs	r0, r6, #4
  2f344a:	6803      	ldr	r3, [r0, #0]
  2f344c:	6e5b      	ldr	r3, [r3, #100]
  2f344e:	4798      	blx	r3
  2f3450:	7c22      	ldrb	r2, [r4, #16]
  2f3452:	4b08      	ldr	r3, [pc, #32]	(2f3474 <_ZN14ScriptCommands10ActorGetIn4skipEv+0x6c>)
  2f3454:	54f2      	strb	r2, [r6, r3]
  2f3456:	bd70      	pop	{r4, r5, r6, pc}
  2f3458:	23ce      	movs	r3, #206
  2f345a:	00db      	lsls	r3, r3, #3
  2f345c:	2202      	movs	r2, #2
  2f345e:	50f2      	str	r2, [r6, r3]
  2f3460:	e7e7      	b.n	2f3432 <_ZN14ScriptCommands10ActorGetIn4skipEv+0x2a>
  2f3462:	1c30      	adds	r0, r6, #0
  2f3464:	f022 fd5a 	bl	315f1c <_ZN9Character13moveToVehicleEP7Vehicle>
  2f3468:	e7f2      	b.n	2f3450 <_ZN14ScriptCommands10ActorGetIn4skipEv+0x48>
  2f346a:	46c0      	nop			(mov r8, r8)
  2f346c:	00380760 	.word	0x00380760
  2f3470:	000005a4 	.word	0x000005a4
  2f3474:	00000454 	.word	0x00000454
