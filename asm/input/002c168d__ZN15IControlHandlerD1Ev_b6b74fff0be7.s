/* _ZN15IControlHandlerD1Ev
 * IControlHandler::~IControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60394
 * Address: 0x002c168d  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:IControlHandler
 * Source file candidate: DrivingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60394
 * Status: analysis listing
 */

002c168c <_ZN15IControlHandlerD1Ev>:
  2c168c:	4b03      	ldr	r3, [pc, #12]	(2c169c <_ZN15IControlHandlerD1Ev+0x10>)
  2c168e:	4a04      	ldr	r2, [pc, #16]	(2c16a0 <_ZN15IControlHandlerD1Ev+0x14>)
  2c1690:	447b      	add	r3, pc
  2c1692:	589a      	ldr	r2, [r3, r2]
  2c1694:	3208      	adds	r2, #8
  2c1696:	6002      	str	r2, [r0, #0]
  2c1698:	4770      	bx	lr
  2c169a:	46c0      	nop			(mov r8, r8)
  2c169c:	003b24f4 	.word	0x003b24f4
  2c16a0:	000008ec 	.word	0x000008ec
