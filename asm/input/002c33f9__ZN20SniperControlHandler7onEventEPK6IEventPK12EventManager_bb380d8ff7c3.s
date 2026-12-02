/* _ZN20SniperControlHandler7onEventEPK6IEventPK12EventManager
 * SniperControlHandler::onEvent(IEvent const*, EventManager const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47132
 * Address: 0x002c33f9  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: SniperControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47132
 * Status: analysis listing
 */

002c33f8 <_ZN20SniperControlHandler7onEventEPK6IEventPK12EventManager>:
  2c33f8:	b570      	push	{r4, r5, r6, lr}
  2c33fa:	4c19      	ldr	r4, [pc, #100]	(2c3460 <_ZN20SniperControlHandler7onEventEPK6IEventPK12EventManager+0x68>)
  2c33fc:	6843      	ldr	r3, [r0, #4]
  2c33fe:	1c05      	adds	r5, r0, #0
  2c3400:	447c      	add	r4, pc
  2c3402:	1c0e      	adds	r6, r1, #0
  2c3404:	2b00      	cmp	r3, #0
  2c3406:	d007      	beq.n	2c3418 <_ZN20SniperControlHandler7onEventEPK6IEventPK12EventManager+0x20>
  2c3408:	f7be fffe 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c340c:	4b15      	ldr	r3, [pc, #84]	(2c3464 <_ZN20SniperControlHandler7onEventEPK6IEventPK12EventManager+0x6c>)
  2c340e:	58c0      	ldr	r0, [r0, r3]
  2c3410:	f7fd fe8e 	bl	2c1130 <_ZNK15CControlManager8isLockedEv>
  2c3414:	2800      	cmp	r0, #0
  2c3416:	d000      	beq.n	2c341a <_ZN20SniperControlHandler7onEventEPK6IEventPK12EventManager+0x22>
  2c3418:	bd70      	pop	{r4, r5, r6, pc}
  2c341a:	f045 fcb5 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2c341e:	f043 fc9b 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  2c3422:	2800      	cmp	r0, #0
  2c3424:	d1f8      	bne.n	2c3418 <_ZN20SniperControlHandler7onEventEPK6IEventPK12EventManager+0x20>
  2c3426:	4b10      	ldr	r3, [pc, #64]	(2c3468 <_ZN20SniperControlHandler7onEventEPK6IEventPK12EventManager+0x70>)
  2c3428:	58e3      	ldr	r3, [r4, r3]
  2c342a:	781b      	ldrb	r3, [r3, #0]
  2c342c:	2b00      	cmp	r3, #0
  2c342e:	d1f3      	bne.n	2c3418 <_ZN20SniperControlHandler7onEventEPK6IEventPK12EventManager+0x20>
  2c3430:	6833      	ldr	r3, [r6, #0]
  2c3432:	1c30      	adds	r0, r6, #0
  2c3434:	689b      	ldr	r3, [r3, #8]
  2c3436:	4798      	blx	r3
  2c3438:	2808      	cmp	r0, #8
  2c343a:	d008      	beq.n	2c344e <_ZN20SniperControlHandler7onEventEPK6IEventPK12EventManager+0x56>
  2c343c:	280d      	cmp	r0, #13
  2c343e:	d00a      	beq.n	2c3456 <_ZN20SniperControlHandler7onEventEPK6IEventPK12EventManager+0x5e>
  2c3440:	2807      	cmp	r0, #7
  2c3442:	d1e9      	bne.n	2c3418 <_ZN20SniperControlHandler7onEventEPK6IEventPK12EventManager+0x20>
  2c3444:	1c28      	adds	r0, r5, #0
  2c3446:	1c31      	adds	r1, r6, #0
  2c3448:	f7ff ff0c 	bl	2c3264 <_ZN20SniperControlHandler15handleStickMoveEPK11EvStickMove>
  2c344c:	e7e4      	b.n	2c3418 <_ZN20SniperControlHandler7onEventEPK6IEventPK12EventManager+0x20>
  2c344e:	1c28      	adds	r0, r5, #0
  2c3450:	f7ff ff1c 	bl	2c328c <_ZN20SniperControlHandler19handleStickReleasedEv>
  2c3454:	e7e0      	b.n	2c3418 <_ZN20SniperControlHandler7onEventEPK6IEventPK12EventManager+0x20>
  2c3456:	1c28      	adds	r0, r5, #0
  2c3458:	1c31      	adds	r1, r6, #0
  2c345a:	f7ff ffab 	bl	2c33b4 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton>
  2c345e:	e7db      	b.n	2c3418 <_ZN20SniperControlHandler7onEventEPK6IEventPK12EventManager+0x20>
  2c3460:	003b0784 	.word	0x003b0784
  2c3464:	000179e4 	.word	0x000179e4
  2c3468:	00003344 	.word	0x00003344
