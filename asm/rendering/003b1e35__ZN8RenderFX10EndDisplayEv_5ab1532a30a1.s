/* _ZN8RenderFX10EndDisplayEv
 * RenderFX::EndDisplay()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58053
 * Address: 0x003b1e35  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58053
 * Status: analysis listing
 */

003b1e34 <_ZN8RenderFX10EndDisplayEv>:
  3b1e34:	b510      	push	{r4, lr}
  3b1e36:	6b80      	ldr	r0, [r0, #56]
  3b1e38:	f7d6 f9c0 	bl	3881bc <_ZN7gameswf6player8get_rootEv>
  3b1e3c:	1e04      	subs	r4, r0, #0
  3b1e3e:	d009      	beq.n	3b1e54 <_ZN8RenderFX10EndDisplayEv+0x20>
  3b1e40:	1c20      	adds	r0, r4, #0
  3b1e42:	f7c9 f9f1 	bl	37b228 <_ZNK7gameswf11ref_counted7add_refEv>
  3b1e46:	1c20      	adds	r0, r4, #0
  3b1e48:	f7da ffa6 	bl	38cd98 <_ZN7gameswf4root11end_displayEv>
  3b1e4c:	1c20      	adds	r0, r4, #0
  3b1e4e:	f7c9 fbd7 	bl	37b600 <_ZN7gameswf11ref_counted8drop_refEv>
  3b1e52:	bd10      	pop	{r4, pc}
  3b1e54:	2000      	movs	r0, #0
  3b1e56:	f7da ff9f 	bl	38cd98 <_ZN7gameswf4root11end_displayEv>
  3b1e5a:	e7fa      	b.n	3b1e52 <_ZN8RenderFX10EndDisplayEv+0x1e>
