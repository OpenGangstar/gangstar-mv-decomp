/* _ZN20FlyingControlHandlerC2Ev
 * FlyingControlHandler::FlyingControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52909
 * Address: 0x002c21a9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: FlyingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52909
 * Status: analysis listing
 */

002c21a8 <_ZN20FlyingControlHandlerC2Ev>:
  2c21a8:	4b06      	ldr	r3, [pc, #24]	(2c21c4 <_ZN20FlyingControlHandlerC2Ev+0x1c>)
  2c21aa:	4a07      	ldr	r2, [pc, #28]	(2c21c8 <_ZN20FlyingControlHandlerC2Ev+0x20>)
  2c21ac:	447b      	add	r3, pc
  2c21ae:	589a      	ldr	r2, [r3, r2]
  2c21b0:	2300      	movs	r3, #0
  2c21b2:	60c3      	str	r3, [r0, #12]
  2c21b4:	3208      	adds	r2, #8
  2c21b6:	6002      	str	r2, [r0, #0]
  2c21b8:	6103      	str	r3, [r0, #16]
  2c21ba:	6143      	str	r3, [r0, #20]
  2c21bc:	6183      	str	r3, [r0, #24]
  2c21be:	61c3      	str	r3, [r0, #28]
  2c21c0:	6203      	str	r3, [r0, #32]
  2c21c2:	4770      	bx	lr
  2c21c4:	003b19d8 	.word	0x003b19d8
  2c21c8:	000012e8 	.word	0x000012e8
