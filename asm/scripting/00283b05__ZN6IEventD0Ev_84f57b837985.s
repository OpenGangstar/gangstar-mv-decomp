/* _ZN6IEventD0Ev
 * IEvent::~IEvent()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70295
 * Address: 0x00283b05  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:IEvent; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70295
 * Status: analysis listing
 */

00283b04 <_ZN6IEventD0Ev>:
  283b04:	b510      	push	{r4, lr}
  283b06:	4b05      	ldr	r3, [pc, #20]	(283b1c <_ZN6IEventD0Ev+0x18>)
  283b08:	4a05      	ldr	r2, [pc, #20]	(283b20 <_ZN6IEventD0Ev+0x1c>)
  283b0a:	1c04      	adds	r4, r0, #0
  283b0c:	447b      	add	r3, pc
  283b0e:	589a      	ldr	r2, [r3, r2]
  283b10:	3208      	adds	r2, #8
  283b12:	6002      	str	r2, [r0, #0]
  283b14:	f7fd fc86 	bl	281424 <_ZdlPv>
  283b18:	1c20      	adds	r0, r4, #0
  283b1a:	bd10      	pop	{r4, pc}
  283b1c:	003f0078 	.word	0x003f0078
  283b20:	0000092c 	.word	0x0000092c
