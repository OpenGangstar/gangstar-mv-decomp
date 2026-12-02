/* _ZN20SniperControlHandler10deactivateEv
 * SniperControlHandler::deactivate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71358
 * Address: 0x002c346d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: SniperControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71358
 * Status: analysis listing
 */

002c346c <_ZN20SniperControlHandler10deactivateEv>:
  2c346c:	b570      	push	{r4, r5, r6, lr}
  2c346e:	4b0b      	ldr	r3, [pc, #44]	(2c349c <_ZN20SniperControlHandler10deactivateEv+0x30>)
  2c3470:	4a0b      	ldr	r2, [pc, #44]	(2c34a0 <_ZN20SniperControlHandler10deactivateEv+0x34>)
  2c3472:	1c04      	adds	r4, r0, #0
  2c3474:	447b      	add	r3, pc
  2c3476:	589b      	ldr	r3, [r3, r2]
  2c3478:	2107      	movs	r1, #7
  2c347a:	1c22      	adds	r2, r4, #0
  2c347c:	681d      	ldr	r5, [r3, #0]
  2c347e:	1c28      	adds	r0, r5, #0
  2c3480:	f0ad fa62 	bl	370948 <_ZN12EventManager6detachEiP14IEventReceiver>
  2c3484:	1c28      	adds	r0, r5, #0
  2c3486:	1c22      	adds	r2, r4, #0
  2c3488:	2108      	movs	r1, #8
  2c348a:	f0ad fa5d 	bl	370948 <_ZN12EventManager6detachEiP14IEventReceiver>
  2c348e:	1c28      	adds	r0, r5, #0
  2c3490:	210d      	movs	r1, #13
  2c3492:	1c22      	adds	r2, r4, #0
  2c3494:	f0ad fa58 	bl	370948 <_ZN12EventManager6detachEiP14IEventReceiver>
  2c3498:	bd70      	pop	{r4, r5, r6, pc}
  2c349a:	46c0      	nop			(mov r8, r8)
  2c349c:	003b0710 	.word	0x003b0710
  2c34a0:	00000504 	.word	0x00000504
