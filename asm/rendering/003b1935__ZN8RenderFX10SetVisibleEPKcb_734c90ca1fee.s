/* _ZN8RenderFX10SetVisibleEPKcb
 * RenderFX::SetVisible(char const*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60667
 * Address: 0x003b1935  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60667
 * Status: analysis listing
 */

003b1934 <_ZN8RenderFX10SetVisibleEPKcb>:
  3b1934:	b510      	push	{r4, lr}
  3b1936:	1c14      	adds	r4, r2, #0
  3b1938:	f7ff ff9a 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3b193c:	2800      	cmp	r0, #0
  3b193e:	d001      	beq.n	3b1944 <_ZN8RenderFX10SetVisibleEPKcb+0x10>
  3b1940:	23ab      	movs	r3, #171
  3b1942:	54c4      	strb	r4, [r0, r3]
  3b1944:	bd10      	pop	{r4, pc}
