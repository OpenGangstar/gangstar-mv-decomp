/* _ZN5Menus14InfoStatisticsD1Ev
 * Menus::InfoStatistics::~InfoStatistics()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58918
 * Address: 0x0035c48d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58918
 * Status: analysis listing
 */

0035c48c <_ZN5Menus14InfoStatisticsD1Ev>:
  35c48c:	b510      	push	{r4, lr}
  35c48e:	4b05      	ldr	r3, [pc, #20]	(35c4a4 <_ZN5Menus14InfoStatisticsD1Ev+0x18>)
  35c490:	4a05      	ldr	r2, [pc, #20]	(35c4a8 <_ZN5Menus14InfoStatisticsD1Ev+0x1c>)
  35c492:	1c04      	adds	r4, r0, #0
  35c494:	447b      	add	r3, pc
  35c496:	589a      	ldr	r2, [r3, r2]
  35c498:	3208      	adds	r2, #8
  35c49a:	6002      	str	r2, [r0, #0]
  35c49c:	f7ff fe78 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c4a0:	1c20      	adds	r0, r4, #0
  35c4a2:	bd10      	pop	{r4, pc}
  35c4a4:	003176f0 	.word	0x003176f0
  35c4a8:	000032c4 	.word	0x000032c4
