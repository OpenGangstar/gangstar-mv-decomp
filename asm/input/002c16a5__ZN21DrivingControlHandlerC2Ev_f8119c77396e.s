/* _ZN21DrivingControlHandlerC2Ev
 * DrivingControlHandler::DrivingControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62930
 * Address: 0x002c16a5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: DrivingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62930
 * Status: analysis listing
 */

002c16a4 <_ZN21DrivingControlHandlerC2Ev>:
  2c16a4:	4b06      	ldr	r3, [pc, #24]	(2c16c0 <_ZN21DrivingControlHandlerC2Ev+0x1c>)
  2c16a6:	4a07      	ldr	r2, [pc, #28]	(2c16c4 <_ZN21DrivingControlHandlerC2Ev+0x20>)
  2c16a8:	447b      	add	r3, pc
  2c16aa:	589a      	ldr	r2, [r3, r2]
  2c16ac:	2300      	movs	r3, #0
  2c16ae:	60c3      	str	r3, [r0, #12]
  2c16b0:	3208      	adds	r2, #8
  2c16b2:	6002      	str	r2, [r0, #0]
  2c16b4:	6103      	str	r3, [r0, #16]
  2c16b6:	6143      	str	r3, [r0, #20]
  2c16b8:	6183      	str	r3, [r0, #24]
  2c16ba:	61c3      	str	r3, [r0, #28]
  2c16bc:	6203      	str	r3, [r0, #32]
  2c16be:	4770      	bx	lr
  2c16c0:	003b24dc 	.word	0x003b24dc
  2c16c4:	00002d24 	.word	0x00002d24
