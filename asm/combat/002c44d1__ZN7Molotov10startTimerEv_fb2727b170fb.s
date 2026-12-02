/* _ZN7Molotov10startTimerEv
 * Molotov::startTimer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54614
 * Address: 0x002c44d1  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Molotov
 * Source file candidate: Molotov.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54614
 * Status: analysis listing
 */

002c44d0 <_ZN7Molotov10startTimerEv>:
  2c44d0:	b510      	push	{r4, lr}
  2c44d2:	1c04      	adds	r4, r0, #0
  2c44d4:	f7bd ff98 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c44d8:	4b03      	ldr	r3, [pc, #12]	(2c44e8 <_ZN7Molotov10startTimerEv+0x18>)
  2c44da:	58c3      	ldr	r3, [r0, r3]
  2c44dc:	6a18      	ldr	r0, [r3, #32]
  2c44de:	6803      	ldr	r3, [r0, #0]
  2c44e0:	691b      	ldr	r3, [r3, #16]
  2c44e2:	4798      	blx	r3
  2c44e4:	65e0      	str	r0, [r4, #92]
  2c44e6:	bd10      	pop	{r4, pc}
  2c44e8:	000179bc 	.word	0x000179bc
