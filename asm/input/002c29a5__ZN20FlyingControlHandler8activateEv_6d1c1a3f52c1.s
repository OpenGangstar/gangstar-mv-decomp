/* _ZN20FlyingControlHandler8activateEv
 * FlyingControlHandler::activate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69225
 * Address: 0x002c29a5  Size: 0xd8
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: FlyingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69225
 * Status: analysis listing
 */

002c29a4 <_ZN20FlyingControlHandler8activateEv>:
  2c29a4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c29a6:	4647      	mov	r7, r8
  2c29a8:	b480      	push	{r7}
  2c29aa:	2300      	movs	r3, #0
  2c29ac:	4d2e      	ldr	r5, [pc, #184]	(2c2a68 <_ZN20FlyingControlHandler8activateEv+0xc4>)
  2c29ae:	60c3      	str	r3, [r0, #12]
  2c29b0:	6103      	str	r3, [r0, #16]
  2c29b2:	6143      	str	r3, [r0, #20]
  2c29b4:	6183      	str	r3, [r0, #24]
  2c29b6:	61c3      	str	r3, [r0, #28]
  2c29b8:	6203      	str	r3, [r0, #32]
  2c29ba:	4b2c      	ldr	r3, [pc, #176]	(2c2a6c <_ZN20FlyingControlHandler8activateEv+0xc8>)
  2c29bc:	6841      	ldr	r1, [r0, #4]
  2c29be:	447d      	add	r5, pc
  2c29c0:	58ea      	ldr	r2, [r5, r3]
  2c29c2:	2324      	movs	r3, #36
  2c29c4:	5ccb      	ldrb	r3, [r1, r3]
  2c29c6:	1c04      	adds	r4, r0, #0
  2c29c8:	5cd3      	ldrb	r3, [r2, r3]
  2c29ca:	2b06      	cmp	r3, #6
  2c29cc:	d044      	beq.n	2c2a58 <_ZN20FlyingControlHandler8activateEv+0xb4>
  2c29ce:	4b28      	ldr	r3, [pc, #160]	(2c2a70 <_ZN20FlyingControlHandler8activateEv+0xcc>)
  2c29d0:	4698      	mov	r8, r3
  2c29d2:	58eb      	ldr	r3, [r5, r3]
  2c29d4:	681f      	ldr	r7, [r3, #0]
  2c29d6:	1c38      	adds	r0, r7, #0
  2c29d8:	f7f3 ff56 	bl	2b6888 <_ZN11CHudManager7drivingEv>
  2c29dc:	4b25      	ldr	r3, [pc, #148]	(2c2a74 <_ZN20FlyingControlHandler8activateEv+0xd0>)
  2c29de:	2107      	movs	r1, #7
  2c29e0:	1c22      	adds	r2, r4, #0
  2c29e2:	58eb      	ldr	r3, [r5, r3]
  2c29e4:	681e      	ldr	r6, [r3, #0]
  2c29e6:	1c30      	adds	r0, r6, #0
  2c29e8:	f0ad ffc2 	bl	370970 <_ZN12EventManager6attachEiP14IEventReceiver>
  2c29ec:	2109      	movs	r1, #9
  2c29ee:	1c22      	adds	r2, r4, #0
  2c29f0:	1c30      	adds	r0, r6, #0
  2c29f2:	f0ad ffbd 	bl	370970 <_ZN12EventManager6attachEiP14IEventReceiver>
  2c29f6:	210b      	movs	r1, #11
  2c29f8:	1c22      	adds	r2, r4, #0
  2c29fa:	1c30      	adds	r0, r6, #0
  2c29fc:	f0ad ffb8 	bl	370970 <_ZN12EventManager6attachEiP14IEventReceiver>
  2c2a00:	210e      	movs	r1, #14
  2c2a02:	1c22      	adds	r2, r4, #0
  2c2a04:	1c30      	adds	r0, r6, #0
  2c2a06:	f0ad ffb3 	bl	370970 <_ZN12EventManager6attachEiP14IEventReceiver>
  2c2a0a:	210d      	movs	r1, #13
  2c2a0c:	1c22      	adds	r2, r4, #0
  2c2a0e:	1c30      	adds	r0, r6, #0
  2c2a10:	f0ad ffae 	bl	370970 <_ZN12EventManager6attachEiP14IEventReceiver>
  2c2a14:	2106      	movs	r1, #6
  2c2a16:	1c22      	adds	r2, r4, #0
  2c2a18:	1c30      	adds	r0, r6, #0
  2c2a1a:	f0ad ffa9 	bl	370970 <_ZN12EventManager6attachEiP14IEventReceiver>
  2c2a1e:	f0b0 f8a5 	bl	372b6c <_ZN12DebugConsole11getInstanceEv>
  2c2a22:	2103      	movs	r1, #3
  2c2a24:	f0ae fda8 	bl	371578 <_ZN12DebugConsole15activateProfileEi>
  2c2a28:	69fb      	ldr	r3, [r7, #28]
  2c2a2a:	2180      	movs	r1, #128
  2c2a2c:	0409      	lsls	r1, r1, #16
  2c2a2e:	6263      	str	r3, [r4, #36]
  2c2a30:	428b      	cmp	r3, r1
  2c2a32:	d004      	beq.n	2c2a3e <_ZN20FlyingControlHandler8activateEv+0x9a>
  2c2a34:	4642      	mov	r2, r8
  2c2a36:	58ab      	ldr	r3, [r5, r2]
  2c2a38:	6818      	ldr	r0, [r3, #0]
  2c2a3a:	f7ff fb39 	bl	2c20b0 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE>
  2c2a3e:	4b0e      	ldr	r3, [pc, #56]	(2c2a78 <_ZN20FlyingControlHandler8activateEv+0xd4>)
  2c2a40:	2280      	movs	r2, #128
  2c2a42:	0152      	lsls	r2, r2, #5
  2c2a44:	58eb      	ldr	r3, [r5, r3]
  2c2a46:	6819      	ldr	r1, [r3, #0]
  2c2a48:	23b1      	movs	r3, #177
  2c2a4a:	00db      	lsls	r3, r3, #3
  2c2a4c:	58c8      	ldr	r0, [r1, r3]
  2c2a4e:	4302      	orrs	r2, r0
  2c2a50:	50ca      	str	r2, [r1, r3]
  2c2a52:	bc04      	pop	{r2}
  2c2a54:	4690      	mov	r8, r2
  2c2a56:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c2a58:	4a05      	ldr	r2, [pc, #20]	(2c2a70 <_ZN20FlyingControlHandler8activateEv+0xcc>)
  2c2a5a:	58ab      	ldr	r3, [r5, r2]
  2c2a5c:	4690      	mov	r8, r2
  2c2a5e:	681f      	ldr	r7, [r3, #0]
  2c2a60:	1c38      	adds	r0, r7, #0
  2c2a62:	f7f3 fef9 	bl	2b6858 <_ZN11CHudManager6flyingEv>
  2c2a66:	e7b9      	b.n	2c29dc <_ZN20FlyingControlHandler8activateEv+0x38>
  2c2a68:	003b11c6 	.word	0x003b11c6
  2c2a6c:	000005a4 	.word	0x000005a4
  2c2a70:	000034a4 	.word	0x000034a4
  2c2a74:	00000504 	.word	0x00000504
  2c2a78:	00002844 	.word	0x00002844
