/* _ZN4Boat11stopDrivingEv
 * Boat::stopDriving()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55335
 * Address: 0x003361a9  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55335
 * Status: analysis listing
 */

003361a8 <_ZN4Boat11stopDrivingEv>:
  3361a8:	b510      	push	{r4, lr}
  3361aa:	4b05      	ldr	r3, [pc, #20]	(3361c0 <_ZN4Boat11stopDrivingEv+0x18>)
  3361ac:	58c3      	ldr	r3, [r0, r3]
  3361ae:	2b00      	cmp	r3, #0
  3361b0:	d003      	beq.n	3361ba <_ZN4Boat11stopDrivingEv+0x12>
  3361b2:	2389      	movs	r3, #137
  3361b4:	00db      	lsls	r3, r3, #3
  3361b6:	2203      	movs	r2, #3
  3361b8:	50c2      	str	r2, [r0, r3]
  3361ba:	f015 ffc7 	bl	34c14c <_ZN7Vehicle11stopDrivingEv>
  3361be:	bd10      	pop	{r4, pc}
  3361c0:	00000424 	.word	0x00000424
