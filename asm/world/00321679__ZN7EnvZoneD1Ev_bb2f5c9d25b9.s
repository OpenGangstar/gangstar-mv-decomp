/* _ZN7EnvZoneD1Ev
 * EnvZone::~EnvZone()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57313
 * Address: 0x00321679  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57313
 * Status: analysis listing
 */

00321678 <_ZN7EnvZoneD1Ev>:
  321678:	b510      	push	{r4, lr}
  32167a:	4b0c      	ldr	r3, [pc, #48]	(3216ac <_ZN7EnvZoneD1Ev+0x34>)
  32167c:	4a0c      	ldr	r2, [pc, #48]	(3216b0 <_ZN7EnvZoneD1Ev+0x38>)
  32167e:	1c04      	adds	r4, r0, #0
  321680:	447b      	add	r3, pc
  321682:	589a      	ldr	r2, [r3, r2]
  321684:	3208      	adds	r2, #8
  321686:	6002      	str	r2, [r0, #0]
  321688:	6e00      	ldr	r0, [r0, #96]
  32168a:	2800      	cmp	r0, #0
  32168c:	d001      	beq.n	321692 <_ZN7EnvZoneD1Ev+0x1a>
  32168e:	f75f fec9 	bl	281424 <_ZdlPv>
  321692:	2300      	movs	r3, #0
  321694:	6623      	str	r3, [r4, #96]
  321696:	f7ff fb79 	bl	320d8c <_ZN10EnvZoneMgr3GetEv>
  32169a:	1c21      	adds	r1, r4, #0
  32169c:	f7ff ffc8 	bl	321630 <_ZN10EnvZoneMgr6RemoveEP7EnvZone>
  3216a0:	1c20      	adds	r0, r4, #0
  3216a2:	f780 fe3f 	bl	2a2324 <_ZN11LevelObjectD2Ev>
  3216a6:	1c20      	adds	r0, r4, #0
  3216a8:	bd10      	pop	{r4, pc}
  3216aa:	46c0      	nop			(mov r8, r8)
  3216ac:	00352504 	.word	0x00352504
  3216b0:	00001484 	.word	0x00001484
