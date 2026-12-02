/* _ZN4Boat12startDrivingEv
 * Boat::startDriving()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56121
 * Address: 0x003361c5  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56121
 * Status: analysis listing
 */

003361c4 <_ZN4Boat12startDrivingEv>:
  3361c4:	b510      	push	{r4, lr}
  3361c6:	4b05      	ldr	r3, [pc, #20]	(3361dc <_ZN4Boat12startDrivingEv+0x18>)
  3361c8:	58c3      	ldr	r3, [r0, r3]
  3361ca:	2b00      	cmp	r3, #0
  3361cc:	d003      	beq.n	3361d6 <_ZN4Boat12startDrivingEv+0x12>
  3361ce:	2389      	movs	r3, #137
  3361d0:	00db      	lsls	r3, r3, #3
  3361d2:	2201      	movs	r2, #1
  3361d4:	50c2      	str	r2, [r0, r3]
  3361d6:	f012 fbc5 	bl	348964 <_ZN7Vehicle12startDrivingEv>
  3361da:	bd10      	pop	{r4, pc}
  3361dc:	00000424 	.word	0x00000424
