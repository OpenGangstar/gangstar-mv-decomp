/* _ZN8RenderFX13CreateContextERNS_24InitializationParametersE
 * RenderFX::CreateContext(RenderFX::InitializationParameters&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52494
 * Address: 0x003b1bb1  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52494
 * Status: analysis listing
 */

003b1bb0 <_ZN8RenderFX13CreateContextERNS_24InitializationParametersE>:
  3b1bb0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b1bb2:	1c04      	adds	r4, r0, #0
  3b1bb4:	b083      	sub	sp, #12
  3b1bb6:	2100      	movs	r1, #0
  3b1bb8:	202c      	movs	r0, #44
  3b1bba:	f7c5 fe89 	bl	3778d0 <_ZnwjN3swf7MemHintE>
  3b1bbe:	1c05      	adds	r5, r0, #0
  3b1bc0:	f7d6 f830 	bl	387c24 <_ZN7gameswf14player_contextC1Ev>
  3b1bc4:	2100      	movs	r1, #0
  3b1bc6:	2018      	movs	r0, #24
  3b1bc8:	f7c5 fe82 	bl	3778d0 <_ZnwjN3swf7MemHintE>
  3b1bcc:	1c07      	adds	r7, r0, #0
  3b1bce:	6a20      	ldr	r0, [r4, #32]
  3b1bd0:	6922      	ldr	r2, [r4, #16]
  3b1bd2:	7f23      	ldrb	r3, [r4, #28]
  3b1bd4:	68e1      	ldr	r1, [r4, #12]
  3b1bd6:	9000      	str	r0, [sp, #0]
  3b1bd8:	1c38      	adds	r0, r7, #0
  3b1bda:	f01c f983 	bl	3cdee4 <_ZN7gameswf14glyph_providerC1Eiibf>
  3b1bde:	60ef      	str	r7, [r5, #12]
  3b1be0:	2100      	movs	r1, #0
  3b1be2:	2010      	movs	r0, #16
  3b1be4:	f7c5 fe74 	bl	3778d0 <_ZnwjN3swf7MemHintE>
  3b1be8:	4e08      	ldr	r6, [pc, #32]	(3b1c0c <_ZN8RenderFX13CreateContextERNS_24InitializationParametersE+0x5c>)
  3b1bea:	7f23      	ldrb	r3, [r4, #28]
  3b1bec:	6961      	ldr	r1, [r4, #20]
  3b1bee:	69a2      	ldr	r2, [r4, #24]
  3b1bf0:	1c07      	adds	r7, r0, #0
  3b1bf2:	f7ff ffbb 	bl	3b1b6c <_ZN7gameswf21bitmap_glyph_providerC2Eiib>
  3b1bf6:	4b06      	ldr	r3, [pc, #24]	(3b1c10 <_ZN8RenderFX13CreateContextERNS_24InitializationParametersE+0x60>)
  3b1bf8:	447e      	add	r6, pc
  3b1bfa:	b003      	add	sp, #12
  3b1bfc:	58f3      	ldr	r3, [r6, r3]
  3b1bfe:	1c28      	adds	r0, r5, #0
  3b1c00:	3308      	adds	r3, #8
  3b1c02:	603b      	str	r3, [r7, #0]
  3b1c04:	612f      	str	r7, [r5, #16]
  3b1c06:	6823      	ldr	r3, [r4, #0]
  3b1c08:	62ab      	str	r3, [r5, #40]
  3b1c0a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b1c0c:	002c1f8c 	.word	0x002c1f8c
  3b1c10:	00001b54 	.word	0x00001b54
