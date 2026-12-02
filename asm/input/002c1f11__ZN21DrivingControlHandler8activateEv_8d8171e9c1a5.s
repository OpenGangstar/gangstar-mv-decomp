/* _ZN21DrivingControlHandler8activateEv
 * DrivingControlHandler::activate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47762
 * Address: 0x002c1f11  Size: 0xa8
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: DrivingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47762
 * Status: analysis listing
 */

002c1f10 <_ZN21DrivingControlHandler8activateEv>:
  2c1f10:	b570      	push	{r4, r5, r6, lr}
  2c1f12:	2300      	movs	r3, #0
  2c1f14:	4d23      	ldr	r5, [pc, #140]	(2c1fa4 <_ZN21DrivingControlHandler8activateEv+0x94>)
  2c1f16:	60c3      	str	r3, [r0, #12]
  2c1f18:	6103      	str	r3, [r0, #16]
  2c1f1a:	6143      	str	r3, [r0, #20]
  2c1f1c:	6183      	str	r3, [r0, #24]
  2c1f1e:	61c3      	str	r3, [r0, #28]
  2c1f20:	6203      	str	r3, [r0, #32]
  2c1f22:	4b21      	ldr	r3, [pc, #132]	(2c1fa8 <_ZN21DrivingControlHandler8activateEv+0x98>)
  2c1f24:	6841      	ldr	r1, [r0, #4]
  2c1f26:	447d      	add	r5, pc
  2c1f28:	58ea      	ldr	r2, [r5, r3]
  2c1f2a:	2324      	movs	r3, #36
  2c1f2c:	5ccb      	ldrb	r3, [r1, r3]
  2c1f2e:	1c04      	adds	r4, r0, #0
  2c1f30:	5cd3      	ldrb	r3, [r2, r3]
  2c1f32:	2b06      	cmp	r3, #6
  2c1f34:	d030      	beq.n	2c1f98 <_ZN21DrivingControlHandler8activateEv+0x88>
  2c1f36:	4b1d      	ldr	r3, [pc, #116]	(2c1fac <_ZN21DrivingControlHandler8activateEv+0x9c>)
  2c1f38:	58eb      	ldr	r3, [r5, r3]
  2c1f3a:	6818      	ldr	r0, [r3, #0]
  2c1f3c:	f7f4 fca4 	bl	2b6888 <_ZN11CHudManager7drivingEv>
  2c1f40:	4b1b      	ldr	r3, [pc, #108]	(2c1fb0 <_ZN21DrivingControlHandler8activateEv+0xa0>)
  2c1f42:	1c22      	adds	r2, r4, #0
  2c1f44:	2109      	movs	r1, #9
  2c1f46:	58eb      	ldr	r3, [r5, r3]
  2c1f48:	681e      	ldr	r6, [r3, #0]
  2c1f4a:	1c30      	adds	r0, r6, #0
  2c1f4c:	f0ae fd10 	bl	370970 <_ZN12EventManager6attachEiP14IEventReceiver>
  2c1f50:	1c30      	adds	r0, r6, #0
  2c1f52:	1c22      	adds	r2, r4, #0
  2c1f54:	210b      	movs	r1, #11
  2c1f56:	f0ae fd0b 	bl	370970 <_ZN12EventManager6attachEiP14IEventReceiver>
  2c1f5a:	1c30      	adds	r0, r6, #0
  2c1f5c:	1c22      	adds	r2, r4, #0
  2c1f5e:	210e      	movs	r1, #14
  2c1f60:	f0ae fd06 	bl	370970 <_ZN12EventManager6attachEiP14IEventReceiver>
  2c1f64:	1c30      	adds	r0, r6, #0
  2c1f66:	1c22      	adds	r2, r4, #0
  2c1f68:	210d      	movs	r1, #13
  2c1f6a:	f0ae fd01 	bl	370970 <_ZN12EventManager6attachEiP14IEventReceiver>
  2c1f6e:	1c22      	adds	r2, r4, #0
  2c1f70:	1c30      	adds	r0, r6, #0
  2c1f72:	2106      	movs	r1, #6
  2c1f74:	f0ae fcfc 	bl	370970 <_ZN12EventManager6attachEiP14IEventReceiver>
  2c1f78:	f0b0 fdf8 	bl	372b6c <_ZN12DebugConsole11getInstanceEv>
  2c1f7c:	2103      	movs	r1, #3
  2c1f7e:	f0af fafb 	bl	371578 <_ZN12DebugConsole15activateProfileEi>
  2c1f82:	4b0c      	ldr	r3, [pc, #48]	(2c1fb4 <_ZN21DrivingControlHandler8activateEv+0xa4>)
  2c1f84:	2280      	movs	r2, #128
  2c1f86:	0152      	lsls	r2, r2, #5
  2c1f88:	58eb      	ldr	r3, [r5, r3]
  2c1f8a:	6819      	ldr	r1, [r3, #0]
  2c1f8c:	23b1      	movs	r3, #177
  2c1f8e:	00db      	lsls	r3, r3, #3
  2c1f90:	58c8      	ldr	r0, [r1, r3]
  2c1f92:	4302      	orrs	r2, r0
  2c1f94:	50ca      	str	r2, [r1, r3]
  2c1f96:	bd70      	pop	{r4, r5, r6, pc}
  2c1f98:	4b04      	ldr	r3, [pc, #16]	(2c1fac <_ZN21DrivingControlHandler8activateEv+0x9c>)
  2c1f9a:	58eb      	ldr	r3, [r5, r3]
  2c1f9c:	6818      	ldr	r0, [r3, #0]
  2c1f9e:	f7f4 fc5b 	bl	2b6858 <_ZN11CHudManager6flyingEv>
  2c1fa2:	e7cd      	b.n	2c1f40 <_ZN21DrivingControlHandler8activateEv+0x30>
  2c1fa4:	003b1c5e 	.word	0x003b1c5e
  2c1fa8:	000005a4 	.word	0x000005a4
  2c1fac:	000034a4 	.word	0x000034a4
  2c1fb0:	00000504 	.word	0x00000504
  2c1fb4:	00002844 	.word	0x00002844
