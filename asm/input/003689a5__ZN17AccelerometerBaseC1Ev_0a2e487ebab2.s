/* _ZN17AccelerometerBaseC1Ev
 * AccelerometerBase::AccelerometerBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56367
 * Address: 0x003689a5  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerBase
 * Source file candidate: AccelerometerBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56367
 * Status: analysis listing
 */

003689a4 <_ZN17AccelerometerBaseC1Ev>:
  3689a4:	b510      	push	{r4, lr}
  3689a6:	4b0a      	ldr	r3, [pc, #40]	(3689d0 <_ZN17AccelerometerBaseC1Ev+0x2c>)
  3689a8:	4a0a      	ldr	r2, [pc, #40]	(3689d4 <_ZN17AccelerometerBaseC1Ev+0x30>)
  3689aa:	1c04      	adds	r4, r0, #0
  3689ac:	447b      	add	r3, pc
  3689ae:	589a      	ldr	r2, [r3, r2]
  3689b0:	2300      	movs	r3, #0
  3689b2:	60c3      	str	r3, [r0, #12]
  3689b4:	3208      	adds	r2, #8
  3689b6:	6002      	str	r2, [r0, #0]
  3689b8:	6083      	str	r3, [r0, #8]
  3689ba:	6043      	str	r3, [r0, #4]
  3689bc:	6443      	str	r3, [r0, #68]
  3689be:	63c3      	str	r3, [r0, #60]
  3689c0:	6343      	str	r3, [r0, #52]
  3689c2:	f7ff fe87 	bl	3686d4 <_ZN17AccelerometerBase11_calcAnglesEv>
  3689c6:	1c20      	adds	r0, r4, #0
  3689c8:	f7ff fe24 	bl	368614 <_ZN17AccelerometerBase5clearEv>
  3689cc:	1c20      	adds	r0, r4, #0
  3689ce:	bd10      	pop	{r4, pc}
  3689d0:	0030b1d8 	.word	0x0030b1d8
  3689d4:	00003348 	.word	0x00003348
