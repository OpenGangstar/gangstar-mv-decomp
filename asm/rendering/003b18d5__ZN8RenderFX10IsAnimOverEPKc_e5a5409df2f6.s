/* _ZN8RenderFX10IsAnimOverEPKc
 * RenderFX::IsAnimOver(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59128
 * Address: 0x003b18d5  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59128
 * Status: analysis listing
 */

003b18d4 <_ZN8RenderFX10IsAnimOverEPKc>:
  3b18d4:	b510      	push	{r4, lr}
  3b18d6:	1c04      	adds	r4, r0, #0
  3b18d8:	f7ff ffca 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3b18dc:	1c01      	adds	r1, r0, #0
  3b18de:	2000      	movs	r0, #0
  3b18e0:	2900      	cmp	r1, #0
  3b18e2:	d002      	beq.n	3b18ea <_ZN8RenderFX10IsAnimOverEPKc+0x16>
  3b18e4:	1c20      	adds	r0, r4, #0
  3b18e6:	f7ff f8c3 	bl	3b0a70 <_ZN8RenderFX10IsAnimOverEPN7gameswf9characterE>
  3b18ea:	bd10      	pop	{r4, pc}
