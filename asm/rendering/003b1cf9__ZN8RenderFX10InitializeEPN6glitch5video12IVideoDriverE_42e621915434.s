/* _ZN8RenderFX10InitializeEPN6glitch5video12IVideoDriverE
 * RenderFX::Initialize(glitch::video::IVideoDriver*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59846
 * Address: 0x003b1cf9  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59846
 * Status: analysis listing
 */

003b1cf8 <_ZN8RenderFX10InitializeEPN6glitch5video12IVideoDriverE>:
  3b1cf8:	b510      	push	{r4, lr}
  3b1cfa:	4b0d      	ldr	r3, [pc, #52]	(3b1d30 <_ZN8RenderFX10InitializeEPN6glitch5video12IVideoDriverE+0x38>)
  3b1cfc:	1c04      	adds	r4, r0, #0
  3b1cfe:	480d      	ldr	r0, [pc, #52]	(3b1d34 <_ZN8RenderFX10InitializeEPN6glitch5video12IVideoDriverE+0x3c>)
  3b1d00:	447b      	add	r3, pc
  3b1d02:	b08a      	sub	sp, #40
  3b1d04:	1818      	adds	r0, r3, r0
  3b1d06:	f7cd fe8d 	bl	37fa24 <_ZN7gameswf7log_msgEPKcz>
  3b1d0a:	a801      	add	r0, sp, #4
  3b1d0c:	2300      	movs	r3, #0
  3b1d0e:	6043      	str	r3, [r0, #4]
  3b1d10:	6083      	str	r3, [r0, #8]
  3b1d12:	60c3      	str	r3, [r0, #12]
  3b1d14:	6103      	str	r3, [r0, #16]
  3b1d16:	6143      	str	r3, [r0, #20]
  3b1d18:	6183      	str	r3, [r0, #24]
  3b1d1a:	2301      	movs	r3, #1
  3b1d1c:	7703      	strb	r3, [r0, #28]
  3b1d1e:	23fe      	movs	r3, #254
  3b1d20:	059b      	lsls	r3, r3, #22
  3b1d22:	6203      	str	r3, [r0, #32]
  3b1d24:	9401      	str	r4, [sp, #4]
  3b1d26:	f7ff ff9b 	bl	3b1c60 <_ZN8RenderFX10InitializeERNS_24InitializationParametersE>
  3b1d2a:	b00a      	add	sp, #40
  3b1d2c:	bd10      	pop	{r4, pc}
  3b1d2e:	46c0      	nop			(mov r8, r8)
  3b1d30:	002c1e84 	.word	0x002c1e84
  3b1d34:	fff54540 	.word	0xfff54540
