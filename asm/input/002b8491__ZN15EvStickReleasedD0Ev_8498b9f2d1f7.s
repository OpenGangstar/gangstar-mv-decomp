/* _ZN15EvStickReleasedD0Ev
 * EvStickReleased::~EvStickReleased()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69162
 * Address: 0x002b8491  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:EvStickReleased
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69162
 * Status: analysis listing
 */

002b8490 <_ZN15EvStickReleasedD0Ev>:
  2b8490:	b510      	push	{r4, lr}
  2b8492:	4b05      	ldr	r3, [pc, #20]	(2b84a8 <_ZN15EvStickReleasedD0Ev+0x18>)
  2b8494:	4a05      	ldr	r2, [pc, #20]	(2b84ac <_ZN15EvStickReleasedD0Ev+0x1c>)
  2b8496:	1c04      	adds	r4, r0, #0
  2b8498:	447b      	add	r3, pc
  2b849a:	589a      	ldr	r2, [r3, r2]
  2b849c:	3208      	adds	r2, #8
  2b849e:	6002      	str	r2, [r0, #0]
  2b84a0:	f7c8 ffc0 	bl	281424 <_ZdlPv>
  2b84a4:	1c20      	adds	r0, r4, #0
  2b84a6:	bd10      	pop	{r4, pc}
  2b84a8:	003bb6ec 	.word	0x003bb6ec
  2b84ac:	0000092c 	.word	0x0000092c
