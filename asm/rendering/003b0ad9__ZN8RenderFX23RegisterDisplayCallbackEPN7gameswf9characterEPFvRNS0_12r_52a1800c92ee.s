/* _ZN8RenderFX23RegisterDisplayCallbackEPN7gameswf9characterEPFvRNS0_12render_stateEPvES5_
 * RenderFX::RegisterDisplayCallback(gameswf::character*, void (*)(gameswf::render_state&, void*), void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60579
 * Address: 0x003b0ad9  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60579
 * Status: analysis listing
 */

003b0ad8 <_ZN8RenderFX23RegisterDisplayCallbackEPN7gameswf9characterEPFvRNS0_12render_stateEPvES5_>:
  3b0ad8:	b510      	push	{r4, lr}
  3b0ada:	2000      	movs	r0, #0
  3b0adc:	2900      	cmp	r1, #0
  3b0ade:	d008      	beq.n	3b0af2 <_ZN8RenderFX23RegisterDisplayCallbackEPN7gameswf9characterEPFvRNS0_12render_stateEPvES5_+0x1a>
  3b0ae0:	680c      	ldr	r4, [r1, #0]
  3b0ae2:	20aa      	movs	r0, #170
  3b0ae4:	0040      	lsls	r0, r0, #1
  3b0ae6:	5824      	ldr	r4, [r4, r0]
  3b0ae8:	1c08      	adds	r0, r1, #0
  3b0aea:	1c11      	adds	r1, r2, #0
  3b0aec:	1c1a      	adds	r2, r3, #0
  3b0aee:	47a0      	blx	r4
  3b0af0:	2001      	movs	r0, #1
  3b0af2:	bd10      	pop	{r4, pc}
