/* _ZN8RenderFX8SetFocusEPKci
 * RenderFX::SetFocus(char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59070
 * Address: 0x003b3cdd  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59070
 * Status: analysis listing
 */

003b3cdc <_ZN8RenderFX8SetFocusEPKci>:
  3b3cdc:	b570      	push	{r4, r5, r6, lr}
  3b3cde:	1c15      	adds	r5, r2, #0
  3b3ce0:	1c04      	adds	r4, r0, #0
  3b3ce2:	f7fd fdc5 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3b3ce6:	1c2a      	adds	r2, r5, #0
  3b3ce8:	1c01      	adds	r1, r0, #0
  3b3cea:	1c20      	adds	r0, r4, #0
  3b3cec:	f7ff ff16 	bl	3b3b1c <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi>
  3b3cf0:	bd70      	pop	{r4, r5, r6, pc}
