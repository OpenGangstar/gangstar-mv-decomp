/* _ZN8RenderFX10SetEnabledEPKcb
 * RenderFX::SetEnabled(char const*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48558
 * Address: 0x003b3729  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48558
 * Status: analysis listing
 */

003b3728 <_ZN8RenderFX10SetEnabledEPKcb>:
  3b3728:	b570      	push	{r4, r5, r6, lr}
  3b372a:	1c15      	adds	r5, r2, #0
  3b372c:	1c04      	adds	r4, r0, #0
  3b372e:	f7fe f89f 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3b3732:	1c2a      	adds	r2, r5, #0
  3b3734:	1c01      	adds	r1, r0, #0
  3b3736:	1c20      	adds	r0, r4, #0
  3b3738:	f7ff ffc0 	bl	3b36bc <_ZN8RenderFX10SetEnabledEPN7gameswf9characterEb>
  3b373c:	bd70      	pop	{r4, r5, r6, pc}
