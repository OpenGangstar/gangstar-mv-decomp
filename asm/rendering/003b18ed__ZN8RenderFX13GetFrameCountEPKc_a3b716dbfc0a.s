/* _ZN8RenderFX13GetFrameCountEPKc
 * RenderFX::GetFrameCount(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55672
 * Address: 0x003b18ed  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55672
 * Status: analysis listing
 */

003b18ec <_ZN8RenderFX13GetFrameCountEPKc>:
  3b18ec:	b510      	push	{r4, lr}
  3b18ee:	1c04      	adds	r4, r0, #0
  3b18f0:	f7ff ffbe 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3b18f4:	1c01      	adds	r1, r0, #0
  3b18f6:	2000      	movs	r0, #0
  3b18f8:	2900      	cmp	r1, #0
  3b18fa:	d002      	beq.n	3b1902 <_ZN8RenderFX13GetFrameCountEPKc+0x16>
  3b18fc:	1c20      	adds	r0, r4, #0
  3b18fe:	f7ff f8a3 	bl	3b0a48 <_ZN8RenderFX13GetFrameCountEPN7gameswf9characterE>
  3b1902:	bd10      	pop	{r4, pc}
