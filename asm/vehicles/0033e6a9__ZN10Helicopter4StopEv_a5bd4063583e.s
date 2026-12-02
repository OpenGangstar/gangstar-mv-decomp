/* _ZN10Helicopter4StopEv
 * Helicopter::Stop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52598
 * Address: 0x0033e6a9  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52598
 * Status: analysis listing
 */

0033e6a8 <_ZN10Helicopter4StopEv>:
  33e6a8:	b570      	push	{r4, r5, r6, lr}
  33e6aa:	1c04      	adds	r4, r0, #0
  33e6ac:	f761 f838 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  33e6b0:	2800      	cmp	r0, #0
  33e6b2:	d026      	beq.n	33e702 <_ZN10Helicopter4StopEv+0x5a>
  33e6b4:	1c20      	adds	r0, r4, #0
  33e6b6:	f761 f831 	bl	29f71c <_ZN11LevelObject4StopEv>
  33e6ba:	23c0      	movs	r3, #192
  33e6bc:	005b      	lsls	r3, r3, #1
  33e6be:	58e2      	ldr	r2, [r4, r3]
  33e6c0:	2107      	movs	r1, #7
  33e6c2:	2500      	movs	r5, #0
  33e6c4:	438a      	bics	r2, r1
  33e6c6:	50e2      	str	r2, [r4, r3]
  33e6c8:	239a      	movs	r3, #154
  33e6ca:	005b      	lsls	r3, r3, #1
  33e6cc:	50e5      	str	r5, [r4, r3]
  33e6ce:	239c      	movs	r3, #156
  33e6d0:	005b      	lsls	r3, r3, #1
  33e6d2:	50e5      	str	r5, [r4, r3]
  33e6d4:	239e      	movs	r3, #158
  33e6d6:	005b      	lsls	r3, r3, #1
  33e6d8:	50e5      	str	r5, [r4, r3]
  33e6da:	2394      	movs	r3, #148
  33e6dc:	009b      	lsls	r3, r3, #2
  33e6de:	58e3      	ldr	r3, [r4, r3]
  33e6e0:	1c20      	adds	r0, r4, #0
  33e6e2:	2100      	movs	r1, #0
  33e6e4:	645d      	str	r5, [r3, #68]
  33e6e6:	641d      	str	r5, [r3, #64]
  33e6e8:	f007 fa3e 	bl	345b68 <_ZN7Vehicle18_adjustEnginePitchEj>
  33e6ec:	2388      	movs	r3, #136
  33e6ee:	58e2      	ldr	r2, [r4, r3]
  33e6f0:	6315      	str	r5, [r2, #48]
  33e6f2:	58e2      	ldr	r2, [r4, r3]
  33e6f4:	6795      	str	r5, [r2, #120]
  33e6f6:	58e2      	ldr	r2, [r4, r3]
  33e6f8:	3290      	adds	r2, #144
  33e6fa:	6315      	str	r5, [r2, #48]
  33e6fc:	58e3      	ldr	r3, [r4, r3]
  33e6fe:	33d8      	adds	r3, #216
  33e700:	631d      	str	r5, [r3, #48]
  33e702:	bd70      	pop	{r4, r5, r6, pc}
