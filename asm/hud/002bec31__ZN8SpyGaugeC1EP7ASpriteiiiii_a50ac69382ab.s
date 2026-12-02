/* _ZN8SpyGaugeC1EP7ASpriteiiiii
 * SpyGauge::SpyGauge(ASprite*, int, int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57346
 * Address: 0x002bec31  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:SpyGauge
 * Source file candidate: SpyGauge.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57346
 * Status: analysis listing
 */

002bec30 <_ZN8SpyGaugeC1EP7ASpriteiiiii>:
  2bec30:	b570      	push	{r4, r5, r6, lr}
  2bec32:	b082      	sub	sp, #8
  2bec34:	1c1e      	adds	r6, r3, #0
  2bec36:	9b06      	ldr	r3, [sp, #24]
  2bec38:	4d0d      	ldr	r5, [pc, #52]	(2bec70 <_ZN8SpyGaugeC1EP7ASpriteiiiii+0x40>)
  2bec3a:	1c04      	adds	r4, r0, #0
  2bec3c:	9300      	str	r3, [sp, #0]
  2bec3e:	1c33      	adds	r3, r6, #0
  2bec40:	f7fb fad2 	bl	2ba1e8 <_ZN5GaugeC2EP7ASpriteiii>
  2bec44:	4b0b      	ldr	r3, [pc, #44]	(2bec74 <_ZN8SpyGaugeC1EP7ASpriteiiiii+0x44>)
  2bec46:	447d      	add	r5, pc
  2bec48:	1c20      	adds	r0, r4, #0
  2bec4a:	58eb      	ldr	r3, [r5, r3]
  2bec4c:	1c1a      	adds	r2, r3, #0
  2bec4e:	3208      	adds	r2, #8
  2bec50:	6022      	str	r2, [r4, #0]
  2bec52:	324c      	adds	r2, #76
  2bec54:	6062      	str	r2, [r4, #4]
  2bec56:	9a07      	ldr	r2, [sp, #28]
  2bec58:	3370      	adds	r3, #112
  2bec5a:	60a3      	str	r3, [r4, #8]
  2bec5c:	2390      	movs	r3, #144
  2bec5e:	50e2      	str	r2, [r4, r3]
  2bec60:	9a08      	ldr	r2, [sp, #32]
  2bec62:	2394      	movs	r3, #148
  2bec64:	b002      	add	sp, #8
  2bec66:	50e2      	str	r2, [r4, r3]
  2bec68:	2398      	movs	r3, #152
  2bec6a:	50e6      	str	r6, [r4, r3]
  2bec6c:	bd70      	pop	{r4, r5, r6, pc}
  2bec6e:	46c0      	nop			(mov r8, r8)
  2bec70:	003b4f3e 	.word	0x003b4f3e
  2bec74:	0000301c 	.word	0x0000301c
