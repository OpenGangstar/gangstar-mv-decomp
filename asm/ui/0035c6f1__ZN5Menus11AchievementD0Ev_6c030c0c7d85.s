/* _ZN5Menus11AchievementD0Ev
 * Menus::Achievement::~Achievement()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67262
 * Address: 0x0035c6f1  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67262
 * Status: analysis listing
 */

0035c6f0 <_ZN5Menus11AchievementD0Ev>:
  35c6f0:	b510      	push	{r4, lr}
  35c6f2:	4b07      	ldr	r3, [pc, #28]	(35c710 <_ZN5Menus11AchievementD0Ev+0x20>)
  35c6f4:	4a07      	ldr	r2, [pc, #28]	(35c714 <_ZN5Menus11AchievementD0Ev+0x24>)
  35c6f6:	1c04      	adds	r4, r0, #0
  35c6f8:	447b      	add	r3, pc
  35c6fa:	589a      	ldr	r2, [r3, r2]
  35c6fc:	3208      	adds	r2, #8
  35c6fe:	6002      	str	r2, [r0, #0]
  35c700:	f7ff fd46 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c704:	1c20      	adds	r0, r4, #0
  35c706:	f724 fe8d 	bl	281424 <_ZdlPv>
  35c70a:	1c20      	adds	r0, r4, #0
  35c70c:	bd10      	pop	{r4, pc}
  35c70e:	46c0      	nop			(mov r8, r8)
  35c710:	0031748c 	.word	0x0031748c
  35c714:	00000bb8 	.word	0x00000bb8
