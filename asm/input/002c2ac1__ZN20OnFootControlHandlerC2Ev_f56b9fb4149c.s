/* _ZN20OnFootControlHandlerC2Ev
 * OnFootControlHandler::OnFootControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50131
 * Address: 0x002c2ac1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: OnFootControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50131
 * Status: analysis listing
 */

002c2ac0 <_ZN20OnFootControlHandlerC2Ev>:
  2c2ac0:	4b05      	ldr	r3, [pc, #20]	(2c2ad8 <_ZN20OnFootControlHandlerC2Ev+0x18>)
  2c2ac2:	4a06      	ldr	r2, [pc, #24]	(2c2adc <_ZN20OnFootControlHandlerC2Ev+0x1c>)
  2c2ac4:	447b      	add	r3, pc
  2c2ac6:	589a      	ldr	r2, [r3, r2]
  2c2ac8:	2300      	movs	r3, #0
  2c2aca:	6083      	str	r3, [r0, #8]
  2c2acc:	3208      	adds	r2, #8
  2c2ace:	2300      	movs	r3, #0
  2c2ad0:	6002      	str	r2, [r0, #0]
  2c2ad2:	60c3      	str	r3, [r0, #12]
  2c2ad4:	4770      	bx	lr
  2c2ad6:	46c0      	nop			(mov r8, r8)
  2c2ad8:	003b10c0 	.word	0x003b10c0
  2c2adc:	00000990 	.word	0x00000990
