/* _ZN13EvMouseButtonD0Ev
 * EvMouseButton::~EvMouseButton()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58581
 * Address: 0x00283b45  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:EvMouseButton; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58581
 * Status: analysis listing
 */

00283b44 <_ZN13EvMouseButtonD0Ev>:
  283b44:	b510      	push	{r4, lr}
  283b46:	4b05      	ldr	r3, [pc, #20]	(283b5c <_ZN13EvMouseButtonD0Ev+0x18>)
  283b48:	4a05      	ldr	r2, [pc, #20]	(283b60 <_ZN13EvMouseButtonD0Ev+0x1c>)
  283b4a:	1c04      	adds	r4, r0, #0
  283b4c:	447b      	add	r3, pc
  283b4e:	589a      	ldr	r2, [r3, r2]
  283b50:	3208      	adds	r2, #8
  283b52:	6002      	str	r2, [r0, #0]
  283b54:	f7fd fc66 	bl	281424 <_ZdlPv>
  283b58:	1c20      	adds	r0, r4, #0
  283b5a:	bd10      	pop	{r4, pc}
  283b5c:	003f0038 	.word	0x003f0038
  283b60:	0000092c 	.word	0x0000092c
