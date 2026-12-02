/* _ZN21DrivingControlHandlerC1Ev
 * DrivingControlHandler::DrivingControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64879
 * Address: 0x002c16c9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: DrivingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64879
 * Status: analysis listing
 */

002c16c8 <_ZN21DrivingControlHandlerC1Ev>:
  2c16c8:	4b06      	ldr	r3, [pc, #24]	(2c16e4 <_ZN21DrivingControlHandlerC1Ev+0x1c>)
  2c16ca:	4a07      	ldr	r2, [pc, #28]	(2c16e8 <_ZN21DrivingControlHandlerC1Ev+0x20>)
  2c16cc:	447b      	add	r3, pc
  2c16ce:	589a      	ldr	r2, [r3, r2]
  2c16d0:	2300      	movs	r3, #0
  2c16d2:	60c3      	str	r3, [r0, #12]
  2c16d4:	3208      	adds	r2, #8
  2c16d6:	6002      	str	r2, [r0, #0]
  2c16d8:	6103      	str	r3, [r0, #16]
  2c16da:	6143      	str	r3, [r0, #20]
  2c16dc:	6183      	str	r3, [r0, #24]
  2c16de:	61c3      	str	r3, [r0, #28]
  2c16e0:	6203      	str	r3, [r0, #32]
  2c16e2:	4770      	bx	lr
  2c16e4:	003b24b8 	.word	0x003b24b8
  2c16e8:	00002d24 	.word	0x00002d24
