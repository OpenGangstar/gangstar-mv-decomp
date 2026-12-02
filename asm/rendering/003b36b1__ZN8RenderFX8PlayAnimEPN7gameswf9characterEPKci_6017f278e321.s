/* _ZN8RenderFX8PlayAnimEPN7gameswf9characterEPKci
 * RenderFX::PlayAnim(gameswf::character*, char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70497
 * Address: 0x003b36b1  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70497
 * Status: analysis listing
 */

003b36b0 <_ZN8RenderFX8PlayAnimEPN7gameswf9characterEPKci>:
  3b36b0:	b510      	push	{r4, lr}
  3b36b2:	2301      	movs	r3, #1
  3b36b4:	f7ff ffac 	bl	3b3610 <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEPKcb>
  3b36b8:	bd10      	pop	{r4, pc}
