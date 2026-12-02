/* _ZN8RenderFX8FinalizeEv
 * RenderFX::Finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47002
 * Address: 0x003b1c15  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47002
 * Status: analysis listing
 */

003b1c14 <_ZN8RenderFX8FinalizeEv>:
  3b1c14:	b570      	push	{r4, r5, r6, lr}
  3b1c16:	4c0f      	ldr	r4, [pc, #60]	(3b1c54 <_ZN8RenderFX8FinalizeEv+0x40>)
  3b1c18:	4b0f      	ldr	r3, [pc, #60]	(3b1c58 <_ZN8RenderFX8FinalizeEv+0x44>)
  3b1c1a:	2600      	movs	r6, #0
  3b1c1c:	447c      	add	r4, pc
  3b1c1e:	58e5      	ldr	r5, [r4, r3]
  3b1c20:	6828      	ldr	r0, [r5, #0]
  3b1c22:	f7fe ffd7 	bl	3b0bd4 <_ZN8RenderFX14DestroyContextEPN7gameswf14player_contextE>
  3b1c26:	4b0d      	ldr	r3, [pc, #52]	(3b1c5c <_ZN8RenderFX8FinalizeEv+0x48>)
  3b1c28:	602e      	str	r6, [r5, #0]
  3b1c2a:	58e4      	ldr	r4, [r4, r3]
  3b1c2c:	6820      	ldr	r0, [r4, #0]
  3b1c2e:	2800      	cmp	r0, #0
  3b1c30:	d002      	beq.n	3b1c38 <_ZN8RenderFX8FinalizeEv+0x24>
  3b1c32:	f7fe ffd5 	bl	3b0be0 <_ZN7gameswf8destructINS_14render_handlerEEEvPKT_>
  3b1c36:	6026      	str	r6, [r4, #0]
  3b1c38:	f7cf fd66 	bl	381708 <_ZN7gameswf18clears_tag_loadersEv>
  3b1c3c:	f7d6 fbea 	bl	388414 <_ZN7gameswf17clear_shared_libsEv>
  3b1c40:	f00c f88c 	bl	3bdd5c <_ZN7gameswf21clear_standard_fnamesEv>
  3b1c44:	f7d6 fe96 	bl	388974 <_ZN7gameswf25clear_standard_method_mapEv>
  3b1c48:	f7d6 fc78 	bl	38853c <_ZN7gameswf27clear_standard_property_mapEv>
  3b1c4c:	f016 f8e6 	bl	3c7e1c <_ZN7gameswf12clear_disasmEv>
  3b1c50:	bd70      	pop	{r4, r5, r6, pc}
  3b1c52:	46c0      	nop			(mov r8, r8)
  3b1c54:	002c1f68 	.word	0x002c1f68
  3b1c58:	000034b0 	.word	0x000034b0
  3b1c5c:	000029f0 	.word	0x000029f0
