/* _ZN7Vehicle15resetCollisionsEv
 * Vehicle::resetCollisions()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55631
 * Address: 0x003482b5  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55631
 * Status: analysis listing
 */

003482b4 <_ZN7Vehicle15resetCollisionsEv>:
  3482b4:	b510      	push	{r4, lr}
  3482b6:	1c04      	adds	r4, r0, #0
  3482b8:	f757 fa32 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  3482bc:	2800      	cmp	r0, #0
  3482be:	d014      	beq.n	3482ea <_ZN7Vehicle15resetCollisionsEv+0x36>
  3482c0:	2394      	movs	r3, #148
  3482c2:	009b      	lsls	r3, r3, #2
  3482c4:	58e3      	ldr	r3, [r4, r3]
  3482c6:	6e5b      	ldr	r3, [r3, #100]
  3482c8:	2b00      	cmp	r3, #0
  3482ca:	d00e      	beq.n	3482ea <_ZN7Vehicle15resetCollisionsEv+0x36>
  3482cc:	4a07      	ldr	r2, [pc, #28]	(3482ec <_ZN7Vehicle15resetCollisionsEv+0x38>)
  3482ce:	18a0      	adds	r0, r4, r2
  3482d0:	3202      	adds	r2, #2
  3482d2:	18a1      	adds	r1, r4, r2
  3482d4:	3202      	adds	r2, #2
  3482d6:	18a4      	adds	r4, r4, r2
  3482d8:	8802      	ldrh	r2, [r0, #0]
  3482da:	845a      	strh	r2, [r3, #34]
  3482dc:	880a      	ldrh	r2, [r1, #0]
  3482de:	849a      	strh	r2, [r3, #36]
  3482e0:	8822      	ldrh	r2, [r4, #0]
  3482e2:	84da      	strh	r2, [r3, #38]
  3482e4:	689b      	ldr	r3, [r3, #8]
  3482e6:	2b00      	cmp	r3, #0
  3482e8:	d1f6      	bne.n	3482d8 <_ZN7Vehicle15resetCollisionsEv+0x24>
  3482ea:	bd10      	pop	{r4, pc}
  3482ec:	000003ee 	.word	0x000003ee
