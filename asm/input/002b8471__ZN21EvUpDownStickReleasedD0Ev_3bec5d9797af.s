/* _ZN21EvUpDownStickReleasedD0Ev
 * EvUpDownStickReleased::~EvUpDownStickReleased()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46203
 * Address: 0x002b8471  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:EvUpDownStickReleased
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46203
 * Status: analysis listing
 */

002b8470 <_ZN21EvUpDownStickReleasedD0Ev>:
  2b8470:	b510      	push	{r4, lr}
  2b8472:	4b05      	ldr	r3, [pc, #20]	(2b8488 <_ZN21EvUpDownStickReleasedD0Ev+0x18>)
  2b8474:	4a05      	ldr	r2, [pc, #20]	(2b848c <_ZN21EvUpDownStickReleasedD0Ev+0x1c>)
  2b8476:	1c04      	adds	r4, r0, #0
  2b8478:	447b      	add	r3, pc
  2b847a:	589a      	ldr	r2, [r3, r2]
  2b847c:	3208      	adds	r2, #8
  2b847e:	6002      	str	r2, [r0, #0]
  2b8480:	f7c8 ffd0 	bl	281424 <_ZdlPv>
  2b8484:	1c20      	adds	r0, r4, #0
  2b8486:	bd10      	pop	{r4, pc}
  2b8488:	003bb70c 	.word	0x003bb70c
  2b848c:	0000092c 	.word	0x0000092c
