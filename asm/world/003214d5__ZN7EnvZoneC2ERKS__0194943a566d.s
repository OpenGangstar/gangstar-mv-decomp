/* _ZN7EnvZoneC2ERKS_
 * EnvZone::EnvZone(EnvZone const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60827
 * Address: 0x003214d5  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60827
 * Status: analysis listing
 */

003214d4 <_ZN7EnvZoneC2ERKS_>:
  3214d4:	b570      	push	{r4, r5, r6, lr}
  3214d6:	4e0f      	ldr	r6, [pc, #60]	(321514 <_ZN7EnvZoneC2ERKS_+0x40>)
  3214d8:	1c04      	adds	r4, r0, #0
  3214da:	1c0d      	adds	r5, r1, #0
  3214dc:	f77e f89a 	bl	29f614 <_ZN11LevelObjectC2Ev>
  3214e0:	4b0d      	ldr	r3, [pc, #52]	(321518 <_ZN7EnvZoneC2ERKS_+0x44>)
  3214e2:	447e      	add	r6, pc
  3214e4:	1c20      	adds	r0, r4, #0
  3214e6:	58f3      	ldr	r3, [r6, r3]
  3214e8:	3308      	adds	r3, #8
  3214ea:	6023      	str	r3, [r4, #0]
  3214ec:	6aeb      	ldr	r3, [r5, #44]
  3214ee:	62e3      	str	r3, [r4, #44]
  3214f0:	6b2b      	ldr	r3, [r5, #48]
  3214f2:	6323      	str	r3, [r4, #48]
  3214f4:	6b6b      	ldr	r3, [r5, #52]
  3214f6:	6363      	str	r3, [r4, #52]
  3214f8:	6bab      	ldr	r3, [r5, #56]
  3214fa:	63a3      	str	r3, [r4, #56]
  3214fc:	6beb      	ldr	r3, [r5, #60]
  3214fe:	63e3      	str	r3, [r4, #60]
  321500:	6c2b      	ldr	r3, [r5, #64]
  321502:	6423      	str	r3, [r4, #64]
  321504:	6c6b      	ldr	r3, [r5, #68]
  321506:	6463      	str	r3, [r4, #68]
  321508:	6cab      	ldr	r3, [r5, #72]
  32150a:	64a3      	str	r3, [r4, #72]
  32150c:	6ceb      	ldr	r3, [r5, #76]
  32150e:	64e3      	str	r3, [r4, #76]
  321510:	bd70      	pop	{r4, r5, r6, pc}
  321512:	46c0      	nop			(mov r8, r8)
  321514:	003526a2 	.word	0x003526a2
  321518:	00001484 	.word	0x00001484
