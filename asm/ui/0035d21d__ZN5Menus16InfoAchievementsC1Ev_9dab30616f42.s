/* _ZN5Menus16InfoAchievementsC1Ev
 * Menus::InfoAchievements::InfoAchievements()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71840
 * Address: 0x0035d21d  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71840
 * Status: analysis listing
 */

0035d21c <_ZN5Menus16InfoAchievementsC1Ev>:
  35d21c:	b530      	push	{r4, r5, lr}
  35d21e:	4d0f      	ldr	r5, [pc, #60]	(35d25c <_ZN5Menus16InfoAchievementsC1Ev+0x40>)
  35d220:	490f      	ldr	r1, [pc, #60]	(35d260 <_ZN5Menus16InfoAchievementsC1Ev+0x44>)
  35d222:	b085      	sub	sp, #20
  35d224:	447d      	add	r5, pc
  35d226:	1869      	adds	r1, r5, r1
  35d228:	1c04      	adds	r4, r0, #0
  35d22a:	f7ff ff97 	bl	35d15c <_ZN5Menus5InfosC2EPKc>
  35d22e:	4b0d      	ldr	r3, [pc, #52]	(35d264 <_ZN5Menus16InfoAchievementsC1Ev+0x48>)
  35d230:	2201      	movs	r2, #1
  35d232:	a901      	add	r1, sp, #4
  35d234:	58eb      	ldr	r3, [r5, r3]
  35d236:	1c20      	adds	r0, r4, #0
  35d238:	305c      	adds	r0, #92
  35d23a:	3308      	adds	r3, #8
  35d23c:	6023      	str	r3, [r4, #0]
  35d23e:	2371      	movs	r3, #113
  35d240:	54e2      	strb	r2, [r4, r3]
  35d242:	230b      	movs	r3, #11
  35d244:	9301      	str	r3, [sp, #4]
  35d246:	2312      	movs	r3, #18
  35d248:	604b      	str	r3, [r1, #4]
  35d24a:	230f      	movs	r3, #15
  35d24c:	608b      	str	r3, [r1, #8]
  35d24e:	2203      	movs	r2, #3
  35d250:	f7ff fd5c 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35d254:	b005      	add	sp, #20
  35d256:	1c20      	adds	r0, r4, #0
  35d258:	bd30      	pop	{r4, r5, pc}
  35d25a:	46c0      	nop			(mov r8, r8)
  35d25c:	00316960 	.word	0x00316960
  35d260:	fff4fdf8 	.word	0xfff4fdf8
  35d264:	00002bb8 	.word	0x00002bb8
