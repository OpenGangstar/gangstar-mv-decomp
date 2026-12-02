/* _ZN8RenderFX9SetCursorEPKci
 * RenderFX::SetCursor(char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61393
 * Address: 0x003b1949  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61393
 * Status: analysis listing
 */

003b1948 <_ZN8RenderFX9SetCursorEPKci>:
  3b1948:	b570      	push	{r4, r5, r6, lr}
  3b194a:	1c15      	adds	r5, r2, #0
  3b194c:	1c04      	adds	r4, r0, #0
  3b194e:	f7ff ff8f 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3b1952:	1c01      	adds	r1, r0, #0
  3b1954:	00a8      	lsls	r0, r5, #2
  3b1956:	1940      	adds	r0, r0, r5
  3b1958:	00c0      	lsls	r0, r0, #3
  3b195a:	3070      	adds	r0, #112
  3b195c:	1820      	adds	r0, r4, r0
  3b195e:	f7db fb07 	bl	38cf70 <_ZN7gameswf9smart_ptrINS_9characterEE7set_refEPS1_>
  3b1962:	bd70      	pop	{r4, r5, r6, pc}
