/* _ZNK9HudScreen18isInsideScreenZoneEP11LevelObjectN6glitch4core4rectIiEE
 * HudScreen::isInsideScreenZone(LevelObject*, glitch::core::rect<int>) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60174
 * Address: 0x002bd6fd  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen; source-marker subsystem differs:ui
 * Source file candidate: Screen.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60174
 * Status: analysis listing
 */

002bd6fc <_ZNK9HudScreen18isInsideScreenZoneEP11LevelObjectN6glitch4core4rectIiEE>:
  2bd6fc:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bd6fe:	4647      	mov	r7, r8
  2bd700:	b480      	push	{r7}
  2bd702:	b086      	sub	sp, #24
  2bd704:	1c16      	adds	r6, r2, #0
  2bd706:	1c0c      	adds	r4, r1, #0
  2bd708:	f7c4 fe7e 	bl	282408 <_ZN11Application11GetInstanceEv>
  2bd70c:	4b19      	ldr	r3, [pc, #100]	(2bd774 <_ZNK9HudScreen18isInsideScreenZoneEP11LevelObjectN6glitch4core4rectIiEE+0x78>)
  2bd70e:	af01      	add	r7, sp, #4
  2bd710:	1c21      	adds	r1, r4, #0
  2bd712:	58c3      	ldr	r3, [r0, r3]
  2bd714:	1c38      	adds	r0, r7, #0
  2bd716:	69db      	ldr	r3, [r3, #28]
  2bd718:	6add      	ldr	r5, [r3, #44]
  2bd71a:	682b      	ldr	r3, [r5, #0]
  2bd71c:	699b      	ldr	r3, [r3, #24]
  2bd71e:	4698      	mov	r8, r3
  2bd720:	6823      	ldr	r3, [r4, #0]
  2bd722:	ac04      	add	r4, sp, #16
  2bd724:	6ddb      	ldr	r3, [r3, #92]
  2bd726:	4798      	blx	r3
  2bd728:	f093 fba0 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2bd72c:	1c29      	adds	r1, r5, #0
  2bd72e:	6803      	ldr	r3, [r0, #0]
  2bd730:	1c3a      	adds	r2, r7, #0
  2bd732:	1c20      	adds	r0, r4, #0
  2bd734:	47c0      	blx	r8
  2bd736:	6863      	ldr	r3, [r4, #4]
  2bd738:	68f2      	ldr	r2, [r6, #12]
  2bd73a:	9804      	ldr	r0, [sp, #16]
  2bd73c:	1c19      	adds	r1, r3, #0
  2bd73e:	390a      	subs	r1, #10
  2bd740:	4291      	cmp	r1, r2
  2bd742:	da03      	bge.n	2bd74c <_ZNK9HudScreen18isInsideScreenZoneEP11LevelObjectN6glitch4core4rectIiEE+0x50>
  2bd744:	6872      	ldr	r2, [r6, #4]
  2bd746:	330a      	adds	r3, #10
  2bd748:	4293      	cmp	r3, r2
  2bd74a:	dc04      	bgt.n	2bd756 <_ZNK9HudScreen18isInsideScreenZoneEP11LevelObjectN6glitch4core4rectIiEE+0x5a>
  2bd74c:	2000      	movs	r0, #0
  2bd74e:	b006      	add	sp, #24
  2bd750:	bc04      	pop	{r2}
  2bd752:	4690      	mov	r8, r2
  2bd754:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2bd756:	68b3      	ldr	r3, [r6, #8]
  2bd758:	1c02      	adds	r2, r0, #0
  2bd75a:	3a0a      	subs	r2, #10
  2bd75c:	429a      	cmp	r2, r3
  2bd75e:	daf5      	bge.n	2bd74c <_ZNK9HudScreen18isInsideScreenZoneEP11LevelObjectN6glitch4core4rectIiEE+0x50>
  2bd760:	6832      	ldr	r2, [r6, #0]
  2bd762:	300a      	adds	r0, #10
  2bd764:	2301      	movs	r3, #1
  2bd766:	4290      	cmp	r0, r2
  2bd768:	dc00      	bgt.n	2bd76c <_ZNK9HudScreen18isInsideScreenZoneEP11LevelObjectN6glitch4core4rectIiEE+0x70>
  2bd76a:	2300      	movs	r3, #0
  2bd76c:	0618      	lsls	r0, r3, #24
  2bd76e:	0e00      	lsrs	r0, r0, #24
  2bd770:	e7ed      	b.n	2bd74e <_ZNK9HudScreen18isInsideScreenZoneEP11LevelObjectN6glitch4core4rectIiEE+0x52>
  2bd772:	46c0      	nop			(mov r8, r8)
  2bd774:	000179bc 	.word	0x000179bc
