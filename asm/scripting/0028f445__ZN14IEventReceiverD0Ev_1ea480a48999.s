/* _ZN14IEventReceiverD0Ev
 * IEventReceiver::~IEventReceiver()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59768
 * Address: 0x0028f445  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:IEventReceiver; source-marker subsystem differs:rendering
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59768
 * Status: analysis listing
 */

0028f444 <_ZN14IEventReceiverD0Ev>:
  28f444:	b510      	push	{r4, lr}
  28f446:	4b05      	ldr	r3, [pc, #20]	(28f45c <_ZN14IEventReceiverD0Ev+0x18>)
  28f448:	4a05      	ldr	r2, [pc, #20]	(28f460 <_ZN14IEventReceiverD0Ev+0x1c>)
  28f44a:	1c04      	adds	r4, r0, #0
  28f44c:	447b      	add	r3, pc
  28f44e:	589a      	ldr	r2, [r3, r2]
  28f450:	3208      	adds	r2, #8
  28f452:	6002      	str	r2, [r0, #0]
  28f454:	f7f1 ffe6 	bl	281424 <_ZdlPv>
  28f458:	1c20      	adds	r0, r4, #0
  28f45a:	bd10      	pop	{r4, pc}
  28f45c:	003e4738 	.word	0x003e4738
  28f460:	000008ec 	.word	0x000008ec
