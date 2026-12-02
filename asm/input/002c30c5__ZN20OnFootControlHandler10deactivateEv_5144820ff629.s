/* _ZN20OnFootControlHandler10deactivateEv
 * OnFootControlHandler::deactivate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53127
 * Address: 0x002c30c5  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: OnFootControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53127
 * Status: analysis listing
 */

002c30c4 <_ZN20OnFootControlHandler10deactivateEv>:
  2c30c4:	b570      	push	{r4, r5, r6, lr}
  2c30c6:	4b0b      	ldr	r3, [pc, #44]	(2c30f4 <_ZN20OnFootControlHandler10deactivateEv+0x30>)
  2c30c8:	4a0b      	ldr	r2, [pc, #44]	(2c30f8 <_ZN20OnFootControlHandler10deactivateEv+0x34>)
  2c30ca:	1c04      	adds	r4, r0, #0
  2c30cc:	447b      	add	r3, pc
  2c30ce:	589b      	ldr	r3, [r3, r2]
  2c30d0:	2107      	movs	r1, #7
  2c30d2:	1c22      	adds	r2, r4, #0
  2c30d4:	681d      	ldr	r5, [r3, #0]
  2c30d6:	1c28      	adds	r0, r5, #0
  2c30d8:	f0ad fc36 	bl	370948 <_ZN12EventManager6detachEiP14IEventReceiver>
  2c30dc:	1c28      	adds	r0, r5, #0
  2c30de:	1c22      	adds	r2, r4, #0
  2c30e0:	2108      	movs	r1, #8
  2c30e2:	f0ad fc31 	bl	370948 <_ZN12EventManager6detachEiP14IEventReceiver>
  2c30e6:	1c28      	adds	r0, r5, #0
  2c30e8:	210d      	movs	r1, #13
  2c30ea:	1c22      	adds	r2, r4, #0
  2c30ec:	f0ad fc2c 	bl	370948 <_ZN12EventManager6detachEiP14IEventReceiver>
  2c30f0:	bd70      	pop	{r4, r5, r6, pc}
  2c30f2:	46c0      	nop			(mov r8, r8)
  2c30f4:	003b0ab8 	.word	0x003b0ab8
  2c30f8:	00000504 	.word	0x00000504
