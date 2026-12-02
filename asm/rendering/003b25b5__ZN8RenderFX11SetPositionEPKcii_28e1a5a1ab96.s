/* _ZN8RenderFX11SetPositionEPKcii
 * RenderFX::SetPosition(char const*, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48652
 * Address: 0x003b25b5  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48652
 * Status: analysis listing
 */

003b25b4 <_ZN8RenderFX11SetPositionEPKcii>:
  3b25b4:	b570      	push	{r4, r5, r6, lr}
  3b25b6:	1c16      	adds	r6, r2, #0
  3b25b8:	1c1d      	adds	r5, r3, #0
  3b25ba:	1c04      	adds	r4, r0, #0
  3b25bc:	f7ff f958 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3b25c0:	1c32      	adds	r2, r6, #0
  3b25c2:	1c01      	adds	r1, r0, #0
  3b25c4:	1c2b      	adds	r3, r5, #0
  3b25c6:	1c20      	adds	r0, r4, #0
  3b25c8:	f7ff ff48 	bl	3b245c <_ZN8RenderFX11SetPositionEPN7gameswf9characterEii>
  3b25cc:	bd70      	pop	{r4, r5, r6, pc}
