/* _ZN8RenderFX14SetColorFilterEPKcij
 * RenderFX::SetColorFilter(char const*, int, unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60782
 * Address: 0x003b20d9  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60782
 * Status: analysis listing
 */

003b20d8 <_ZN8RenderFX14SetColorFilterEPKcij>:
  3b20d8:	b570      	push	{r4, r5, r6, lr}
  3b20da:	1c16      	adds	r6, r2, #0
  3b20dc:	1c1d      	adds	r5, r3, #0
  3b20de:	1c04      	adds	r4, r0, #0
  3b20e0:	f7ff fbc6 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3b20e4:	1c32      	adds	r2, r6, #0
  3b20e6:	1c01      	adds	r1, r0, #0
  3b20e8:	1c2b      	adds	r3, r5, #0
  3b20ea:	1c20      	adds	r0, r4, #0
  3b20ec:	f7ff ff8e 	bl	3b200c <_ZN8RenderFX14SetColorFilterEPN7gameswf9characterEij>
  3b20f0:	bd70      	pop	{r4, r5, r6, pc}
