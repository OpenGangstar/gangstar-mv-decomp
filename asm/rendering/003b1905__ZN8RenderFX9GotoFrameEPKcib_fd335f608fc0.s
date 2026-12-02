/* _ZN8RenderFX9GotoFrameEPKcib
 * RenderFX::GotoFrame(char const*, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50152
 * Address: 0x003b1905  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50152
 * Status: analysis listing
 */

003b1904 <_ZN8RenderFX9GotoFrameEPKcib>:
  3b1904:	b570      	push	{r4, r5, r6, lr}
  3b1906:	1c04      	adds	r4, r0, #0
  3b1908:	1c16      	adds	r6, r2, #0
  3b190a:	1c1d      	adds	r5, r3, #0
  3b190c:	f7ff ffb0 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3b1910:	1e01      	subs	r1, r0, #0
  3b1912:	d004      	beq.n	3b191e <_ZN8RenderFX9GotoFrameEPKcib+0x1a>
  3b1914:	1c20      	adds	r0, r4, #0
  3b1916:	1c32      	adds	r2, r6, #0
  3b1918:	1c2b      	adds	r3, r5, #0
  3b191a:	f7ff f877 	bl	3b0a0c <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEib>
  3b191e:	bd70      	pop	{r4, r5, r6, pc}
