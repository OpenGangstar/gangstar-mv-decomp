/* _ZN8RenderFX7GetTextEPKc
 * RenderFX::GetText(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63748
 * Address: 0x003b1921  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63748
 * Status: analysis listing
 */

003b1920 <_ZN8RenderFX7GetTextEPKc>:
  3b1920:	b510      	push	{r4, lr}
  3b1922:	1c04      	adds	r4, r0, #0
  3b1924:	f7ff ffa4 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3b1928:	1c01      	adds	r1, r0, #0
  3b192a:	1c20      	adds	r0, r4, #0
  3b192c:	f7ff f854 	bl	3b09d8 <_ZN8RenderFX7GetTextEPN7gameswf9characterE>
  3b1930:	bd10      	pop	{r4, pc}
