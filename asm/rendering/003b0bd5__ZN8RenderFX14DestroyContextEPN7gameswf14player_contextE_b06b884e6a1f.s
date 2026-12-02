/* _ZN8RenderFX14DestroyContextEPN7gameswf14player_contextE
 * RenderFX::DestroyContext(gameswf::player_context*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61362
 * Address: 0x003b0bd5  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61362
 * Status: analysis listing
 */

003b0bd4 <_ZN8RenderFX14DestroyContextEPN7gameswf14player_contextE>:
  3b0bd4:	b510      	push	{r4, lr}
  3b0bd6:	2800      	cmp	r0, #0
  3b0bd8:	d001      	beq.n	3b0bde <_ZN8RenderFX14DestroyContextEPN7gameswf14player_contextE+0xa>
  3b0bda:	f7ff ffef 	bl	3b0bbc <_ZN7gameswf8destructINS_14player_contextEEEvPKT_>
  3b0bde:	bd10      	pop	{r4, pc}
