/* _ZN11Application25RegisterForIrrlichtEventsEPN6glitch14IEventReceiverE
 * Application::RegisterForIrrlichtEvents(glitch::IEventReceiver*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54368
 * Address: 0x00285595  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54368
 * Status: analysis listing
 */

00285594 <_ZN11Application25RegisterForIrrlichtEventsEPN6glitch14IEventReceiverE>:
  285594:	b570      	push	{r4, r5, r6, lr}
  285596:	1c04      	adds	r4, r0, #0
  285598:	1e0d      	subs	r5, r1, #0
  28559a:	d00b      	beq.n	2855b4 <_ZN11Application25RegisterForIrrlichtEventsEPN6glitch14IEventReceiverE+0x20>
  28559c:	200c      	movs	r0, #12
  28559e:	f7fc f883 	bl	2816a8 <_Z11CustomAllocj>
  2855a2:	4b05      	ldr	r3, [pc, #20]	(2855b8 <_ZN11Application25RegisterForIrrlichtEventsEPN6glitch14IEventReceiverE+0x24>)
  2855a4:	6085      	str	r5, [r0, #8]
  2855a6:	4d05      	ldr	r5, [pc, #20]	(2855bc <_ZN11Application25RegisterForIrrlichtEventsEPN6glitch14IEventReceiverE+0x28>)
  2855a8:	58e2      	ldr	r2, [r4, r3]
  2855aa:	1961      	adds	r1, r4, r5
  2855ac:	6001      	str	r1, [r0, #0]
  2855ae:	6042      	str	r2, [r0, #4]
  2855b0:	6010      	str	r0, [r2, #0]
  2855b2:	50e0      	str	r0, [r4, r3]
  2855b4:	bd70      	pop	{r4, r5, r6, pc}
  2855b6:	46c0      	nop			(mov r8, r8)
  2855b8:	000179b8 	.word	0x000179b8
  2855bc:	000179b4 	.word	0x000179b4
