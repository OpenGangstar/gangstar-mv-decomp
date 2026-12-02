/* _ZN8RenderFX13PreloadGlyphsEPKcS1_ibbPKN7gameswf6filterE
 * RenderFX::PreloadGlyphs(char const*, char const*, int, bool, bool, gameswf::filter const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50160
 * Address: 0x003b2ea1  Size: 0xb8
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50160
 * Status: analysis listing
 */

003b2ea0 <_ZN8RenderFX13PreloadGlyphsEPKcS1_ibbPKN7gameswf6filterE>:
  3b2ea0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b2ea2:	465f      	mov	r7, fp
  3b2ea4:	4656      	mov	r6, sl
  3b2ea6:	464d      	mov	r5, r9
  3b2ea8:	4644      	mov	r4, r8
  3b2eaa:	b4f0      	push	{r4, r5, r6, r7}
  3b2eac:	b08b      	sub	sp, #44
  3b2eae:	4698      	mov	r8, r3
  3b2eb0:	ab14      	add	r3, sp, #80
  3b2eb2:	781b      	ldrb	r3, [r3, #0]
  3b2eb4:	ac06      	add	r4, sp, #24
  3b2eb6:	4683      	mov	fp, r0
  3b2eb8:	469a      	mov	sl, r3
  3b2eba:	ab15      	add	r3, sp, #84
  3b2ebc:	781b      	ldrb	r3, [r3, #0]
  3b2ebe:	9105      	str	r1, [sp, #20]
  3b2ec0:	9204      	str	r2, [sp, #16]
  3b2ec2:	4699      	mov	r9, r3
  3b2ec4:	2300      	movs	r3, #0
  3b2ec6:	9306      	str	r3, [sp, #24]
  3b2ec8:	6063      	str	r3, [r4, #4]
  3b2eca:	60a3      	str	r3, [r4, #8]
  3b2ecc:	7323      	strb	r3, [r4, #12]
  3b2ece:	af05      	add	r7, sp, #20
  3b2ed0:	e003      	b.n	3b2eda <_ZN8RenderFX13PreloadGlyphsEPKcS1_ibbPKN7gameswf6filterE+0x3a>
  3b2ed2:	6822      	ldr	r2, [r4, #0]
  3b2ed4:	005b      	lsls	r3, r3, #1
  3b2ed6:	529e      	strh	r6, [r3, r2]
  3b2ed8:	6065      	str	r5, [r4, #4]
  3b2eda:	1c38      	adds	r0, r7, #0
  3b2edc:	f7c4 fa96 	bl	37740c <_ZN7gameswf29decode_next_unicode_characterEPPKc>
  3b2ee0:	1e06      	subs	r6, r0, #0
  3b2ee2:	d00b      	beq.n	3b2efc <_ZN8RenderFX13PreloadGlyphsEPKcS1_ibbPKN7gameswf6filterE+0x5c>
  3b2ee4:	6863      	ldr	r3, [r4, #4]
  3b2ee6:	68a2      	ldr	r2, [r4, #8]
  3b2ee8:	1c5d      	adds	r5, r3, #1
  3b2eea:	4295      	cmp	r5, r2
  3b2eec:	ddf1      	ble.n	3b2ed2 <_ZN8RenderFX13PreloadGlyphsEPKcS1_ibbPKN7gameswf6filterE+0x32>
  3b2eee:	1069      	asrs	r1, r5, #1
  3b2ef0:	1949      	adds	r1, r1, r5
  3b2ef2:	1c20      	adds	r0, r4, #0
  3b2ef4:	f7de f808 	bl	390f08 <_ZN7gameswf5arrayItE7reserveEi>
  3b2ef8:	6863      	ldr	r3, [r4, #4]
  3b2efa:	e7ea      	b.n	3b2ed2 <_ZN8RenderFX13PreloadGlyphsEPKcS1_ibbPKN7gameswf6filterE+0x32>
  3b2efc:	6862      	ldr	r2, [r4, #4]
  3b2efe:	2500      	movs	r5, #0
  3b2f00:	2a00      	cmp	r2, #0
  3b2f02:	dd1e      	ble.n	3b2f42 <_ZN8RenderFX13PreloadGlyphsEPKcS1_ibbPKN7gameswf6filterE+0xa2>
  3b2f04:	4643      	mov	r3, r8
  3b2f06:	9300      	str	r3, [sp, #0]
  3b2f08:	4653      	mov	r3, sl
  3b2f0a:	9301      	str	r3, [sp, #4]
  3b2f0c:	464b      	mov	r3, r9
  3b2f0e:	9302      	str	r3, [sp, #8]
  3b2f10:	9b16      	ldr	r3, [sp, #88]
  3b2f12:	4658      	mov	r0, fp
  3b2f14:	9906      	ldr	r1, [sp, #24]
  3b2f16:	9303      	str	r3, [sp, #12]
  3b2f18:	9b04      	ldr	r3, [sp, #16]
  3b2f1a:	f7ff fed1 	bl	3b2cc0 <_ZN8RenderFX13PreloadGlyphsEPtiPKcibbPKN7gameswf6filterE>
  3b2f1e:	6862      	ldr	r2, [r4, #4]
  3b2f20:	1c05      	adds	r5, r0, #0
  3b2f22:	2a00      	cmp	r2, #0
  3b2f24:	dd0d      	ble.n	3b2f42 <_ZN8RenderFX13PreloadGlyphsEPKcS1_ibbPKN7gameswf6filterE+0xa2>
  3b2f26:	2300      	movs	r3, #0
  3b2f28:	1c20      	adds	r0, r4, #0
  3b2f2a:	2100      	movs	r1, #0
  3b2f2c:	6063      	str	r3, [r4, #4]
  3b2f2e:	f7dd ffeb 	bl	390f08 <_ZN7gameswf5arrayItE7reserveEi>
  3b2f32:	b00b      	add	sp, #44
  3b2f34:	1c28      	adds	r0, r5, #0
  3b2f36:	bc3c      	pop	{r2, r3, r4, r5}
  3b2f38:	4690      	mov	r8, r2
  3b2f3a:	4699      	mov	r9, r3
  3b2f3c:	46a2      	mov	sl, r4
  3b2f3e:	46ab      	mov	fp, r5
  3b2f40:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b2f42:	2a00      	cmp	r2, #0
  3b2f44:	daef      	bge.n	3b2f26 <_ZN8RenderFX13PreloadGlyphsEPKcS1_ibbPKN7gameswf6filterE+0x86>
  3b2f46:	0053      	lsls	r3, r2, #1
  3b2f48:	2000      	movs	r0, #0
  3b2f4a:	6821      	ldr	r1, [r4, #0]
  3b2f4c:	3201      	adds	r2, #1
  3b2f4e:	52c8      	strh	r0, [r1, r3]
  3b2f50:	3302      	adds	r3, #2
  3b2f52:	2a00      	cmp	r2, #0
  3b2f54:	d1f9      	bne.n	3b2f4a <_ZN8RenderFX13PreloadGlyphsEPKcS1_ibbPKN7gameswf6filterE+0xaa>
  3b2f56:	e7e6      	b.n	3b2f26 <_ZN8RenderFX13PreloadGlyphsEPKcS1_ibbPKN7gameswf6filterE+0x86>
