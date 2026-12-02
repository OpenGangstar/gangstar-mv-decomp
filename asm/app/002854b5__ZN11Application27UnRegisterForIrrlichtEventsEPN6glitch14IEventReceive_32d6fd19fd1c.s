/* _ZN11Application27UnRegisterForIrrlichtEventsEPN6glitch14IEventReceiverE
 * Application::UnRegisterForIrrlichtEvents(glitch::IEventReceiver*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68107
 * Address: 0x002854b5  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68107
 * Status: analysis listing
 */

002854b4 <_ZN11Application27UnRegisterForIrrlichtEventsEPN6glitch14IEventReceiverE>:
  2854b4:	b570      	push	{r4, r5, r6, lr}
  2854b6:	1e0d      	subs	r5, r1, #0
  2854b8:	d00c      	beq.n	2854d4 <_ZN11Application27UnRegisterForIrrlichtEventsEPN6glitch14IEventReceiverE+0x20>
  2854ba:	4b0b      	ldr	r3, [pc, #44]	(2854e8 <_ZN11Application27UnRegisterForIrrlichtEventsEPN6glitch14IEventReceiverE+0x34>)
  2854bc:	4a0a      	ldr	r2, [pc, #40]	(2854e8 <_ZN11Application27UnRegisterForIrrlichtEventsEPN6glitch14IEventReceiverE+0x34>)
  2854be:	58c3      	ldr	r3, [r0, r3]
  2854c0:	1886      	adds	r6, r0, r2
  2854c2:	429e      	cmp	r6, r3
  2854c4:	d006      	beq.n	2854d4 <_ZN11Application27UnRegisterForIrrlichtEventsEPN6glitch14IEventReceiverE+0x20>
  2854c6:	689a      	ldr	r2, [r3, #8]
  2854c8:	681c      	ldr	r4, [r3, #0]
  2854ca:	4295      	cmp	r5, r2
  2854cc:	d003      	beq.n	2854d6 <_ZN11Application27UnRegisterForIrrlichtEventsEPN6glitch14IEventReceiverE+0x22>
  2854ce:	1c23      	adds	r3, r4, #0
  2854d0:	429e      	cmp	r6, r3
  2854d2:	d1f8      	bne.n	2854c6 <_ZN11Application27UnRegisterForIrrlichtEventsEPN6glitch14IEventReceiverE+0x12>
  2854d4:	bd70      	pop	{r4, r5, r6, pc}
  2854d6:	685a      	ldr	r2, [r3, #4]
  2854d8:	1c18      	adds	r0, r3, #0
  2854da:	2100      	movs	r1, #0
  2854dc:	6014      	str	r4, [r2, #0]
  2854de:	6062      	str	r2, [r4, #4]
  2854e0:	f7fb ff6a 	bl	2813b8 <_Z10CustomFreePvi>
  2854e4:	1c23      	adds	r3, r4, #0
  2854e6:	e7f3      	b.n	2854d0 <_ZN11Application27UnRegisterForIrrlichtEventsEPN6glitch14IEventReceiverE+0x1c>
  2854e8:	000179b4 	.word	0x000179b4
