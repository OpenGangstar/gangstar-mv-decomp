/* _ZN8RenderFX12BeginDisplayEv
 * RenderFX::BeginDisplay()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70800
 * Address: 0x003b1e5d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70800
 * Status: analysis listing
 */

003b1e5c <_ZN8RenderFX12BeginDisplayEv>:
  3b1e5c:	b510      	push	{r4, lr}
  3b1e5e:	6b80      	ldr	r0, [r0, #56]
  3b1e60:	f7d6 f9ac 	bl	3881bc <_ZN7gameswf6player8get_rootEv>
  3b1e64:	1e04      	subs	r4, r0, #0
  3b1e66:	d009      	beq.n	3b1e7c <_ZN8RenderFX12BeginDisplayEv+0x20>
  3b1e68:	1c20      	adds	r0, r4, #0
  3b1e6a:	f7c9 f9dd 	bl	37b228 <_ZNK7gameswf11ref_counted7add_refEv>
  3b1e6e:	1c20      	adds	r0, r4, #0
  3b1e70:	f7db fc6a 	bl	38d748 <_ZN7gameswf4root13begin_displayEv>
  3b1e74:	1c20      	adds	r0, r4, #0
  3b1e76:	f7c9 fbc3 	bl	37b600 <_ZN7gameswf11ref_counted8drop_refEv>
  3b1e7a:	bd10      	pop	{r4, pc}
  3b1e7c:	2000      	movs	r0, #0
  3b1e7e:	f7db fc63 	bl	38d748 <_ZN7gameswf4root13begin_displayEv>
  3b1e82:	e7fa      	b.n	3b1e7a <_ZN8RenderFX12BeginDisplayEv+0x1e>
