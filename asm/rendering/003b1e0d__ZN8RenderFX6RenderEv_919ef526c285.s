/* _ZN8RenderFX6RenderEv
 * RenderFX::Render()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63981
 * Address: 0x003b1e0d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63981
 * Status: analysis listing
 */

003b1e0c <_ZN8RenderFX6RenderEv>:
  3b1e0c:	b510      	push	{r4, lr}
  3b1e0e:	6b80      	ldr	r0, [r0, #56]
  3b1e10:	f7d6 f9d4 	bl	3881bc <_ZN7gameswf6player8get_rootEv>
  3b1e14:	1e04      	subs	r4, r0, #0
  3b1e16:	d009      	beq.n	3b1e2c <_ZN8RenderFX6RenderEv+0x20>
  3b1e18:	1c20      	adds	r0, r4, #0
  3b1e1a:	f7c9 fa05 	bl	37b228 <_ZNK7gameswf11ref_counted7add_refEv>
  3b1e1e:	1c20      	adds	r0, r4, #0
  3b1e20:	f7db fde6 	bl	38d9f0 <_ZN7gameswf4root7displayEv>
  3b1e24:	1c20      	adds	r0, r4, #0
  3b1e26:	f7c9 fbeb 	bl	37b600 <_ZN7gameswf11ref_counted8drop_refEv>
  3b1e2a:	bd10      	pop	{r4, pc}
  3b1e2c:	2000      	movs	r0, #0
  3b1e2e:	f7db fddf 	bl	38d9f0 <_ZN7gameswf4root7displayEv>
  3b1e32:	e7fa      	b.n	3b1e2a <_ZN8RenderFX6RenderEv+0x1e>
