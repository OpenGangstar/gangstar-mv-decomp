/* _ZN4Data13ActorShutdownD0Ev
 * Data::ActorShutdown::~ActorShutdown()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46522
 * Address: 0x002f5b25  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorShutdown
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46522
 * Status: analysis listing
 */

002f5b24 <_ZN4Data13ActorShutdownD0Ev>:
  2f5b24:	b510      	push	{r4, lr}
  2f5b26:	4b08      	ldr	r3, [pc, #32]	(2f5b48 <_ZN4Data13ActorShutdownD0Ev+0x24>)
  2f5b28:	4a08      	ldr	r2, [pc, #32]	(2f5b4c <_ZN4Data13ActorShutdownD0Ev+0x28>)
  2f5b2a:	1c04      	adds	r4, r0, #0
  2f5b2c:	447b      	add	r3, pc
  2f5b2e:	589a      	ldr	r2, [r3, r2]
  2f5b30:	3208      	adds	r2, #8
  2f5b32:	6002      	str	r2, [r0, #0]
  2f5b34:	68c0      	ldr	r0, [r0, #12]
  2f5b36:	2800      	cmp	r0, #0
  2f5b38:	d001      	beq.n	2f5b3e <_ZN4Data13ActorShutdownD0Ev+0x1a>
  2f5b3a:	f78b fc6d 	bl	281418 <_ZdaPv>
  2f5b3e:	1c20      	adds	r0, r4, #0
  2f5b40:	f78b fc70 	bl	281424 <_ZdlPv>
  2f5b44:	1c20      	adds	r0, r4, #0
  2f5b46:	bd10      	pop	{r4, pc}
  2f5b48:	0037e058 	.word	0x0037e058
  2f5b4c:	000029ac 	.word	0x000029ac
