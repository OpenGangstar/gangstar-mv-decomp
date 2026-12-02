/* _ZN8RenderFX9PreRenderEv
 * RenderFX::PreRender()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56410
 * Address: 0x003b1f1d  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56410
 * Status: analysis listing
 */

003b1f1c <_ZN8RenderFX9PreRenderEv>:
  3b1f1c:	b570      	push	{r4, r5, r6, lr}
  3b1f1e:	4d0d      	ldr	r5, [pc, #52]	(3b1f54 <_ZN8RenderFX9PreRenderEv+0x38>)
  3b1f20:	6b80      	ldr	r0, [r0, #56]
  3b1f22:	447d      	add	r5, pc
  3b1f24:	f7d6 f94a 	bl	3881bc <_ZN7gameswf6player8get_rootEv>
  3b1f28:	1e04      	subs	r4, r0, #0
  3b1f2a:	d002      	beq.n	3b1f32 <_ZN8RenderFX9PreRenderEv+0x16>
  3b1f2c:	1c20      	adds	r0, r4, #0
  3b1f2e:	f7c9 f97b 	bl	37b228 <_ZNK7gameswf11ref_counted7add_refEv>
  3b1f32:	4b09      	ldr	r3, [pc, #36]	(3b1f58 <_ZN8RenderFX9PreRenderEv+0x3c>)
  3b1f34:	58eb      	ldr	r3, [r5, r3]
  3b1f36:	6818      	ldr	r0, [r3, #0]
  3b1f38:	2800      	cmp	r0, #0
  3b1f3a:	d008      	beq.n	3b1f4e <_ZN8RenderFX9PreRenderEv+0x32>
  3b1f3c:	1c21      	adds	r1, r4, #0
  3b1f3e:	f7c8 fdf5 	bl	37ab2c <_ZN7gameswf13filter_engine3runEPNS_4rootE>
  3b1f42:	2c00      	cmp	r4, #0
  3b1f44:	d002      	beq.n	3b1f4c <_ZN8RenderFX9PreRenderEv+0x30>
  3b1f46:	1c20      	adds	r0, r4, #0
  3b1f48:	f7c9 fb5a 	bl	37b600 <_ZN7gameswf11ref_counted8drop_refEv>
  3b1f4c:	bd70      	pop	{r4, r5, r6, pc}
  3b1f4e:	2c00      	cmp	r4, #0
  3b1f50:	d1f9      	bne.n	3b1f46 <_ZN8RenderFX9PreRenderEv+0x2a>
  3b1f52:	e7fb      	b.n	3b1f4c <_ZN8RenderFX9PreRenderEv+0x30>
  3b1f54:	002c1c62 	.word	0x002c1c62
  3b1f58:	000027b4 	.word	0x000027b4
