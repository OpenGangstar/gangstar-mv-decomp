/* _ZN8RenderFX10InitializeERNS_24InitializationParametersE
 * RenderFX::Initialize(RenderFX::InitializationParameters&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46976
 * Address: 0x003b1c61  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46976
 * Status: analysis listing
 */

003b1c60 <_ZN8RenderFX10InitializeERNS_24InitializationParametersE>:
  3b1c60:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  3b1c62:	4c1e      	ldr	r4, [pc, #120]	(3b1cdc <_ZN8RenderFX10InitializeERNS_24InitializationParametersE+0x7c>)
  3b1c64:	4d1e      	ldr	r5, [pc, #120]	(3b1ce0 <_ZN8RenderFX10InitializeERNS_24InitializationParametersE+0x80>)
  3b1c66:	1c06      	adds	r6, r0, #0
  3b1c68:	447c      	add	r4, pc
  3b1c6a:	5963      	ldr	r3, [r4, r5]
  3b1c6c:	681b      	ldr	r3, [r3, #0]
  3b1c6e:	2b00      	cmp	r3, #0
  3b1c70:	d000      	beq.n	3b1c74 <_ZN8RenderFX10InitializeERNS_24InitializationParametersE+0x14>
  3b1c72:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3b1c74:	481b      	ldr	r0, [pc, #108]	(3b1ce4 <_ZN8RenderFX10InitializeERNS_24InitializationParametersE+0x84>)
  3b1c76:	1820      	adds	r0, r4, r0
  3b1c78:	f7d5 fca8 	bl	3875cc <_ZN7gameswf29register_file_opener_callbackEPFPNS_7tu_fileEPKcE>
  3b1c7c:	481a      	ldr	r0, [pc, #104]	(3b1ce8 <_ZN8RenderFX10InitializeERNS_24InitializationParametersE+0x88>)
  3b1c7e:	1820      	adds	r0, r4, r0
  3b1c80:	f7d5 fcea 	bl	387658 <_ZN7gameswf27register_fscommand_callbackEPFvPNS_9characterEPKcS3_E>
  3b1c84:	f7c9 fa6e 	bl	37b164 <_ZN7gameswf17get_verbose_parseEv>
  3b1c88:	2800      	cmp	r0, #0
  3b1c8a:	d121      	bne.n	3b1cd0 <_ZN8RenderFX10InitializeERNS_24InitializationParametersE+0x70>
  3b1c8c:	4817      	ldr	r0, [pc, #92]	(3b1cec <_ZN8RenderFX10InitializeERNS_24InitializationParametersE+0x8c>)
  3b1c8e:	1820      	adds	r0, r4, r0
  3b1c90:	f7d5 fce2 	bl	387658 <_ZN7gameswf27register_fscommand_callbackEPFvPNS_9characterEPKcS3_E>
  3b1c94:	6830      	ldr	r0, [r6, #0]
  3b1c96:	f020 f83f 	bl	3d1d18 <_ZN7gameswf30create_render_handler_irrlichtEPv>
  3b1c9a:	4b15      	ldr	r3, [pc, #84]	(3b1cf0 <_ZN8RenderFX10InitializeERNS_24InitializationParametersE+0x90>)
  3b1c9c:	1c07      	adds	r7, r0, #0
  3b1c9e:	58e3      	ldr	r3, [r4, r3]
  3b1ca0:	6018      	str	r0, [r3, #0]
  3b1ca2:	6802      	ldr	r2, [r0, #0]
  3b1ca4:	23a0      	movs	r3, #160
  3b1ca6:	58d3      	ldr	r3, [r2, r3]
  3b1ca8:	4798      	blx	r3
  3b1caa:	683a      	ldr	r2, [r7, #0]
  3b1cac:	2384      	movs	r3, #132
  3b1cae:	1c38      	adds	r0, r7, #0
  3b1cb0:	58d3      	ldr	r3, [r2, r3]
  3b1cb2:	2101      	movs	r1, #1
  3b1cb4:	4798      	blx	r3
  3b1cb6:	6870      	ldr	r0, [r6, #4]
  3b1cb8:	2800      	cmp	r0, #0
  3b1cba:	d001      	beq.n	3b1cc0 <_ZN8RenderFX10InitializeERNS_24InitializationParametersE+0x60>
  3b1cbc:	f7c9 fadc 	bl	37b278 <_ZN7gameswf32register_texture_loader_callbackEPFPN6glitch5video8ITextureEPKciiE>
  3b1cc0:	f7d7 ff7e 	bl	389bc0 <_ZN7gameswf24standard_method_map_initEv>
  3b1cc4:	1c30      	adds	r0, r6, #0
  3b1cc6:	f7ff ff73 	bl	3b1bb0 <_ZN8RenderFX13CreateContextERNS_24InitializationParametersE>
  3b1cca:	5963      	ldr	r3, [r4, r5]
  3b1ccc:	6018      	str	r0, [r3, #0]
  3b1cce:	e7d0      	b.n	3b1c72 <_ZN8RenderFX10InitializeERNS_24InitializationParametersE+0x12>
  3b1cd0:	4808      	ldr	r0, [pc, #32]	(3b1cf4 <_ZN8RenderFX10InitializeERNS_24InitializationParametersE+0x94>)
  3b1cd2:	1820      	adds	r0, r4, r0
  3b1cd4:	f7cd fe78 	bl	37f9c8 <_ZN7gameswf21register_log_callbackEPFvbPKcE>
  3b1cd8:	e7d8      	b.n	3b1c8c <_ZN8RenderFX10InitializeERNS_24InitializationParametersE+0x2c>
  3b1cda:	46c0      	nop			(mov r8, r8)
  3b1cdc:	002c1f1c 	.word	0x002c1f1c
  3b1ce0:	000034b0 	.word	0x000034b0
  3b1ce4:	ffd3e1b1 	.word	0xffd3e1b1
  3b1ce8:	ffd3cdd9 	.word	0xffd3cdd9
  3b1cec:	ffd40f31 	.word	0xffd40f31
  3b1cf0:	000029f0 	.word	0x000029f0
  3b1cf4:	ffd3d389 	.word	0xffd3d389
