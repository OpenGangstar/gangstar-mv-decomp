/* _ZN17AccelerometerBaseC2Ev
 * AccelerometerBase::AccelerometerBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61239
 * Address: 0x003689d9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerBase
 * Source file candidate: AccelerometerBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61239
 * Status: analysis listing
 */

003689d8 <_ZN17AccelerometerBaseC2Ev>:
  3689d8:	b510      	push	{r4, lr}
  3689da:	4b0a      	ldr	r3, [pc, #40]	(368a04 <_ZN17AccelerometerBaseC2Ev+0x2c>)
  3689dc:	4a0a      	ldr	r2, [pc, #40]	(368a08 <_ZN17AccelerometerBaseC2Ev+0x30>)
  3689de:	1c04      	adds	r4, r0, #0
  3689e0:	447b      	add	r3, pc
  3689e2:	589a      	ldr	r2, [r3, r2]
  3689e4:	2300      	movs	r3, #0
  3689e6:	60c3      	str	r3, [r0, #12]
  3689e8:	3208      	adds	r2, #8
  3689ea:	6002      	str	r2, [r0, #0]
  3689ec:	6083      	str	r3, [r0, #8]
  3689ee:	6043      	str	r3, [r0, #4]
  3689f0:	6443      	str	r3, [r0, #68]
  3689f2:	63c3      	str	r3, [r0, #60]
  3689f4:	6343      	str	r3, [r0, #52]
  3689f6:	f7ff fe6d 	bl	3686d4 <_ZN17AccelerometerBase11_calcAnglesEv>
  3689fa:	1c20      	adds	r0, r4, #0
  3689fc:	f7ff fe0a 	bl	368614 <_ZN17AccelerometerBase5clearEv>
  368a00:	1c20      	adds	r0, r4, #0
  368a02:	bd10      	pop	{r4, pc}
  368a04:	0030b1a4 	.word	0x0030b1a4
  368a08:	00003348 	.word	0x00003348
