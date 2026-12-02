/* _ZN12DP_Targeting4drawEPN6glitch5video12IVideoDriverE
 * DP_Targeting::draw(glitch::video::IVideoDriver*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47118
 * Address: 0x0037201d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:DP_Targeting; source-marker subsystem differs:core
 * Source file candidate: DebugConsole.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47118
 * Status: analysis listing
 */

0037201c <_ZN12DP_Targeting4drawEPN6glitch5video12IVideoDriverE>:
  37201c:	b510      	push	{r4, lr}
  37201e:	4b06      	ldr	r3, [pc, #24]	(372038 <_ZN12DP_Targeting4drawEPN6glitch5video12IVideoDriverE+0x1c>)
  372020:	7d02      	ldrb	r2, [r0, #20]
  372022:	447b      	add	r3, pc
  372024:	2a00      	cmp	r2, #0
  372026:	d006      	beq.n	372036 <_ZN12DP_Targeting4drawEPN6glitch5video12IVideoDriverE+0x1a>
  372028:	4a04      	ldr	r2, [pc, #16]	(37203c <_ZN12DP_Targeting4drawEPN6glitch5video12IVideoDriverE+0x20>)
  37202a:	589b      	ldr	r3, [r3, r2]
  37202c:	681a      	ldr	r2, [r3, #0]
  37202e:	2390      	movs	r3, #144
  372030:	58d0      	ldr	r0, [r2, r3]
  372032:	f74b fa85 	bl	2bd540 <_ZN9HudScreen5debugEPN6glitch5video12IVideoDriverE>
  372036:	bd10      	pop	{r4, pc}
  372038:	00301b62 	.word	0x00301b62
  37203c:	000034a4 	.word	0x000034a4
