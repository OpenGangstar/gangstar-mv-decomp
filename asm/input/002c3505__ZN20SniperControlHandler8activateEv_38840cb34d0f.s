/* _ZN20SniperControlHandler8activateEv
 * SniperControlHandler::activate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53079
 * Address: 0x002c3505  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: SniperControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53079
 * Status: analysis listing
 */

002c3504 <_ZN20SniperControlHandler8activateEv>:
  2c3504:	b570      	push	{r4, r5, r6, lr}
  2c3506:	4c0d      	ldr	r4, [pc, #52]	(2c353c <_ZN20SniperControlHandler8activateEv+0x38>)
  2c3508:	4b0d      	ldr	r3, [pc, #52]	(2c3540 <_ZN20SniperControlHandler8activateEv+0x3c>)
  2c350a:	1c05      	adds	r5, r0, #0
  2c350c:	447c      	add	r4, pc
  2c350e:	58e3      	ldr	r3, [r4, r3]
  2c3510:	6818      	ldr	r0, [r3, #0]
  2c3512:	f7f2 fc21 	bl	2b5d58 <_ZN11CHudManager7snipingEv>
  2c3516:	4b0b      	ldr	r3, [pc, #44]	(2c3544 <_ZN20SniperControlHandler8activateEv+0x40>)
  2c3518:	1c2a      	adds	r2, r5, #0
  2c351a:	2107      	movs	r1, #7
  2c351c:	58e3      	ldr	r3, [r4, r3]
  2c351e:	681c      	ldr	r4, [r3, #0]
  2c3520:	1c20      	adds	r0, r4, #0
  2c3522:	f0ad fa25 	bl	370970 <_ZN12EventManager6attachEiP14IEventReceiver>
  2c3526:	1c2a      	adds	r2, r5, #0
  2c3528:	1c20      	adds	r0, r4, #0
  2c352a:	2108      	movs	r1, #8
  2c352c:	f0ad fa20 	bl	370970 <_ZN12EventManager6attachEiP14IEventReceiver>
  2c3530:	1c2a      	adds	r2, r5, #0
  2c3532:	1c20      	adds	r0, r4, #0
  2c3534:	210d      	movs	r1, #13
  2c3536:	f0ad fa1b 	bl	370970 <_ZN12EventManager6attachEiP14IEventReceiver>
  2c353a:	bd70      	pop	{r4, r5, r6, pc}
  2c353c:	003b0678 	.word	0x003b0678
  2c3540:	000034a4 	.word	0x000034a4
  2c3544:	00000504 	.word	0x00000504
