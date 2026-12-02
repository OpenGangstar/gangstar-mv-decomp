/* _ZN8RenderFX17SetColorTransformEPKcjj
 * RenderFX::SetColorTransform(char const*, unsigned int, unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50941
 * Address: 0x003b2275  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50941
 * Status: analysis listing
 */

003b2274 <_ZN8RenderFX17SetColorTransformEPKcjj>:
  3b2274:	b570      	push	{r4, r5, r6, lr}
  3b2276:	1c16      	adds	r6, r2, #0
  3b2278:	1c1d      	adds	r5, r3, #0
  3b227a:	1c04      	adds	r4, r0, #0
  3b227c:	f7ff faf8 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3b2280:	1c32      	adds	r2, r6, #0
  3b2282:	1c01      	adds	r1, r0, #0
  3b2284:	1c2b      	adds	r3, r5, #0
  3b2286:	1c20      	adds	r0, r4, #0
  3b2288:	f7ff ff34 	bl	3b20f4 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj>
  3b228c:	bd70      	pop	{r4, r5, r6, pc}
