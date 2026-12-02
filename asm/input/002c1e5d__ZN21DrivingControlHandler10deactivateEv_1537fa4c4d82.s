/* _ZN21DrivingControlHandler10deactivateEv
 * DrivingControlHandler::deactivate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51074
 * Address: 0x002c1e5d  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: DrivingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51074
 * Status: analysis listing
 */

002c1e5c <_ZN21DrivingControlHandler10deactivateEv>:
  2c1e5c:	b570      	push	{r4, r5, r6, lr}
  2c1e5e:	4b12      	ldr	r3, [pc, #72]	(2c1ea8 <_ZN21DrivingControlHandler10deactivateEv+0x4c>)
  2c1e60:	4a12      	ldr	r2, [pc, #72]	(2c1eac <_ZN21DrivingControlHandler10deactivateEv+0x50>)
  2c1e62:	1c04      	adds	r4, r0, #0
  2c1e64:	447b      	add	r3, pc
  2c1e66:	589b      	ldr	r3, [r3, r2]
  2c1e68:	2109      	movs	r1, #9
  2c1e6a:	1c22      	adds	r2, r4, #0
  2c1e6c:	681d      	ldr	r5, [r3, #0]
  2c1e6e:	1c28      	adds	r0, r5, #0
  2c1e70:	f0ae fd6a 	bl	370948 <_ZN12EventManager6detachEiP14IEventReceiver>
  2c1e74:	1c28      	adds	r0, r5, #0
  2c1e76:	1c22      	adds	r2, r4, #0
  2c1e78:	210b      	movs	r1, #11
  2c1e7a:	f0ae fd65 	bl	370948 <_ZN12EventManager6detachEiP14IEventReceiver>
  2c1e7e:	1c28      	adds	r0, r5, #0
  2c1e80:	1c22      	adds	r2, r4, #0
  2c1e82:	210e      	movs	r1, #14
  2c1e84:	f0ae fd60 	bl	370948 <_ZN12EventManager6detachEiP14IEventReceiver>
  2c1e88:	1c28      	adds	r0, r5, #0
  2c1e8a:	1c22      	adds	r2, r4, #0
  2c1e8c:	210d      	movs	r1, #13
  2c1e8e:	f0ae fd5b 	bl	370948 <_ZN12EventManager6detachEiP14IEventReceiver>
  2c1e92:	1c22      	adds	r2, r4, #0
  2c1e94:	1c28      	adds	r0, r5, #0
  2c1e96:	2106      	movs	r1, #6
  2c1e98:	f0ae fd56 	bl	370948 <_ZN12EventManager6detachEiP14IEventReceiver>
  2c1e9c:	f0b0 fe66 	bl	372b6c <_ZN12DebugConsole11getInstanceEv>
  2c1ea0:	2103      	movs	r1, #3
  2c1ea2:	f0af fb69 	bl	371578 <_ZN12DebugConsole15activateProfileEi>
  2c1ea6:	bd70      	pop	{r4, r5, r6, pc}
  2c1ea8:	003b1d20 	.word	0x003b1d20
  2c1eac:	00000504 	.word	0x00000504
