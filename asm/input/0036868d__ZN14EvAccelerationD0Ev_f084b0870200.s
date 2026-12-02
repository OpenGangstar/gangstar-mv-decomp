/* _ZN14EvAccelerationD0Ev
 * EvAcceleration::~EvAcceleration()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62804
 * Address: 0x0036868d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:EvAcceleration
 * Source file candidate: AccelerometerBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62804
 * Status: analysis listing
 */

0036868c <_ZN14EvAccelerationD0Ev>:
  36868c:	b510      	push	{r4, lr}
  36868e:	4b05      	ldr	r3, [pc, #20]	(3686a4 <_ZN14EvAccelerationD0Ev+0x18>)
  368690:	4a05      	ldr	r2, [pc, #20]	(3686a8 <_ZN14EvAccelerationD0Ev+0x1c>)
  368692:	1c04      	adds	r4, r0, #0
  368694:	447b      	add	r3, pc
  368696:	589a      	ldr	r2, [r3, r2]
  368698:	3208      	adds	r2, #8
  36869a:	6002      	str	r2, [r0, #0]
  36869c:	f718 fec2 	bl	281424 <_ZdlPv>
  3686a0:	1c20      	adds	r0, r4, #0
  3686a2:	bd10      	pop	{r4, pc}
  3686a4:	0030b4f0 	.word	0x0030b4f0
  3686a8:	0000092c 	.word	0x0000092c
