/* _ZN5Menus14InfoStatisticsD0Ev
 * Menus::InfoStatistics::~InfoStatistics()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67358
 * Address: 0x0035ca39  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67358
 * Status: analysis listing
 */

0035ca38 <_ZN5Menus14InfoStatisticsD0Ev>:
  35ca38:	b510      	push	{r4, lr}
  35ca3a:	4b07      	ldr	r3, [pc, #28]	(35ca58 <_ZN5Menus14InfoStatisticsD0Ev+0x20>)
  35ca3c:	4a07      	ldr	r2, [pc, #28]	(35ca5c <_ZN5Menus14InfoStatisticsD0Ev+0x24>)
  35ca3e:	1c04      	adds	r4, r0, #0
  35ca40:	447b      	add	r3, pc
  35ca42:	589a      	ldr	r2, [r3, r2]
  35ca44:	3208      	adds	r2, #8
  35ca46:	6002      	str	r2, [r0, #0]
  35ca48:	f7ff fba2 	bl	35c190 <_ZN9MenuStateD2Ev>
  35ca4c:	1c20      	adds	r0, r4, #0
  35ca4e:	f724 fce9 	bl	281424 <_ZdlPv>
  35ca52:	1c20      	adds	r0, r4, #0
  35ca54:	bd10      	pop	{r4, pc}
  35ca56:	46c0      	nop			(mov r8, r8)
  35ca58:	00317144 	.word	0x00317144
  35ca5c:	000032c4 	.word	0x000032c4
