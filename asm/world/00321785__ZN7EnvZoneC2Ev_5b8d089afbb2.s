/* _ZN7EnvZoneC2Ev
 * EnvZone::EnvZone()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70510
 * Address: 0x00321785  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70510
 * Status: analysis listing
 */

00321784 <_ZN7EnvZoneC2Ev>:
  321784:	b570      	push	{r4, r5, r6, lr}
  321786:	4d10      	ldr	r5, [pc, #64]	(3217c8 <_ZN7EnvZoneC2Ev+0x44>)
  321788:	1c04      	adds	r4, r0, #0
  32178a:	f77d ff43 	bl	29f614 <_ZN11LevelObjectC2Ev>
  32178e:	4b0f      	ldr	r3, [pc, #60]	(3217cc <_ZN7EnvZoneC2Ev+0x48>)
  321790:	447d      	add	r5, pc
  321792:	58eb      	ldr	r3, [r5, r3]
  321794:	3308      	adds	r3, #8
  321796:	6023      	str	r3, [r4, #0]
  321798:	4b0d      	ldr	r3, [pc, #52]	(3217d0 <_ZN7EnvZoneC2Ev+0x4c>)
  32179a:	62e3      	str	r3, [r4, #44]
  32179c:	6323      	str	r3, [r4, #48]
  32179e:	6363      	str	r3, [r4, #52]
  3217a0:	23fe      	movs	r3, #254
  3217a2:	059b      	lsls	r3, r3, #22
  3217a4:	63a3      	str	r3, [r4, #56]
  3217a6:	63e3      	str	r3, [r4, #60]
  3217a8:	6423      	str	r3, [r4, #64]
  3217aa:	f7ff faef 	bl	320d8c <_ZN10EnvZoneMgr3GetEv>
  3217ae:	1c21      	adds	r1, r4, #0
  3217b0:	f7ff ffa8 	bl	321704 <_ZN10EnvZoneMgr3AddEP7EnvZone>
  3217b4:	2301      	movs	r3, #1
  3217b6:	425b      	negs	r3, r3
  3217b8:	6523      	str	r3, [r4, #80]
  3217ba:	6563      	str	r3, [r4, #84]
  3217bc:	65a3      	str	r3, [r4, #88]
  3217be:	65e3      	str	r3, [r4, #92]
  3217c0:	2300      	movs	r3, #0
  3217c2:	1c20      	adds	r0, r4, #0
  3217c4:	6623      	str	r3, [r4, #96]
  3217c6:	bd70      	pop	{r4, r5, r6, pc}
  3217c8:	003523f4 	.word	0x003523f4
  3217cc:	00001484 	.word	0x00001484
  3217d0:	bf800000 	.word	0xbf800000
