/* _ZN8SpyGaugeC2EP7ASpriteiiiii
 * SpyGauge::SpyGauge(ASprite*, int, int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70743
 * Address: 0x002bec79  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:SpyGauge
 * Source file candidate: SpyGauge.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70743
 * Status: analysis listing
 */

002bec78 <_ZN8SpyGaugeC2EP7ASpriteiiiii>:
  2bec78:	b570      	push	{r4, r5, r6, lr}
  2bec7a:	b082      	sub	sp, #8
  2bec7c:	1c1e      	adds	r6, r3, #0
  2bec7e:	9b06      	ldr	r3, [sp, #24]
  2bec80:	4d0d      	ldr	r5, [pc, #52]	(2becb8 <_ZN8SpyGaugeC2EP7ASpriteiiiii+0x40>)
  2bec82:	1c04      	adds	r4, r0, #0
  2bec84:	9300      	str	r3, [sp, #0]
  2bec86:	1c33      	adds	r3, r6, #0
  2bec88:	f7fb faae 	bl	2ba1e8 <_ZN5GaugeC2EP7ASpriteiii>
  2bec8c:	4b0b      	ldr	r3, [pc, #44]	(2becbc <_ZN8SpyGaugeC2EP7ASpriteiiiii+0x44>)
  2bec8e:	447d      	add	r5, pc
  2bec90:	1c20      	adds	r0, r4, #0
  2bec92:	58eb      	ldr	r3, [r5, r3]
  2bec94:	1c1a      	adds	r2, r3, #0
  2bec96:	3208      	adds	r2, #8
  2bec98:	6022      	str	r2, [r4, #0]
  2bec9a:	324c      	adds	r2, #76
  2bec9c:	6062      	str	r2, [r4, #4]
  2bec9e:	9a07      	ldr	r2, [sp, #28]
  2beca0:	3370      	adds	r3, #112
  2beca2:	60a3      	str	r3, [r4, #8]
  2beca4:	2390      	movs	r3, #144
  2beca6:	50e2      	str	r2, [r4, r3]
  2beca8:	9a08      	ldr	r2, [sp, #32]
  2becaa:	2394      	movs	r3, #148
  2becac:	b002      	add	sp, #8
  2becae:	50e2      	str	r2, [r4, r3]
  2becb0:	2398      	movs	r3, #152
  2becb2:	50e6      	str	r6, [r4, r3]
  2becb4:	bd70      	pop	{r4, r5, r6, pc}
  2becb6:	46c0      	nop			(mov r8, r8)
  2becb8:	003b4ef6 	.word	0x003b4ef6
  2becbc:	0000301c 	.word	0x0000301c
