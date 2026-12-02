/* _ZN20FlyingControlHandler10deactivateEv
 * FlyingControlHandler::deactivate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58298
 * Address: 0x002c28cd  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: FlyingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58298
 * Status: analysis listing
 */

002c28cc <_ZN20FlyingControlHandler10deactivateEv>:
  2c28cc:	b570      	push	{r4, r5, r6, lr}
  2c28ce:	4e1a      	ldr	r6, [pc, #104]	(2c2938 <_ZN20FlyingControlHandler10deactivateEv+0x6c>)
  2c28d0:	4b1a      	ldr	r3, [pc, #104]	(2c293c <_ZN20FlyingControlHandler10deactivateEv+0x70>)
  2c28d2:	1c04      	adds	r4, r0, #0
  2c28d4:	447e      	add	r6, pc
  2c28d6:	58f3      	ldr	r3, [r6, r3]
  2c28d8:	2107      	movs	r1, #7
  2c28da:	1c22      	adds	r2, r4, #0
  2c28dc:	681d      	ldr	r5, [r3, #0]
  2c28de:	1c28      	adds	r0, r5, #0
  2c28e0:	f0ae f832 	bl	370948 <_ZN12EventManager6detachEiP14IEventReceiver>
  2c28e4:	2109      	movs	r1, #9
  2c28e6:	1c22      	adds	r2, r4, #0
  2c28e8:	1c28      	adds	r0, r5, #0
  2c28ea:	f0ae f82d 	bl	370948 <_ZN12EventManager6detachEiP14IEventReceiver>
  2c28ee:	210b      	movs	r1, #11
  2c28f0:	1c22      	adds	r2, r4, #0
  2c28f2:	1c28      	adds	r0, r5, #0
  2c28f4:	f0ae f828 	bl	370948 <_ZN12EventManager6detachEiP14IEventReceiver>
  2c28f8:	210e      	movs	r1, #14
  2c28fa:	1c22      	adds	r2, r4, #0
  2c28fc:	1c28      	adds	r0, r5, #0
  2c28fe:	f0ae f823 	bl	370948 <_ZN12EventManager6detachEiP14IEventReceiver>
  2c2902:	210d      	movs	r1, #13
  2c2904:	1c22      	adds	r2, r4, #0
  2c2906:	1c28      	adds	r0, r5, #0
  2c2908:	f0ae f81e 	bl	370948 <_ZN12EventManager6detachEiP14IEventReceiver>
  2c290c:	2106      	movs	r1, #6
  2c290e:	1c22      	adds	r2, r4, #0
  2c2910:	1c28      	adds	r0, r5, #0
  2c2912:	f0ae f819 	bl	370948 <_ZN12EventManager6detachEiP14IEventReceiver>
  2c2916:	f0b0 f929 	bl	372b6c <_ZN12DebugConsole11getInstanceEv>
  2c291a:	2103      	movs	r1, #3
  2c291c:	f0ae fe2c 	bl	371578 <_ZN12DebugConsole15activateProfileEi>
  2c2920:	6a61      	ldr	r1, [r4, #36]
  2c2922:	2380      	movs	r3, #128
  2c2924:	041b      	lsls	r3, r3, #16
  2c2926:	4299      	cmp	r1, r3
  2c2928:	d004      	beq.n	2c2934 <_ZN20FlyingControlHandler10deactivateEv+0x68>
  2c292a:	4b05      	ldr	r3, [pc, #20]	(2c2940 <_ZN20FlyingControlHandler10deactivateEv+0x74>)
  2c292c:	58f3      	ldr	r3, [r6, r3]
  2c292e:	6818      	ldr	r0, [r3, #0]
  2c2930:	f7ff fbbe 	bl	2c20b0 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE>
  2c2934:	bd70      	pop	{r4, r5, r6, pc}
  2c2936:	46c0      	nop			(mov r8, r8)
  2c2938:	003b12b0 	.word	0x003b12b0
  2c293c:	00000504 	.word	0x00000504
  2c2940:	000034a4 	.word	0x000034a4
