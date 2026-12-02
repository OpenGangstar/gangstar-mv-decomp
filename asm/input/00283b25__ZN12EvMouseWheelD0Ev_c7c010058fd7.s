/* _ZN12EvMouseWheelD0Ev
 * EvMouseWheel::~EvMouseWheel()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47096
 * Address: 0x00283b25  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:EvMouseWheel; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47096
 * Status: analysis listing
 */

00283b24 <_ZN12EvMouseWheelD0Ev>:
  283b24:	b510      	push	{r4, lr}
  283b26:	4b05      	ldr	r3, [pc, #20]	(283b3c <_ZN12EvMouseWheelD0Ev+0x18>)
  283b28:	4a05      	ldr	r2, [pc, #20]	(283b40 <_ZN12EvMouseWheelD0Ev+0x1c>)
  283b2a:	1c04      	adds	r4, r0, #0
  283b2c:	447b      	add	r3, pc
  283b2e:	589a      	ldr	r2, [r3, r2]
  283b30:	3208      	adds	r2, #8
  283b32:	6002      	str	r2, [r0, #0]
  283b34:	f7fd fc76 	bl	281424 <_ZdlPv>
  283b38:	1c20      	adds	r0, r4, #0
  283b3a:	bd10      	pop	{r4, pc}
  283b3c:	003f0058 	.word	0x003f0058
  283b40:	0000092c 	.word	0x0000092c
