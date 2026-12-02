/* _ZN8RenderFX9GotoFrameEPKcS1_b
 * RenderFX::GotoFrame(char const*, char const*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61704
 * Address: 0x003b3741  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61704
 * Status: analysis listing
 */

003b3740 <_ZN8RenderFX9GotoFrameEPKcS1_b>:
  3b3740:	b570      	push	{r4, r5, r6, lr}
  3b3742:	1c16      	adds	r6, r2, #0
  3b3744:	1c1d      	adds	r5, r3, #0
  3b3746:	1c04      	adds	r4, r0, #0
  3b3748:	f7fe f892 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3b374c:	1c32      	adds	r2, r6, #0
  3b374e:	1c01      	adds	r1, r0, #0
  3b3750:	1c2b      	adds	r3, r5, #0
  3b3752:	1c20      	adds	r0, r4, #0
  3b3754:	f7ff ff5c 	bl	3b3610 <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEPKcb>
  3b3758:	bd70      	pop	{r4, r5, r6, pc}
