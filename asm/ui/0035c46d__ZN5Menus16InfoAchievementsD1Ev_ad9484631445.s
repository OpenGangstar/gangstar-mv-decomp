/* _ZN5Menus16InfoAchievementsD1Ev
 * Menus::InfoAchievements::~InfoAchievements()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62140
 * Address: 0x0035c46d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62140
 * Status: analysis listing
 */

0035c46c <_ZN5Menus16InfoAchievementsD1Ev>:
  35c46c:	b510      	push	{r4, lr}
  35c46e:	4b05      	ldr	r3, [pc, #20]	(35c484 <_ZN5Menus16InfoAchievementsD1Ev+0x18>)
  35c470:	4a05      	ldr	r2, [pc, #20]	(35c488 <_ZN5Menus16InfoAchievementsD1Ev+0x1c>)
  35c472:	1c04      	adds	r4, r0, #0
  35c474:	447b      	add	r3, pc
  35c476:	589a      	ldr	r2, [r3, r2]
  35c478:	3208      	adds	r2, #8
  35c47a:	6002      	str	r2, [r0, #0]
  35c47c:	f7ff fe88 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c480:	1c20      	adds	r0, r4, #0
  35c482:	bd10      	pop	{r4, pc}
  35c484:	00317710 	.word	0x00317710
  35c488:	000032c4 	.word	0x000032c4
