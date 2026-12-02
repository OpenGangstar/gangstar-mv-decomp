/* _ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager
 * OnFootControlHandler::onEvent(IEvent const*, EventManager const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63248
 * Address: 0x002c3051  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: OnFootControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63248
 * Status: analysis listing
 */

002c3050 <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager>:
  2c3050:	b570      	push	{r4, r5, r6, lr}
  2c3052:	4c19      	ldr	r4, [pc, #100]	(2c30b8 <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager+0x68>)
  2c3054:	6843      	ldr	r3, [r0, #4]
  2c3056:	1c05      	adds	r5, r0, #0
  2c3058:	447c      	add	r4, pc
  2c305a:	1c0e      	adds	r6, r1, #0
  2c305c:	2b00      	cmp	r3, #0
  2c305e:	d007      	beq.n	2c3070 <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager+0x20>
  2c3060:	f7bf f9d2 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c3064:	4b15      	ldr	r3, [pc, #84]	(2c30bc <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager+0x6c>)
  2c3066:	58c0      	ldr	r0, [r0, r3]
  2c3068:	f7fe f862 	bl	2c1130 <_ZNK15CControlManager8isLockedEv>
  2c306c:	2800      	cmp	r0, #0
  2c306e:	d000      	beq.n	2c3072 <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager+0x22>
  2c3070:	bd70      	pop	{r4, r5, r6, pc}
  2c3072:	f045 fe89 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2c3076:	f043 fe6f 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  2c307a:	2800      	cmp	r0, #0
  2c307c:	d1f8      	bne.n	2c3070 <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager+0x20>
  2c307e:	4b10      	ldr	r3, [pc, #64]	(2c30c0 <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager+0x70>)
  2c3080:	58e3      	ldr	r3, [r4, r3]
  2c3082:	781b      	ldrb	r3, [r3, #0]
  2c3084:	2b00      	cmp	r3, #0
  2c3086:	d1f3      	bne.n	2c3070 <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager+0x20>
  2c3088:	6833      	ldr	r3, [r6, #0]
  2c308a:	1c30      	adds	r0, r6, #0
  2c308c:	689b      	ldr	r3, [r3, #8]
  2c308e:	4798      	blx	r3
  2c3090:	2808      	cmp	r0, #8
  2c3092:	d008      	beq.n	2c30a6 <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager+0x56>
  2c3094:	280d      	cmp	r0, #13
  2c3096:	d00a      	beq.n	2c30ae <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager+0x5e>
  2c3098:	2807      	cmp	r0, #7
  2c309a:	d1e9      	bne.n	2c3070 <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager+0x20>
  2c309c:	1c28      	adds	r0, r5, #0
  2c309e:	1c31      	adds	r1, r6, #0
  2c30a0:	f7ff fd74 	bl	2c2b8c <_ZN20OnFootControlHandler15handleStickMoveEPK11EvStickMove>
  2c30a4:	e7e4      	b.n	2c3070 <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager+0x20>
  2c30a6:	1c28      	adds	r0, r5, #0
  2c30a8:	f7ff fd84 	bl	2c2bb4 <_ZN20OnFootControlHandler19handleStickReleasedEv>
  2c30ac:	e7e0      	b.n	2c3070 <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager+0x20>
  2c30ae:	1c28      	adds	r0, r5, #0
  2c30b0:	1c31      	adds	r1, r6, #0
  2c30b2:	f7ff ff9f 	bl	2c2ff4 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton>
  2c30b6:	e7db      	b.n	2c3070 <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager+0x20>
  2c30b8:	003b0b2c 	.word	0x003b0b2c
  2c30bc:	000179e4 	.word	0x000179e4
  2c30c0:	00003344 	.word	0x00003344
