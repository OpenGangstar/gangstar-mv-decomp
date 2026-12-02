/* _ZN20OnFootControlHandler8activateEv
 * OnFootControlHandler::activate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66294
 * Address: 0x002c315d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: OnFootControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66294
 * Status: analysis listing
 */

002c315c <_ZN20OnFootControlHandler8activateEv>:
  2c315c:	b570      	push	{r4, r5, r6, lr}
  2c315e:	4b0b      	ldr	r3, [pc, #44]	(2c318c <_ZN20OnFootControlHandler8activateEv+0x30>)
  2c3160:	4a0b      	ldr	r2, [pc, #44]	(2c3190 <_ZN20OnFootControlHandler8activateEv+0x34>)
  2c3162:	1c04      	adds	r4, r0, #0
  2c3164:	447b      	add	r3, pc
  2c3166:	589b      	ldr	r3, [r3, r2]
  2c3168:	2107      	movs	r1, #7
  2c316a:	1c22      	adds	r2, r4, #0
  2c316c:	681d      	ldr	r5, [r3, #0]
  2c316e:	1c28      	adds	r0, r5, #0
  2c3170:	f0ad fbfe 	bl	370970 <_ZN12EventManager6attachEiP14IEventReceiver>
  2c3174:	1c28      	adds	r0, r5, #0
  2c3176:	1c22      	adds	r2, r4, #0
  2c3178:	2108      	movs	r1, #8
  2c317a:	f0ad fbf9 	bl	370970 <_ZN12EventManager6attachEiP14IEventReceiver>
  2c317e:	1c28      	adds	r0, r5, #0
  2c3180:	210d      	movs	r1, #13
  2c3182:	1c22      	adds	r2, r4, #0
  2c3184:	f0ad fbf4 	bl	370970 <_ZN12EventManager6attachEiP14IEventReceiver>
  2c3188:	bd70      	pop	{r4, r5, r6, pc}
  2c318a:	46c0      	nop			(mov r8, r8)
  2c318c:	003b0a20 	.word	0x003b0a20
  2c3190:	00000504 	.word	0x00000504
