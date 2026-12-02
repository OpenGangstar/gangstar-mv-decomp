/* _ZN13VirtualButtonD0Ev
 * VirtualButton::~VirtualButton()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46318
 * Address: 0x002bfd4d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:VirtualButton
 * Source file candidate: VirtualButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46318
 * Status: analysis listing
 */

002bfd4c <_ZN13VirtualButtonD0Ev>:
  2bfd4c:	b510      	push	{r4, lr}
  2bfd4e:	4b09      	ldr	r3, [pc, #36]	(2bfd74 <_ZN13VirtualButtonD0Ev+0x28>)
  2bfd50:	4a09      	ldr	r2, [pc, #36]	(2bfd78 <_ZN13VirtualButtonD0Ev+0x2c>)
  2bfd52:	1c04      	adds	r4, r0, #0
  2bfd54:	447b      	add	r3, pc
  2bfd56:	589a      	ldr	r2, [r3, r2]
  2bfd58:	1c13      	adds	r3, r2, #0
  2bfd5a:	3308      	adds	r3, #8
  2bfd5c:	3270      	adds	r2, #112
  2bfd5e:	6003      	str	r3, [r0, #0]
  2bfd60:	334c      	adds	r3, #76
  2bfd62:	6043      	str	r3, [r0, #4]
  2bfd64:	6082      	str	r2, [r0, #8]
  2bfd66:	f7fa fd6d 	bl	2ba844 <_ZN10HudElementD2Ev>
  2bfd6a:	1c20      	adds	r0, r4, #0
  2bfd6c:	f7c1 fb5a 	bl	281424 <_ZdlPv>
  2bfd70:	1c20      	adds	r0, r4, #0
  2bfd72:	bd10      	pop	{r4, pc}
  2bfd74:	003b3e30 	.word	0x003b3e30
  2bfd78:	0000329c 	.word	0x0000329c
