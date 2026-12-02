/* _ZN5Menus8Tutorial6NotifyEPK10MenuWidgeti
 * Menus::Tutorial::Notify(MenuWidget const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59465
 * Address: 0x0035944d  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59465
 * Status: analysis listing
 */

0035944c <_ZN5Menus8Tutorial6NotifyEPK10MenuWidgeti>:
  35944c:	b530      	push	{r4, r5, lr}
  35944e:	b083      	sub	sp, #12
  359450:	1c0c      	adds	r4, r1, #0
  359452:	1c15      	adds	r5, r2, #0
  359454:	f7ff fb5a 	bl	358b0c <_ZN9MenuState6NotifyEPK10MenuWidgeti>
  359458:	2301      	movs	r3, #1
  35945a:	2800      	cmp	r0, #0
  35945c:	d002      	beq.n	359464 <_ZN5Menus8Tutorial6NotifyEPK10MenuWidgeti+0x18>
  35945e:	b003      	add	sp, #12
  359460:	1c18      	adds	r0, r3, #0
  359462:	bd30      	pop	{r4, r5, pc}
  359464:	f7fc fd3a 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  359468:	23f6      	movs	r3, #246
  35946a:	005b      	lsls	r3, r3, #1
  35946c:	58c2      	ldr	r2, [r0, r3]
  35946e:	2300      	movs	r3, #0
  359470:	2a17      	cmp	r2, #23
  359472:	dc03      	bgt.n	35947c <_ZN5Menus8Tutorial6NotifyEPK10MenuWidgeti+0x30>
  359474:	42a3      	cmp	r3, r4
  359476:	d007      	beq.n	359488 <_ZN5Menus8Tutorial6NotifyEPK10MenuWidgeti+0x3c>
  359478:	2300      	movs	r3, #0
  35947a:	e7f0      	b.n	35945e <_ZN5Menus8Tutorial6NotifyEPK10MenuWidgeti+0x12>
  35947c:	23f4      	movs	r3, #244
  35947e:	005b      	lsls	r3, r3, #1
  359480:	58c3      	ldr	r3, [r0, r3]
  359482:	6ddb      	ldr	r3, [r3, #92]
  359484:	42a3      	cmp	r3, r4
  359486:	d1f7      	bne.n	359478 <_ZN5Menus8Tutorial6NotifyEPK10MenuWidgeti+0x2c>
  359488:	2d01      	cmp	r5, #1
  35948a:	d1f5      	bne.n	359478 <_ZN5Menus8Tutorial6NotifyEPK10MenuWidgeti+0x2c>
  35948c:	f7fb ffd2 	bl	355434 <_ZN11MenuManager13closeTutorialEv>
  359490:	f72b fd84 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  359494:	2300      	movs	r3, #0
  359496:	216b      	movs	r1, #107
  359498:	2200      	movs	r2, #0
  35949a:	9300      	str	r3, [sp, #0]
  35949c:	f015 fa46 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  3594a0:	2301      	movs	r3, #1
  3594a2:	e7dc      	b.n	35945e <_ZN5Menus8Tutorial6NotifyEPK10MenuWidgeti+0x12>
