/* _ZN5Menus14InfoStatisticsC2Ev
 * Menus::InfoStatistics::InfoStatistics()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51751
 * Address: 0x0035d1dd  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51751
 * Status: analysis listing
 */

0035d1dc <_ZN5Menus14InfoStatisticsC2Ev>:
  35d1dc:	b530      	push	{r4, r5, lr}
  35d1de:	4d0c      	ldr	r5, [pc, #48]	(35d210 <_ZN5Menus14InfoStatisticsC2Ev+0x34>)
  35d1e0:	490c      	ldr	r1, [pc, #48]	(35d214 <_ZN5Menus14InfoStatisticsC2Ev+0x38>)
  35d1e2:	b083      	sub	sp, #12
  35d1e4:	447d      	add	r5, pc
  35d1e6:	1869      	adds	r1, r5, r1
  35d1e8:	1c04      	adds	r4, r0, #0
  35d1ea:	f7ff ffb7 	bl	35d15c <_ZN5Menus5InfosC2EPKc>
  35d1ee:	4b0a      	ldr	r3, [pc, #40]	(35d218 <_ZN5Menus14InfoStatisticsC2Ev+0x3c>)
  35d1f0:	2201      	movs	r2, #1
  35d1f2:	1c20      	adds	r0, r4, #0
  35d1f4:	58eb      	ldr	r3, [r5, r3]
  35d1f6:	a901      	add	r1, sp, #4
  35d1f8:	305c      	adds	r0, #92
  35d1fa:	3308      	adds	r3, #8
  35d1fc:	6023      	str	r3, [r4, #0]
  35d1fe:	2371      	movs	r3, #113
  35d200:	54e2      	strb	r2, [r4, r3]
  35d202:	230c      	movs	r3, #12
  35d204:	9301      	str	r3, [sp, #4]
  35d206:	f7ff fd81 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35d20a:	b003      	add	sp, #12
  35d20c:	1c20      	adds	r0, r4, #0
  35d20e:	bd30      	pop	{r4, r5, pc}
  35d210:	003169a0 	.word	0x003169a0
  35d214:	fff4febc 	.word	0xfff4febc
  35d218:	00000764 	.word	0x00000764
