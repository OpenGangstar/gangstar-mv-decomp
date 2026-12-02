/* _ZN12SlideControlD0Ev
 * SlideControl::~SlideControl()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67210
 * Address: 0x002beab9  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideControl
 * Source file candidate: SlideControl.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67210
 * Status: analysis listing
 */

002beab8 <_ZN12SlideControlD0Ev>:
  2beab8:	b510      	push	{r4, lr}
  2beaba:	4b09      	ldr	r3, [pc, #36]	(2beae0 <_ZN12SlideControlD0Ev+0x28>)
  2beabc:	4a09      	ldr	r2, [pc, #36]	(2beae4 <_ZN12SlideControlD0Ev+0x2c>)
  2beabe:	1c04      	adds	r4, r0, #0
  2beac0:	447b      	add	r3, pc
  2beac2:	589a      	ldr	r2, [r3, r2]
  2beac4:	1c13      	adds	r3, r2, #0
  2beac6:	3308      	adds	r3, #8
  2beac8:	3270      	adds	r2, #112
  2beaca:	6003      	str	r3, [r0, #0]
  2beacc:	334c      	adds	r3, #76
  2beace:	6043      	str	r3, [r0, #4]
  2bead0:	6082      	str	r2, [r0, #8]
  2bead2:	f7fb feb7 	bl	2ba844 <_ZN10HudElementD2Ev>
  2bead6:	1c20      	adds	r0, r4, #0
  2bead8:	f7c2 fca4 	bl	281424 <_ZdlPv>
  2beadc:	1c20      	adds	r0, r4, #0
  2beade:	bd10      	pop	{r4, pc}
  2beae0:	003b50c4 	.word	0x003b50c4
  2beae4:	00000aa8 	.word	0x00000aa8
