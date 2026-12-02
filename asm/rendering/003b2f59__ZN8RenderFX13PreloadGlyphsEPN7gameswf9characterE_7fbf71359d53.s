/* _ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE
 * RenderFX::PreloadGlyphs(gameswf::character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70492
 * Address: 0x003b2f59  Size: 0x1f4
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70492
 * Status: analysis listing
 */

003b2f58 <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE>:
  3b2f58:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b2f5a:	465f      	mov	r7, fp
  3b2f5c:	4656      	mov	r6, sl
  3b2f5e:	464d      	mov	r5, r9
  3b2f60:	4644      	mov	r4, r8
  3b2f62:	b4f0      	push	{r4, r5, r6, r7}
  3b2f64:	4a76      	ldr	r2, [pc, #472]	(3b3140 <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x1e8>)
  3b2f66:	4b77      	ldr	r3, [pc, #476]	(3b3144 <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x1ec>)
  3b2f68:	b09b      	sub	sp, #108
  3b2f6a:	447a      	add	r2, pc
  3b2f6c:	930d      	str	r3, [sp, #52]
  3b2f6e:	58d3      	ldr	r3, [r2, r3]
  3b2f70:	920c      	str	r2, [sp, #48]
  3b2f72:	9007      	str	r0, [sp, #28]
  3b2f74:	681b      	ldr	r3, [r3, #0]
  3b2f76:	9319      	str	r3, [sp, #100]
  3b2f78:	2900      	cmp	r1, #0
  3b2f7a:	d100      	bne.n	3b2f7e <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x26>
  3b2f7c:	e0da      	b.n	3b3134 <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x1dc>
  3b2f7e:	2300      	movs	r3, #0
  3b2f80:	9807      	ldr	r0, [sp, #28]
  3b2f82:	2200      	movs	r2, #0
  3b2f84:	f7fe fa86 	bl	3b1494 <_ZN8RenderFX14FindCharactersEPN7gameswf9characterEPKci>
  3b2f88:	6843      	ldr	r3, [r0, #4]
  3b2f8a:	4683      	mov	fp, r0
  3b2f8c:	2b00      	cmp	r3, #0
  3b2f8e:	dc00      	bgt.n	3b2f92 <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x3a>
  3b2f90:	e0af      	b.n	3b30f2 <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x19a>
  3b2f92:	4669      	mov	r1, sp
  3b2f94:	22c4      	movs	r2, #196
  3b2f96:	23c2      	movs	r3, #194
  3b2f98:	2000      	movs	r0, #0
  3b2f9a:	313c      	adds	r1, #60
  3b2f9c:	0052      	lsls	r2, r2, #1
  3b2f9e:	005b      	lsls	r3, r3, #1
  3b2fa0:	9009      	str	r0, [sp, #36]
  3b2fa2:	910a      	str	r1, [sp, #40]
  3b2fa4:	9205      	str	r2, [sp, #20]
  3b2fa6:	9306      	str	r3, [sp, #24]
  3b2fa8:	9809      	ldr	r0, [sp, #36]
  3b2faa:	4659      	mov	r1, fp
  3b2fac:	680b      	ldr	r3, [r1, #0]
  3b2fae:	0084      	lsls	r4, r0, #2
  3b2fb0:	2120      	movs	r1, #32
  3b2fb2:	5918      	ldr	r0, [r3, r4]
  3b2fb4:	6803      	ldr	r3, [r0, #0]
  3b2fb6:	689b      	ldr	r3, [r3, #8]
  3b2fb8:	4798      	blx	r3
  3b2fba:	2800      	cmp	r0, #0
  3b2fbc:	d100      	bne.n	3b2fc0 <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x68>
  3b2fbe:	e08f      	b.n	3b30e0 <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x188>
  3b2fc0:	465a      	mov	r2, fp
  3b2fc2:	6813      	ldr	r3, [r2, #0]
  3b2fc4:	20a4      	movs	r0, #164
  3b2fc6:	0040      	lsls	r0, r0, #1
  3b2fc8:	591e      	ldr	r6, [r3, r4]
  3b2fca:	6e33      	ldr	r3, [r6, #96]
  3b2fcc:	1830      	adds	r0, r6, r0
  3b2fce:	689a      	ldr	r2, [r3, #8]
  3b2fd0:	9004      	str	r0, [sp, #16]
  3b2fd2:	2a00      	cmp	r2, #0
  3b2fd4:	dd54      	ble.n	3b3080 <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x128>
  3b2fd6:	4669      	mov	r1, sp
  3b2fd8:	2700      	movs	r7, #0
  3b2fda:	3151      	adds	r1, #81
  3b2fdc:	465a      	mov	r2, fp
  3b2fde:	46b8      	mov	r8, r7
  3b2fe0:	ad14      	add	r5, sp, #80
  3b2fe2:	9108      	str	r1, [sp, #32]
  3b2fe4:	920b      	str	r2, [sp, #44]
  3b2fe6:	e028      	b.n	3b303a <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0xe2>
  3b2fe8:	9a05      	ldr	r2, [sp, #20]
  3b2fea:	2030      	movs	r0, #48
  3b2fec:	2131      	movs	r1, #49
  3b2fee:	58b4      	ldr	r4, [r6, r2]
  3b2ff0:	5623      	ldrsb	r3, [r4, r0]
  3b2ff2:	1909      	adds	r1, r1, r4
  3b2ff4:	4689      	mov	r9, r1
  3b2ff6:	3301      	adds	r3, #1
  3b2ff8:	d032      	beq.n	3b3060 <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x108>
  3b2ffa:	9b06      	ldr	r3, [sp, #24]
  3b2ffc:	4952      	ldr	r1, [pc, #328]	(3b3148 <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x1f0>)
  3b2ffe:	58f0      	ldr	r0, [r6, r3]
  3b3000:	f6cc e858 	blx	27f0b4 <_stack+0x1ff0b4>
  3b3004:	f6cb ecc6 	blx	27e994 <_stack+0x1fe994>
  3b3008:	1c03      	adds	r3, r0, #0
  3b300a:	204d      	movs	r0, #77
  3b300c:	5c22      	ldrb	r2, [r4, r0]
  3b300e:	214c      	movs	r1, #76
  3b3010:	9807      	ldr	r0, [sp, #28]
  3b3012:	9200      	str	r2, [sp, #0]
  3b3014:	5c62      	ldrb	r2, [r4, r1]
  3b3016:	4651      	mov	r1, sl
  3b3018:	9201      	str	r2, [sp, #4]
  3b301a:	465a      	mov	r2, fp
  3b301c:	9202      	str	r2, [sp, #8]
  3b301e:	464a      	mov	r2, r9
  3b3020:	f7ff ff3e 	bl	3b2ea0 <_ZN8RenderFX13PreloadGlyphsEPKcS1_ibbPKN7gameswf6filterE>
  3b3024:	2300      	movs	r3, #0
  3b3026:	56eb      	ldrsb	r3, [r5, r3]
  3b3028:	3301      	adds	r3, #1
  3b302a:	d01c      	beq.n	3b3066 <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x10e>
  3b302c:	2301      	movs	r3, #1
  3b302e:	4498      	add	r8, r3
  3b3030:	6e33      	ldr	r3, [r6, #96]
  3b3032:	372c      	adds	r7, #44
  3b3034:	689a      	ldr	r2, [r3, #8]
  3b3036:	4590      	cmp	r8, r2
  3b3038:	da20      	bge.n	3b307c <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x124>
  3b303a:	685b      	ldr	r3, [r3, #4]
  3b303c:	9904      	ldr	r1, [sp, #16]
  3b303e:	1c28      	adds	r0, r5, #0
  3b3040:	19db      	adds	r3, r3, r7
  3b3042:	469b      	mov	fp, r3
  3b3044:	f7c4 feb0 	bl	377da8 <_ZN7gameswf9tu_stringC1ERKS0_>
  3b3048:	1c28      	adds	r0, r5, #0
  3b304a:	f7ea fa8f 	bl	39d56c <_ZN7gameswf10removeHTMLERNS_9tu_stringE>
  3b304e:	9808      	ldr	r0, [sp, #32]
  3b3050:	2300      	movs	r3, #0
  3b3052:	56eb      	ldrsb	r3, [r5, r3]
  3b3054:	4682      	mov	sl, r0
  3b3056:	3301      	adds	r3, #1
  3b3058:	d1c6      	bne.n	3b2fe8 <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x90>
  3b305a:	68e9      	ldr	r1, [r5, #12]
  3b305c:	468a      	mov	sl, r1
  3b305e:	e7c3      	b.n	3b2fe8 <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x90>
  3b3060:	6be2      	ldr	r2, [r4, #60]
  3b3062:	4691      	mov	r9, r2
  3b3064:	e7c9      	b.n	3b2ffa <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0xa2>
  3b3066:	68e8      	ldr	r0, [r5, #12]
  3b3068:	68a9      	ldr	r1, [r5, #8]
  3b306a:	f7c4 fbfb 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b306e:	2301      	movs	r3, #1
  3b3070:	4498      	add	r8, r3
  3b3072:	6e33      	ldr	r3, [r6, #96]
  3b3074:	372c      	adds	r7, #44
  3b3076:	689a      	ldr	r2, [r3, #8]
  3b3078:	4590      	cmp	r8, r2
  3b307a:	dbde      	blt.n	3b303a <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0xe2>
  3b307c:	980b      	ldr	r0, [sp, #44]
  3b307e:	4683      	mov	fp, r0
  3b3080:	9904      	ldr	r1, [sp, #16]
  3b3082:	980a      	ldr	r0, [sp, #40]
  3b3084:	f7c4 fe90 	bl	377da8 <_ZN7gameswf9tu_stringC1ERKS0_>
  3b3088:	980a      	ldr	r0, [sp, #40]
  3b308a:	f7ea fa6f 	bl	39d56c <_ZN7gameswf10removeHTMLERNS_9tu_stringE>
  3b308e:	990a      	ldr	r1, [sp, #40]
  3b3090:	466d      	mov	r5, sp
  3b3092:	353d      	adds	r5, #61
  3b3094:	2300      	movs	r3, #0
  3b3096:	56cb      	ldrsb	r3, [r1, r3]
  3b3098:	3301      	adds	r3, #1
  3b309a:	d049      	beq.n	3b3130 <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x1d8>
  3b309c:	9b05      	ldr	r3, [sp, #20]
  3b309e:	2030      	movs	r0, #48
  3b30a0:	58f4      	ldr	r4, [r6, r3]
  3b30a2:	5623      	ldrsb	r3, [r4, r0]
  3b30a4:	1c27      	adds	r7, r4, #0
  3b30a6:	3731      	adds	r7, #49
  3b30a8:	3301      	adds	r3, #1
  3b30aa:	d03f      	beq.n	3b312c <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x1d4>
  3b30ac:	9906      	ldr	r1, [sp, #24]
  3b30ae:	5870      	ldr	r0, [r6, r1]
  3b30b0:	4925      	ldr	r1, [pc, #148]	(3b3148 <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x1f0>)
  3b30b2:	f6cc e800 	blx	27f0b4 <_stack+0x1ff0b4>
  3b30b6:	f6cb ec6e 	blx	27e994 <_stack+0x1fe994>
  3b30ba:	224d      	movs	r2, #77
  3b30bc:	5ca2      	ldrb	r2, [r4, r2]
  3b30be:	1c03      	adds	r3, r0, #0
  3b30c0:	1c29      	adds	r1, r5, #0
  3b30c2:	9200      	str	r2, [sp, #0]
  3b30c4:	224c      	movs	r2, #76
  3b30c6:	5ca2      	ldrb	r2, [r4, r2]
  3b30c8:	9807      	ldr	r0, [sp, #28]
  3b30ca:	9201      	str	r2, [sp, #4]
  3b30cc:	2200      	movs	r2, #0
  3b30ce:	9202      	str	r2, [sp, #8]
  3b30d0:	1c3a      	adds	r2, r7, #0
  3b30d2:	f7ff fee5 	bl	3b2ea0 <_ZN8RenderFX13PreloadGlyphsEPKcS1_ibbPKN7gameswf6filterE>
  3b30d6:	9a0a      	ldr	r2, [sp, #40]
  3b30d8:	2300      	movs	r3, #0
  3b30da:	56d3      	ldrsb	r3, [r2, r3]
  3b30dc:	3301      	adds	r3, #1
  3b30de:	d017      	beq.n	3b3110 <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x1b8>
  3b30e0:	9b09      	ldr	r3, [sp, #36]
  3b30e2:	4658      	mov	r0, fp
  3b30e4:	3301      	adds	r3, #1
  3b30e6:	9309      	str	r3, [sp, #36]
  3b30e8:	6843      	ldr	r3, [r0, #4]
  3b30ea:	9909      	ldr	r1, [sp, #36]
  3b30ec:	4299      	cmp	r1, r3
  3b30ee:	da00      	bge.n	3b30f2 <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x19a>
  3b30f0:	e75a      	b.n	3b2fa8 <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x50>
  3b30f2:	9a0c      	ldr	r2, [sp, #48]
  3b30f4:	990d      	ldr	r1, [sp, #52]
  3b30f6:	2001      	movs	r0, #1
  3b30f8:	5853      	ldr	r3, [r2, r1]
  3b30fa:	9a19      	ldr	r2, [sp, #100]
  3b30fc:	681b      	ldr	r3, [r3, #0]
  3b30fe:	429a      	cmp	r2, r3
  3b3100:	d11b      	bne.n	3b313a <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x1e2>
  3b3102:	b01b      	add	sp, #108
  3b3104:	bc3c      	pop	{r2, r3, r4, r5}
  3b3106:	4690      	mov	r8, r2
  3b3108:	4699      	mov	r9, r3
  3b310a:	46a2      	mov	sl, r4
  3b310c:	46ab      	mov	fp, r5
  3b310e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b3110:	68d0      	ldr	r0, [r2, #12]
  3b3112:	6891      	ldr	r1, [r2, #8]
  3b3114:	f7c4 fba6 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b3118:	9b09      	ldr	r3, [sp, #36]
  3b311a:	4658      	mov	r0, fp
  3b311c:	3301      	adds	r3, #1
  3b311e:	9309      	str	r3, [sp, #36]
  3b3120:	6843      	ldr	r3, [r0, #4]
  3b3122:	9909      	ldr	r1, [sp, #36]
  3b3124:	4299      	cmp	r1, r3
  3b3126:	da00      	bge.n	3b312a <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x1d2>
  3b3128:	e73e      	b.n	3b2fa8 <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x50>
  3b312a:	e7e2      	b.n	3b30f2 <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x19a>
  3b312c:	6be7      	ldr	r7, [r4, #60]
  3b312e:	e7bd      	b.n	3b30ac <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x154>
  3b3130:	68cd      	ldr	r5, [r1, #12]
  3b3132:	e7b3      	b.n	3b309c <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x144>
  3b3134:	6bc3      	ldr	r3, [r0, #60]
  3b3136:	6919      	ldr	r1, [r3, #16]
  3b3138:	e721      	b.n	3b2f7e <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE+0x26>
  3b313a:	f6cb eb8a 	blx	27e850 <_stack+0x1fe850>
  3b313e:	46c0      	nop			(mov r8, r8)
  3b3140:	002c0c1a 	.word	0x002c0c1a
  3b3144:	00002ec8 	.word	0x00002ec8
  3b3148:	41a00000 	.word	0x41a00000
