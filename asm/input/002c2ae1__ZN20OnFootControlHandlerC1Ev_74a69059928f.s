/* _ZN20OnFootControlHandlerC1Ev
 * OnFootControlHandler::OnFootControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55440
 * Address: 0x002c2ae1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: OnFootControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55440
 * Status: analysis listing
 */

002c2ae0 <_ZN20OnFootControlHandlerC1Ev>:
  2c2ae0:	4b05      	ldr	r3, [pc, #20]	(2c2af8 <_ZN20OnFootControlHandlerC1Ev+0x18>)
  2c2ae2:	4a06      	ldr	r2, [pc, #24]	(2c2afc <_ZN20OnFootControlHandlerC1Ev+0x1c>)
  2c2ae4:	447b      	add	r3, pc
  2c2ae6:	589a      	ldr	r2, [r3, r2]
  2c2ae8:	2300      	movs	r3, #0
  2c2aea:	6083      	str	r3, [r0, #8]
  2c2aec:	3208      	adds	r2, #8
  2c2aee:	2300      	movs	r3, #0
  2c2af0:	6002      	str	r2, [r0, #0]
  2c2af2:	60c3      	str	r3, [r0, #12]
  2c2af4:	4770      	bx	lr
  2c2af6:	46c0      	nop			(mov r8, r8)
  2c2af8:	003b10a0 	.word	0x003b10a0
  2c2afc:	00000990 	.word	0x00000990
