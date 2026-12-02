/* _ZN8RenderFX7SetTextEPKcS1_b
 * RenderFX::SetText(char const*, char const*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46271
 * Address: 0x003b19d9  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46271
 * Status: analysis listing
 */

003b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>:
  3b19d8:	b570      	push	{r4, r5, r6, lr}
  3b19da:	1c16      	adds	r6, r2, #0
  3b19dc:	1c1d      	adds	r5, r3, #0
  3b19de:	1c04      	adds	r4, r0, #0
  3b19e0:	f7ff ff46 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3b19e4:	1c32      	adds	r2, r6, #0
  3b19e6:	1c01      	adds	r1, r0, #0
  3b19e8:	1c2b      	adds	r3, r5, #0
  3b19ea:	1c20      	adds	r0, r4, #0
  3b19ec:	f7ff ffba 	bl	3b1964 <_ZN8RenderFX7SetTextEPN7gameswf9characterEPKcb>
  3b19f0:	bd70      	pop	{r4, r5, r6, pc}
