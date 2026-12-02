/* _ZN24EvLeftRightStickReleasedD0Ev
 * EvLeftRightStickReleased::~EvLeftRightStickReleased()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58879
 * Address: 0x002b8451  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:EvLeftRightStickReleased
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58879
 * Status: analysis listing
 */

002b8450 <_ZN24EvLeftRightStickReleasedD0Ev>:
  2b8450:	b510      	push	{r4, lr}
  2b8452:	4b05      	ldr	r3, [pc, #20]	(2b8468 <_ZN24EvLeftRightStickReleasedD0Ev+0x18>)
  2b8454:	4a05      	ldr	r2, [pc, #20]	(2b846c <_ZN24EvLeftRightStickReleasedD0Ev+0x1c>)
  2b8456:	1c04      	adds	r4, r0, #0
  2b8458:	447b      	add	r3, pc
  2b845a:	589a      	ldr	r2, [r3, r2]
  2b845c:	3208      	adds	r2, #8
  2b845e:	6002      	str	r2, [r0, #0]
  2b8460:	f7c8 ffe0 	bl	281424 <_ZdlPv>
  2b8464:	1c20      	adds	r0, r4, #0
  2b8466:	bd10      	pop	{r4, pc}
  2b8468:	003bb72c 	.word	0x003bb72c
  2b846c:	0000092c 	.word	0x0000092c
