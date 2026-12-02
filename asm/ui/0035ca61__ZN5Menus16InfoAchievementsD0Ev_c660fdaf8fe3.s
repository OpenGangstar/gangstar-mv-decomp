/* _ZN5Menus16InfoAchievementsD0Ev
 * Menus::InfoAchievements::~InfoAchievements()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66905
 * Address: 0x0035ca61  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66905
 * Status: analysis listing
 */

0035ca60 <_ZN5Menus16InfoAchievementsD0Ev>:
  35ca60:	b510      	push	{r4, lr}
  35ca62:	4b07      	ldr	r3, [pc, #28]	(35ca80 <_ZN5Menus16InfoAchievementsD0Ev+0x20>)
  35ca64:	4a07      	ldr	r2, [pc, #28]	(35ca84 <_ZN5Menus16InfoAchievementsD0Ev+0x24>)
  35ca66:	1c04      	adds	r4, r0, #0
  35ca68:	447b      	add	r3, pc
  35ca6a:	589a      	ldr	r2, [r3, r2]
  35ca6c:	3208      	adds	r2, #8
  35ca6e:	6002      	str	r2, [r0, #0]
  35ca70:	f7ff fb8e 	bl	35c190 <_ZN9MenuStateD2Ev>
  35ca74:	1c20      	adds	r0, r4, #0
  35ca76:	f724 fcd5 	bl	281424 <_ZdlPv>
  35ca7a:	1c20      	adds	r0, r4, #0
  35ca7c:	bd10      	pop	{r4, pc}
  35ca7e:	46c0      	nop			(mov r8, r8)
  35ca80:	0031711c 	.word	0x0031711c
  35ca84:	000032c4 	.word	0x000032c4
