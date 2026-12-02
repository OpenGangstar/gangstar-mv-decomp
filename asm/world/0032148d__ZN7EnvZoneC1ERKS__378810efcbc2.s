/* _ZN7EnvZoneC1ERKS_
 * EnvZone::EnvZone(EnvZone const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56663
 * Address: 0x0032148d  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56663
 * Status: analysis listing
 */

0032148c <_ZN7EnvZoneC1ERKS_>:
  32148c:	b570      	push	{r4, r5, r6, lr}
  32148e:	4e0f      	ldr	r6, [pc, #60]	(3214cc <_ZN7EnvZoneC1ERKS_+0x40>)
  321490:	1c04      	adds	r4, r0, #0
  321492:	1c0d      	adds	r5, r1, #0
  321494:	f77e f8be 	bl	29f614 <_ZN11LevelObjectC2Ev>
  321498:	4b0d      	ldr	r3, [pc, #52]	(3214d0 <_ZN7EnvZoneC1ERKS_+0x44>)
  32149a:	447e      	add	r6, pc
  32149c:	1c20      	adds	r0, r4, #0
  32149e:	58f3      	ldr	r3, [r6, r3]
  3214a0:	3308      	adds	r3, #8
  3214a2:	6023      	str	r3, [r4, #0]
  3214a4:	6aeb      	ldr	r3, [r5, #44]
  3214a6:	62e3      	str	r3, [r4, #44]
  3214a8:	6b2b      	ldr	r3, [r5, #48]
  3214aa:	6323      	str	r3, [r4, #48]
  3214ac:	6b6b      	ldr	r3, [r5, #52]
  3214ae:	6363      	str	r3, [r4, #52]
  3214b0:	6bab      	ldr	r3, [r5, #56]
  3214b2:	63a3      	str	r3, [r4, #56]
  3214b4:	6beb      	ldr	r3, [r5, #60]
  3214b6:	63e3      	str	r3, [r4, #60]
  3214b8:	6c2b      	ldr	r3, [r5, #64]
  3214ba:	6423      	str	r3, [r4, #64]
  3214bc:	6c6b      	ldr	r3, [r5, #68]
  3214be:	6463      	str	r3, [r4, #68]
  3214c0:	6cab      	ldr	r3, [r5, #72]
  3214c2:	64a3      	str	r3, [r4, #72]
  3214c4:	6ceb      	ldr	r3, [r5, #76]
  3214c6:	64e3      	str	r3, [r4, #76]
  3214c8:	bd70      	pop	{r4, r5, r6, pc}
  3214ca:	46c0      	nop			(mov r8, r8)
  3214cc:	003526ea 	.word	0x003526ea
  3214d0:	00001484 	.word	0x00001484
