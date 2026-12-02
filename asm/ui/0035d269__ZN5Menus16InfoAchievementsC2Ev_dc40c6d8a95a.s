/* _ZN5Menus16InfoAchievementsC2Ev
 * Menus::InfoAchievements::InfoAchievements()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67401
 * Address: 0x0035d269  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67401
 * Status: analysis listing
 */

0035d268 <_ZN5Menus16InfoAchievementsC2Ev>:
  35d268:	b530      	push	{r4, r5, lr}
  35d26a:	4d0f      	ldr	r5, [pc, #60]	(35d2a8 <_ZN5Menus16InfoAchievementsC2Ev+0x40>)
  35d26c:	490f      	ldr	r1, [pc, #60]	(35d2ac <_ZN5Menus16InfoAchievementsC2Ev+0x44>)
  35d26e:	b085      	sub	sp, #20
  35d270:	447d      	add	r5, pc
  35d272:	1869      	adds	r1, r5, r1
  35d274:	1c04      	adds	r4, r0, #0
  35d276:	f7ff ff71 	bl	35d15c <_ZN5Menus5InfosC2EPKc>
  35d27a:	4b0d      	ldr	r3, [pc, #52]	(35d2b0 <_ZN5Menus16InfoAchievementsC2Ev+0x48>)
  35d27c:	2201      	movs	r2, #1
  35d27e:	a901      	add	r1, sp, #4
  35d280:	58eb      	ldr	r3, [r5, r3]
  35d282:	1c20      	adds	r0, r4, #0
  35d284:	305c      	adds	r0, #92
  35d286:	3308      	adds	r3, #8
  35d288:	6023      	str	r3, [r4, #0]
  35d28a:	2371      	movs	r3, #113
  35d28c:	54e2      	strb	r2, [r4, r3]
  35d28e:	230b      	movs	r3, #11
  35d290:	9301      	str	r3, [sp, #4]
  35d292:	2312      	movs	r3, #18
  35d294:	604b      	str	r3, [r1, #4]
  35d296:	230f      	movs	r3, #15
  35d298:	608b      	str	r3, [r1, #8]
  35d29a:	2203      	movs	r2, #3
  35d29c:	f7ff fd36 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35d2a0:	b005      	add	sp, #20
  35d2a2:	1c20      	adds	r0, r4, #0
  35d2a4:	bd30      	pop	{r4, r5, pc}
  35d2a6:	46c0      	nop			(mov r8, r8)
  35d2a8:	00316914 	.word	0x00316914
  35d2ac:	fff4fdf8 	.word	0xfff4fdf8
  35d2b0:	00002bb8 	.word	0x00002bb8
