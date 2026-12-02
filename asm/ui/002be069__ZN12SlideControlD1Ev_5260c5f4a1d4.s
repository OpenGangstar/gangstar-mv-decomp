/* _ZN12SlideControlD1Ev
 * SlideControl::~SlideControl()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49009
 * Address: 0x002be069  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideControl
 * Source file candidate: SlideControl.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49009
 * Status: analysis listing
 */

002be068 <_ZN12SlideControlD1Ev>:
  2be068:	b510      	push	{r4, lr}
  2be06a:	4b08      	ldr	r3, [pc, #32]	(2be08c <_ZN12SlideControlD1Ev+0x24>)
  2be06c:	4a08      	ldr	r2, [pc, #32]	(2be090 <_ZN12SlideControlD1Ev+0x28>)
  2be06e:	1c04      	adds	r4, r0, #0
  2be070:	447b      	add	r3, pc
  2be072:	589a      	ldr	r2, [r3, r2]
  2be074:	1c13      	adds	r3, r2, #0
  2be076:	3308      	adds	r3, #8
  2be078:	3270      	adds	r2, #112
  2be07a:	6003      	str	r3, [r0, #0]
  2be07c:	334c      	adds	r3, #76
  2be07e:	6043      	str	r3, [r0, #4]
  2be080:	6082      	str	r2, [r0, #8]
  2be082:	f7fc fbdf 	bl	2ba844 <_ZN10HudElementD2Ev>
  2be086:	1c20      	adds	r0, r4, #0
  2be088:	bd10      	pop	{r4, pc}
  2be08a:	46c0      	nop			(mov r8, r8)
  2be08c:	003b5b14 	.word	0x003b5b14
  2be090:	00000aa8 	.word	0x00000aa8
