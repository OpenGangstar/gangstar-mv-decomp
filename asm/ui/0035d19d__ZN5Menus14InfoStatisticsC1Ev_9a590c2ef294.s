/* _ZN5Menus14InfoStatisticsC1Ev
 * Menus::InfoStatistics::InfoStatistics()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66461
 * Address: 0x0035d19d  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66461
 * Status: analysis listing
 */

0035d19c <_ZN5Menus14InfoStatisticsC1Ev>:
  35d19c:	b530      	push	{r4, r5, lr}
  35d19e:	4d0c      	ldr	r5, [pc, #48]	(35d1d0 <_ZN5Menus14InfoStatisticsC1Ev+0x34>)
  35d1a0:	490c      	ldr	r1, [pc, #48]	(35d1d4 <_ZN5Menus14InfoStatisticsC1Ev+0x38>)
  35d1a2:	b083      	sub	sp, #12
  35d1a4:	447d      	add	r5, pc
  35d1a6:	1869      	adds	r1, r5, r1
  35d1a8:	1c04      	adds	r4, r0, #0
  35d1aa:	f7ff ffd7 	bl	35d15c <_ZN5Menus5InfosC2EPKc>
  35d1ae:	4b0a      	ldr	r3, [pc, #40]	(35d1d8 <_ZN5Menus14InfoStatisticsC1Ev+0x3c>)
  35d1b0:	2201      	movs	r2, #1
  35d1b2:	1c20      	adds	r0, r4, #0
  35d1b4:	58eb      	ldr	r3, [r5, r3]
  35d1b6:	a901      	add	r1, sp, #4
  35d1b8:	305c      	adds	r0, #92
  35d1ba:	3308      	adds	r3, #8
  35d1bc:	6023      	str	r3, [r4, #0]
  35d1be:	2371      	movs	r3, #113
  35d1c0:	54e2      	strb	r2, [r4, r3]
  35d1c2:	230c      	movs	r3, #12
  35d1c4:	9301      	str	r3, [sp, #4]
  35d1c6:	f7ff fda1 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35d1ca:	b003      	add	sp, #12
  35d1cc:	1c20      	adds	r0, r4, #0
  35d1ce:	bd30      	pop	{r4, r5, pc}
  35d1d0:	003169e0 	.word	0x003169e0
  35d1d4:	fff4febc 	.word	0xfff4febc
  35d1d8:	00000764 	.word	0x00000764
