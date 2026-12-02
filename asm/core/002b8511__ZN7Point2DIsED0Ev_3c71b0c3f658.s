/* _ZN7Point2DIsED0Ev
 * Point2D<short>::~Point2D()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54620
 * Address: 0x002b8511  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Point2D; source-marker subsystem differs:input
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54620
 * Status: analysis listing
 */

002b8510 <_ZN7Point2DIsED0Ev>:
  2b8510:	b510      	push	{r4, lr}
  2b8512:	4b05      	ldr	r3, [pc, #20]	(2b8528 <_ZN7Point2DIsED0Ev+0x18>)
  2b8514:	4a05      	ldr	r2, [pc, #20]	(2b852c <_ZN7Point2DIsED0Ev+0x1c>)
  2b8516:	1c04      	adds	r4, r0, #0
  2b8518:	447b      	add	r3, pc
  2b851a:	589a      	ldr	r2, [r3, r2]
  2b851c:	3208      	adds	r2, #8
  2b851e:	6002      	str	r2, [r0, #0]
  2b8520:	f7c8 ff80 	bl	281424 <_ZdlPv>
  2b8524:	1c20      	adds	r0, r4, #0
  2b8526:	bd10      	pop	{r4, pc}
  2b8528:	003bb66c 	.word	0x003bb66c
  2b852c:	00001940 	.word	0x00001940
