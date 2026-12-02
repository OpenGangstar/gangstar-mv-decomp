/* _ZN8RenderFX11SetViewportEiiii
 * RenderFX::SetViewport(int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58110
 * Address: 0x003b1ed5  Size: 0x46
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58110
 * Status: analysis listing
 */

003b1ed4 <_ZN8RenderFX11SetViewportEiiii>:
  3b1ed4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b1ed6:	b083      	sub	sp, #12
  3b1ed8:	6b80      	ldr	r0, [r0, #56]
  3b1eda:	1c0e      	adds	r6, r1, #0
  3b1edc:	1c15      	adds	r5, r2, #0
  3b1ede:	1c1f      	adds	r7, r3, #0
  3b1ee0:	f7d6 f96c 	bl	3881bc <_ZN7gameswf6player8get_rootEv>
  3b1ee4:	1e04      	subs	r4, r0, #0
  3b1ee6:	d00f      	beq.n	3b1f08 <_ZN8RenderFX11SetViewportEiiii+0x34>
  3b1ee8:	1c20      	adds	r0, r4, #0
  3b1eea:	f7c9 f99d 	bl	37b228 <_ZNK7gameswf11ref_counted7add_refEv>
  3b1eee:	9b08      	ldr	r3, [sp, #32]
  3b1ef0:	1c20      	adds	r0, r4, #0
  3b1ef2:	1c31      	adds	r1, r6, #0
  3b1ef4:	9300      	str	r3, [sp, #0]
  3b1ef6:	1c2a      	adds	r2, r5, #0
  3b1ef8:	1c3b      	adds	r3, r7, #0
  3b1efa:	f7dc f82b 	bl	38df54 <_ZN7gameswf4root20set_display_viewportEiiii>
  3b1efe:	1c20      	adds	r0, r4, #0
  3b1f00:	f7c9 fb7e 	bl	37b600 <_ZN7gameswf11ref_counted8drop_refEv>
  3b1f04:	b003      	add	sp, #12
  3b1f06:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b1f08:	9b08      	ldr	r3, [sp, #32]
  3b1f0a:	2000      	movs	r0, #0
  3b1f0c:	1c31      	adds	r1, r6, #0
  3b1f0e:	9300      	str	r3, [sp, #0]
  3b1f10:	1c2a      	adds	r2, r5, #0
  3b1f12:	1c3b      	adds	r3, r7, #0
  3b1f14:	f7dc f81e 	bl	38df54 <_ZN7gameswf4root20set_display_viewportEiiii>
  3b1f18:	e7f4      	b.n	3b1f04 <_ZN8RenderFX11SetViewportEiiii+0x30>
