/* _ZN7EnvZoneD2Ev
 * EnvZone::~EnvZone()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52075
 * Address: 0x003216c9  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52075
 * Status: analysis listing
 */

003216c8 <_ZN7EnvZoneD2Ev>:
  3216c8:	b510      	push	{r4, lr}
  3216ca:	4b0c      	ldr	r3, [pc, #48]	(3216fc <_ZN7EnvZoneD2Ev+0x34>)
  3216cc:	4a0c      	ldr	r2, [pc, #48]	(321700 <_ZN7EnvZoneD2Ev+0x38>)
  3216ce:	1c04      	adds	r4, r0, #0
  3216d0:	447b      	add	r3, pc
  3216d2:	589a      	ldr	r2, [r3, r2]
  3216d4:	3208      	adds	r2, #8
  3216d6:	6002      	str	r2, [r0, #0]
  3216d8:	6e00      	ldr	r0, [r0, #96]
  3216da:	2800      	cmp	r0, #0
  3216dc:	d001      	beq.n	3216e2 <_ZN7EnvZoneD2Ev+0x1a>
  3216de:	f75f fea1 	bl	281424 <_ZdlPv>
  3216e2:	2300      	movs	r3, #0
  3216e4:	6623      	str	r3, [r4, #96]
  3216e6:	f7ff fb51 	bl	320d8c <_ZN10EnvZoneMgr3GetEv>
  3216ea:	1c21      	adds	r1, r4, #0
  3216ec:	f7ff ffa0 	bl	321630 <_ZN10EnvZoneMgr6RemoveEP7EnvZone>
  3216f0:	1c20      	adds	r0, r4, #0
  3216f2:	f780 fe17 	bl	2a2324 <_ZN11LevelObjectD2Ev>
  3216f6:	1c20      	adds	r0, r4, #0
  3216f8:	bd10      	pop	{r4, pc}
  3216fa:	46c0      	nop			(mov r8, r8)
  3216fc:	003524b4 	.word	0x003524b4
  321700:	00001484 	.word	0x00001484
