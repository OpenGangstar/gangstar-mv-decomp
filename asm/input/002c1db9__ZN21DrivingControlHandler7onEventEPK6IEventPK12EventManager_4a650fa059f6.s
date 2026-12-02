/* _ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager
 * DrivingControlHandler::onEvent(IEvent const*, EventManager const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69827
 * Address: 0x002c1db9  Size: 0xa4
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: DrivingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69827
 * Status: analysis listing
 */

002c1db8 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager>:
  2c1db8:	b570      	push	{r4, r5, r6, lr}
  2c1dba:	4c24      	ldr	r4, [pc, #144]	(2c1e4c <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x94>)
  2c1dbc:	6843      	ldr	r3, [r0, #4]
  2c1dbe:	1c05      	adds	r5, r0, #0
  2c1dc0:	447c      	add	r4, pc
  2c1dc2:	1c0e      	adds	r6, r1, #0
  2c1dc4:	2b00      	cmp	r3, #0
  2c1dc6:	d007      	beq.n	2c1dd8 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x20>
  2c1dc8:	22a0      	movs	r2, #160
  2c1dca:	0092      	lsls	r2, r2, #2
  2c1dcc:	589a      	ldr	r2, [r3, r2]
  2c1dce:	2a00      	cmp	r2, #0
  2c1dd0:	d002      	beq.n	2c1dd8 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x20>
  2c1dd2:	889b      	ldrh	r3, [r3, #4]
  2c1dd4:	07da      	lsls	r2, r3, #31
  2c1dd6:	d400      	bmi.n	2c1dda <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x22>
  2c1dd8:	bd70      	pop	{r4, r5, r6, pc}
  2c1dda:	f7c0 fb15 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c1dde:	4b1c      	ldr	r3, [pc, #112]	(2c1e50 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x98>)
  2c1de0:	58c0      	ldr	r0, [r0, r3]
  2c1de2:	f7ff f9a5 	bl	2c1130 <_ZNK15CControlManager8isLockedEv>
  2c1de6:	2800      	cmp	r0, #0
  2c1de8:	d1f6      	bne.n	2c1dd8 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x20>
  2c1dea:	f046 ffcd 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2c1dee:	f044 ffb3 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  2c1df2:	2800      	cmp	r0, #0
  2c1df4:	d1f0      	bne.n	2c1dd8 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x20>
  2c1df6:	4b17      	ldr	r3, [pc, #92]	(2c1e54 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x9c>)
  2c1df8:	58e3      	ldr	r3, [r4, r3]
  2c1dfa:	781b      	ldrb	r3, [r3, #0]
  2c1dfc:	2b00      	cmp	r3, #0
  2c1dfe:	d1eb      	bne.n	2c1dd8 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x20>
  2c1e00:	6833      	ldr	r3, [r6, #0]
  2c1e02:	1c30      	adds	r0, r6, #0
  2c1e04:	689b      	ldr	r3, [r3, #8]
  2c1e06:	4798      	blx	r3
  2c1e08:	3806      	subs	r0, #6
  2c1e0a:	2808      	cmp	r0, #8
  2c1e0c:	d8e4      	bhi.n	2c1dd8 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x20>
  2c1e0e:	4b12      	ldr	r3, [pc, #72]	(2c1e58 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0xa0>)
  2c1e10:	0080      	lsls	r0, r0, #2
  2c1e12:	18e4      	adds	r4, r4, r3
  2c1e14:	5823      	ldr	r3, [r4, r0]
  2c1e16:	191c      	adds	r4, r3, r4
  2c1e18:	46a7      	mov	pc, r4
  2c1e1a:	1c28      	adds	r0, r5, #0
  2c1e1c:	1c31      	adds	r1, r6, #0
  2c1e1e:	f7ff fc9d 	bl	2c175c <_ZN21DrivingControlHandler15handleWheelTurnEPK11EvWheelTurn>
  2c1e22:	e7d9      	b.n	2c1dd8 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x20>
  2c1e24:	1c28      	adds	r0, r5, #0
  2c1e26:	1c31      	adds	r1, r6, #0
  2c1e28:	f7ff fe18 	bl	2c1a5c <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton>
  2c1e2c:	e7d4      	b.n	2c1dd8 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x20>
  2c1e2e:	1c28      	adds	r0, r5, #0
  2c1e30:	1c31      	adds	r1, r6, #0
  2c1e32:	f7ff fc75 	bl	2c1720 <_ZN21DrivingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove>
  2c1e36:	e7cf      	b.n	2c1dd8 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x20>
  2c1e38:	1c28      	adds	r0, r5, #0
  2c1e3a:	1c31      	adds	r1, r6, #0
  2c1e3c:	f7ff fc5c 	bl	2c16f8 <_ZN21DrivingControlHandler24handleLeftRightStickMoveEPK20EvLeftRightStickMove>
  2c1e40:	e7ca      	b.n	2c1dd8 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x20>
  2c1e42:	1c28      	adds	r0, r5, #0
  2c1e44:	1c31      	adds	r1, r6, #0
  2c1e46:	f7ff fe53 	bl	2c1af0 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration>
  2c1e4a:	e7c5      	b.n	2c1dd8 <_ZN21DrivingControlHandler7onEventEPK6IEventPK12EventManager+0x20>
  2c1e4c:	003b1dc4 	.word	0x003b1dc4
  2c1e50:	000179e4 	.word	0x000179e4
  2c1e54:	00003344 	.word	0x00003344
  2c1e58:	fff463e0 	.word	0xfff463e0
