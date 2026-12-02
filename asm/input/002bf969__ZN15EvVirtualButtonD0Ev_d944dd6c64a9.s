/* _ZN15EvVirtualButtonD0Ev
 * EvVirtualButton::~EvVirtualButton()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62724
 * Address: 0x002bf969  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:EvVirtualButton; source-marker subsystem differs:ui
 * Source file candidate: VirtualButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62724
 * Status: analysis listing
 */

002bf968 <_ZN15EvVirtualButtonD0Ev>:
  2bf968:	b510      	push	{r4, lr}
  2bf96a:	4b05      	ldr	r3, [pc, #20]	(2bf980 <_ZN15EvVirtualButtonD0Ev+0x18>)
  2bf96c:	4a05      	ldr	r2, [pc, #20]	(2bf984 <_ZN15EvVirtualButtonD0Ev+0x1c>)
  2bf96e:	1c04      	adds	r4, r0, #0
  2bf970:	447b      	add	r3, pc
  2bf972:	589a      	ldr	r2, [r3, r2]
  2bf974:	3208      	adds	r2, #8
  2bf976:	6002      	str	r2, [r0, #0]
  2bf978:	f7c1 fd54 	bl	281424 <_ZdlPv>
  2bf97c:	1c20      	adds	r0, r4, #0
  2bf97e:	bd10      	pop	{r4, pc}
  2bf980:	003b4214 	.word	0x003b4214
  2bf984:	0000092c 	.word	0x0000092c
