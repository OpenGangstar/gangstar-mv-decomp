/* _ZN15GSCarRepairMenu6draw2dEPK12StateMachine
 * GSCarRepairMenu::draw2d(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72369
 * Address: 0x00299421  Size: 0x80
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCarRepairMenu
 * Source file candidate: GSCarRepairMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72369
 * Status: analysis listing
 */

00299420 <_ZN15GSCarRepairMenu6draw2dEPK12StateMachine>:
  299420:	b530      	push	{r4, r5, lr}
  299422:	6842      	ldr	r2, [r0, #4]
  299424:	b089      	sub	sp, #36
  299426:	1c03      	adds	r3, r0, #0
  299428:	2a00      	cmp	r2, #0
  29942a:	d005      	beq.n	299438 <_ZN15GSCarRepairMenu6draw2dEPK12StateMachine+0x18>
  29942c:	2a02      	cmp	r2, #2
  29942e:	d005      	beq.n	29943c <_ZN15GSCarRepairMenu6draw2dEPK12StateMachine+0x1c>
  299430:	2a03      	cmp	r2, #3
  299432:	d02c      	beq.n	29948e <_ZN15GSCarRepairMenu6draw2dEPK12StateMachine+0x6e>
  299434:	2a01      	cmp	r2, #1
  299436:	d01e      	beq.n	299476 <_ZN15GSCarRepairMenu6draw2dEPK12StateMachine+0x56>
  299438:	b009      	add	sp, #36
  29943a:	bd30      	pop	{r4, r5, pc}
  29943c:	25ff      	movs	r5, #255
  29943e:	f7e8 ffe3 	bl	282408 <_ZN11Application11GetInstanceEv>
  299442:	4b16      	ldr	r3, [pc, #88]	(29949c <_ZN15GSCarRepairMenu6draw2dEPK12StateMachine+0x7c>)
  299444:	a907      	add	r1, sp, #28
  299446:	aa06      	add	r2, sp, #24
  299448:	58c3      	ldr	r3, [r0, r3]
  29944a:	695c      	ldr	r4, [r3, #20]
  29944c:	f7ea f93e 	bl	2836cc <_ZNK11Application19GetScreenDimensionsERiS0_>
  299450:	aa05      	add	r2, sp, #20
  299452:	2300      	movs	r3, #0
  299454:	70d5      	strb	r5, [r2, #3]
  299456:	7013      	strb	r3, [r2, #0]
  299458:	7053      	strb	r3, [r2, #1]
  29945a:	7093      	strb	r3, [r2, #2]
  29945c:	aa01      	add	r2, sp, #4
  29945e:	6053      	str	r3, [r2, #4]
  299460:	9301      	str	r3, [sp, #4]
  299462:	9b07      	ldr	r3, [sp, #28]
  299464:	1c20      	adds	r0, r4, #0
  299466:	9905      	ldr	r1, [sp, #20]
  299468:	6093      	str	r3, [r2, #8]
  29946a:	9b06      	ldr	r3, [sp, #24]
  29946c:	60d3      	str	r3, [r2, #12]
  29946e:	2300      	movs	r3, #0
  299470:	f1ce ff2a 	bl	4682c8 <_ZN6glitch5video9C2DDriver15draw2DRectangleENS0_6SColorERKNS_4core4rectIiEEPS6_>
  299474:	e7e0      	b.n	299438 <_ZN15GSCarRepairMenu6draw2dEPK12StateMachine+0x18>
  299476:	68c2      	ldr	r2, [r0, #12]
  299478:	6899      	ldr	r1, [r3, #8]
  29947a:	0210      	lsls	r0, r2, #8
  29947c:	1a10      	subs	r0, r2, r0
  29947e:	f7e5 e9be 	blx	27e7fc <_stack+0x1fe7fc>
  299482:	30ff      	adds	r0, #255
  299484:	2800      	cmp	r0, #0
  299486:	ddd7      	ble.n	299438 <_ZN15GSCarRepairMenu6draw2dEPK12StateMachine+0x18>
  299488:	0605      	lsls	r5, r0, #24
  29948a:	0e2d      	lsrs	r5, r5, #24
  29948c:	e7d7      	b.n	29943e <_ZN15GSCarRepairMenu6draw2dEPK12StateMachine+0x1e>
  29948e:	68c2      	ldr	r2, [r0, #12]
  299490:	6899      	ldr	r1, [r3, #8]
  299492:	0210      	lsls	r0, r2, #8
  299494:	1a80      	subs	r0, r0, r2
  299496:	f7e5 e9b2 	blx	27e7fc <_stack+0x1fe7fc>
  29949a:	e7f3      	b.n	299484 <_ZN15GSCarRepairMenu6draw2dEPK12StateMachine+0x64>
  29949c:	000179bc 	.word	0x000179bc
