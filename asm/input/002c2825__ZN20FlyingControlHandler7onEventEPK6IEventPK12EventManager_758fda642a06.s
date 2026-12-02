/* _ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager
 * FlyingControlHandler::onEvent(IEvent const*, EventManager const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60559
 * Address: 0x002c2825  Size: 0xa8
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: FlyingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60559
 * Status: analysis listing
 */

002c2824 <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager>:
  2c2824:	b570      	push	{r4, r5, r6, lr}
  2c2826:	4c25      	ldr	r4, [pc, #148]	(2c28bc <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x98>)
  2c2828:	6842      	ldr	r2, [r0, #4]
  2c282a:	1c05      	adds	r5, r0, #0
  2c282c:	447c      	add	r4, pc
  2c282e:	1c0e      	adds	r6, r1, #0
  2c2830:	2a00      	cmp	r2, #0
  2c2832:	d00c      	beq.n	2c284e <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x2a>
  2c2834:	23a0      	movs	r3, #160
  2c2836:	009b      	lsls	r3, r3, #2
  2c2838:	58d3      	ldr	r3, [r2, r3]
  2c283a:	2b00      	cmp	r3, #0
  2c283c:	d007      	beq.n	2c284e <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x2a>
  2c283e:	f7bf fde3 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c2842:	4b1f      	ldr	r3, [pc, #124]	(2c28c0 <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x9c>)
  2c2844:	58c0      	ldr	r0, [r0, r3]
  2c2846:	f7fe fc73 	bl	2c1130 <_ZNK15CControlManager8isLockedEv>
  2c284a:	2800      	cmp	r0, #0
  2c284c:	d000      	beq.n	2c2850 <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x2c>
  2c284e:	bd70      	pop	{r4, r5, r6, pc}
  2c2850:	f046 fa9a 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2c2854:	f044 fa80 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  2c2858:	2800      	cmp	r0, #0
  2c285a:	d1f8      	bne.n	2c284e <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x2a>
  2c285c:	4b19      	ldr	r3, [pc, #100]	(2c28c4 <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0xa0>)
  2c285e:	58e3      	ldr	r3, [r4, r3]
  2c2860:	781b      	ldrb	r3, [r3, #0]
  2c2862:	2b00      	cmp	r3, #0
  2c2864:	d1f3      	bne.n	2c284e <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x2a>
  2c2866:	6833      	ldr	r3, [r6, #0]
  2c2868:	1c30      	adds	r0, r6, #0
  2c286a:	689b      	ldr	r3, [r3, #8]
  2c286c:	4798      	blx	r3
  2c286e:	3806      	subs	r0, #6
  2c2870:	2808      	cmp	r0, #8
  2c2872:	d8ec      	bhi.n	2c284e <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x2a>
  2c2874:	4b14      	ldr	r3, [pc, #80]	(2c28c8 <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0xa4>)
  2c2876:	0080      	lsls	r0, r0, #2
  2c2878:	18e4      	adds	r4, r4, r3
  2c287a:	5823      	ldr	r3, [r4, r0]
  2c287c:	191c      	adds	r4, r3, r4
  2c287e:	46a7      	mov	pc, r4
  2c2880:	1c28      	adds	r0, r5, #0
  2c2882:	1c31      	adds	r1, r6, #0
  2c2884:	f7ff fcee 	bl	2c2264 <_ZN20FlyingControlHandler15handleWheelTurnEPK11EvWheelTurn>
  2c2888:	e7e1      	b.n	2c284e <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x2a>
  2c288a:	1c28      	adds	r0, r5, #0
  2c288c:	1c31      	adds	r1, r6, #0
  2c288e:	f7ff fe2d 	bl	2c24ec <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton>
  2c2892:	e7dc      	b.n	2c284e <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x2a>
  2c2894:	1c28      	adds	r0, r5, #0
  2c2896:	1c31      	adds	r1, r6, #0
  2c2898:	f7ff fcc6 	bl	2c2228 <_ZN20FlyingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove>
  2c289c:	e7d7      	b.n	2c284e <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x2a>
  2c289e:	1c28      	adds	r0, r5, #0
  2c28a0:	1c31      	adds	r1, r6, #0
  2c28a2:	f7ff fcad 	bl	2c2200 <_ZN20FlyingControlHandler24handleLeftRightStickMoveEPK20EvLeftRightStickMove>
  2c28a6:	e7d2      	b.n	2c284e <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x2a>
  2c28a8:	1c28      	adds	r0, r5, #0
  2c28aa:	1c31      	adds	r1, r6, #0
  2c28ac:	f7ff ff9c 	bl	2c27e8 <_ZN20FlyingControlHandler15handleStickMoveEPK11EvStickMove>
  2c28b0:	e7cd      	b.n	2c284e <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x2a>
  2c28b2:	1c28      	adds	r0, r5, #0
  2c28b4:	1c31      	adds	r1, r6, #0
  2c28b6:	f7ff fe59 	bl	2c256c <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration>
  2c28ba:	e7c8      	b.n	2c284e <_ZN20FlyingControlHandler7onEventEPK6IEventPK12EventManager+0x2a>
  2c28bc:	003b1358 	.word	0x003b1358
  2c28c0:	000179e4 	.word	0x000179e4
  2c28c4:	00003344 	.word	0x00003344
  2c28c8:	fff46524 	.word	0xfff46524
