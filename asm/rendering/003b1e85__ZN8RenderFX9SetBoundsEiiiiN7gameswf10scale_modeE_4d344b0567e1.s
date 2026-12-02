/* _ZN8RenderFX9SetBoundsEiiiiN7gameswf10scale_modeE
 * RenderFX::SetBounds(int, int, int, int, gameswf::scale_mode)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53302
 * Address: 0x003b1e85  Size: 0x4e
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53302
 * Status: analysis listing
 */

003b1e84 <_ZN8RenderFX9SetBoundsEiiiiN7gameswf10scale_modeE>:
  3b1e84:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b1e86:	b083      	sub	sp, #12
  3b1e88:	6b80      	ldr	r0, [r0, #56]
  3b1e8a:	1c0e      	adds	r6, r1, #0
  3b1e8c:	1c15      	adds	r5, r2, #0
  3b1e8e:	1c1f      	adds	r7, r3, #0
  3b1e90:	f7d6 f994 	bl	3881bc <_ZN7gameswf6player8get_rootEv>
  3b1e94:	1e04      	subs	r4, r0, #0
  3b1e96:	d011      	beq.n	3b1ebc <_ZN8RenderFX9SetBoundsEiiiiN7gameswf10scale_modeE+0x38>
  3b1e98:	1c20      	adds	r0, r4, #0
  3b1e9a:	f7c9 f9c5 	bl	37b228 <_ZNK7gameswf11ref_counted7add_refEv>
  3b1e9e:	9b08      	ldr	r3, [sp, #32]
  3b1ea0:	1c20      	adds	r0, r4, #0
  3b1ea2:	1c31      	adds	r1, r6, #0
  3b1ea4:	9300      	str	r3, [sp, #0]
  3b1ea6:	9b09      	ldr	r3, [sp, #36]
  3b1ea8:	1c2a      	adds	r2, r5, #0
  3b1eaa:	9301      	str	r3, [sp, #4]
  3b1eac:	1c3b      	adds	r3, r7, #0
  3b1eae:	f7db fdc9 	bl	38da44 <_ZN7gameswf4root18set_display_boundsEiiiiNS_10scale_modeE>
  3b1eb2:	1c20      	adds	r0, r4, #0
  3b1eb4:	f7c9 fba4 	bl	37b600 <_ZN7gameswf11ref_counted8drop_refEv>
  3b1eb8:	b003      	add	sp, #12
  3b1eba:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b1ebc:	9b08      	ldr	r3, [sp, #32]
  3b1ebe:	2000      	movs	r0, #0
  3b1ec0:	1c31      	adds	r1, r6, #0
  3b1ec2:	9300      	str	r3, [sp, #0]
  3b1ec4:	9b09      	ldr	r3, [sp, #36]
  3b1ec6:	1c2a      	adds	r2, r5, #0
  3b1ec8:	9301      	str	r3, [sp, #4]
  3b1eca:	1c3b      	adds	r3, r7, #0
  3b1ecc:	f7db fdba 	bl	38da44 <_ZN7gameswf4root18set_display_boundsEiiiiNS_10scale_modeE>
  3b1ed0:	e7f2      	b.n	3b1eb8 <_ZN8RenderFX9SetBoundsEiiiiN7gameswf10scale_modeE+0x34>
