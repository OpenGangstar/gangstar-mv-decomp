/* _ZN20FlyingControlHandlerC1Ev
 * FlyingControlHandler::FlyingControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47265
 * Address: 0x002c21cd  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: FlyingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47265
 * Status: analysis listing
 */

002c21cc <_ZN20FlyingControlHandlerC1Ev>:
  2c21cc:	4b06      	ldr	r3, [pc, #24]	(2c21e8 <_ZN20FlyingControlHandlerC1Ev+0x1c>)
  2c21ce:	4a07      	ldr	r2, [pc, #28]	(2c21ec <_ZN20FlyingControlHandlerC1Ev+0x20>)
  2c21d0:	447b      	add	r3, pc
  2c21d2:	589a      	ldr	r2, [r3, r2]
  2c21d4:	2300      	movs	r3, #0
  2c21d6:	60c3      	str	r3, [r0, #12]
  2c21d8:	3208      	adds	r2, #8
  2c21da:	6002      	str	r2, [r0, #0]
  2c21dc:	6103      	str	r3, [r0, #16]
  2c21de:	6143      	str	r3, [r0, #20]
  2c21e0:	6183      	str	r3, [r0, #24]
  2c21e2:	61c3      	str	r3, [r0, #28]
  2c21e4:	6203      	str	r3, [r0, #32]
  2c21e6:	4770      	bx	lr
  2c21e8:	003b19b4 	.word	0x003b19b4
  2c21ec:	000012e8 	.word	0x000012e8
