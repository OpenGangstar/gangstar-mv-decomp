/* _ZN7EnvZoneC1Ev
 * EnvZone::EnvZone()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46615
 * Address: 0x00321735  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46615
 * Status: analysis listing
 */

00321734 <_ZN7EnvZoneC1Ev>:
  321734:	b570      	push	{r4, r5, r6, lr}
  321736:	4d10      	ldr	r5, [pc, #64]	(321778 <_ZN7EnvZoneC1Ev+0x44>)
  321738:	1c04      	adds	r4, r0, #0
  32173a:	f77d ff6b 	bl	29f614 <_ZN11LevelObjectC2Ev>
  32173e:	4b0f      	ldr	r3, [pc, #60]	(32177c <_ZN7EnvZoneC1Ev+0x48>)
  321740:	447d      	add	r5, pc
  321742:	58eb      	ldr	r3, [r5, r3]
  321744:	3308      	adds	r3, #8
  321746:	6023      	str	r3, [r4, #0]
  321748:	4b0d      	ldr	r3, [pc, #52]	(321780 <_ZN7EnvZoneC1Ev+0x4c>)
  32174a:	62e3      	str	r3, [r4, #44]
  32174c:	6323      	str	r3, [r4, #48]
  32174e:	6363      	str	r3, [r4, #52]
  321750:	23fe      	movs	r3, #254
  321752:	059b      	lsls	r3, r3, #22
  321754:	63a3      	str	r3, [r4, #56]
  321756:	63e3      	str	r3, [r4, #60]
  321758:	6423      	str	r3, [r4, #64]
  32175a:	f7ff fb17 	bl	320d8c <_ZN10EnvZoneMgr3GetEv>
  32175e:	1c21      	adds	r1, r4, #0
  321760:	f7ff ffd0 	bl	321704 <_ZN10EnvZoneMgr3AddEP7EnvZone>
  321764:	2301      	movs	r3, #1
  321766:	425b      	negs	r3, r3
  321768:	6523      	str	r3, [r4, #80]
  32176a:	6563      	str	r3, [r4, #84]
  32176c:	65a3      	str	r3, [r4, #88]
  32176e:	65e3      	str	r3, [r4, #92]
  321770:	2300      	movs	r3, #0
  321772:	1c20      	adds	r0, r4, #0
  321774:	6623      	str	r3, [r4, #96]
  321776:	bd70      	pop	{r4, r5, r6, pc}
  321778:	00352444 	.word	0x00352444
  32177c:	00001484 	.word	0x00001484
  321780:	bf800000 	.word	0xbf800000
