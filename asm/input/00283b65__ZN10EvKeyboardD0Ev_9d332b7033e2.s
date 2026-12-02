/* _ZN10EvKeyboardD0Ev
 * EvKeyboard::~EvKeyboard()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67597
 * Address: 0x00283b65  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:EvKeyboard; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67597
 * Status: analysis listing
 */

00283b64 <_ZN10EvKeyboardD0Ev>:
  283b64:	b510      	push	{r4, lr}
  283b66:	4b05      	ldr	r3, [pc, #20]	(283b7c <_ZN10EvKeyboardD0Ev+0x18>)
  283b68:	4a05      	ldr	r2, [pc, #20]	(283b80 <_ZN10EvKeyboardD0Ev+0x1c>)
  283b6a:	1c04      	adds	r4, r0, #0
  283b6c:	447b      	add	r3, pc
  283b6e:	589a      	ldr	r2, [r3, r2]
  283b70:	3208      	adds	r2, #8
  283b72:	6002      	str	r2, [r0, #0]
  283b74:	f7fd fc56 	bl	281424 <_ZdlPv>
  283b78:	1c20      	adds	r0, r4, #0
  283b7a:	bd10      	pop	{r4, pc}
  283b7c:	003f0018 	.word	0x003f0018
  283b80:	0000092c 	.word	0x0000092c
