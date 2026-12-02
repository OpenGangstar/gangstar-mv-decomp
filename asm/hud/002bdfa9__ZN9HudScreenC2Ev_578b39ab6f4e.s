/* _ZN9HudScreenC2Ev
 * HudScreen::HudScreen()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67154
 * Address: 0x002bdfa9  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen; source-marker subsystem differs:ui
 * Source file candidate: Screen.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67154
 * Status: analysis listing
 */

002bdfa8 <_ZN9HudScreenC2Ev>:
  2bdfa8:	b570      	push	{r4, r5, r6, lr}
  2bdfaa:	2100      	movs	r1, #0
  2bdfac:	2200      	movs	r2, #0
  2bdfae:	2301      	movs	r3, #1
  2bdfb0:	4d19      	ldr	r5, [pc, #100]	(2be018 <_ZN9HudScreenC2Ev+0x70>)
  2bdfb2:	1c04      	adds	r4, r0, #0
  2bdfb4:	f7fc fbfa 	bl	2ba7ac <_ZN10HudElementC2EP7ASpriteib>
  2bdfb8:	4b18      	ldr	r3, [pc, #96]	(2be01c <_ZN9HudScreenC2Ev+0x74>)
  2bdfba:	447d      	add	r5, pc
  2bdfbc:	1c21      	adds	r1, r4, #0
  2bdfbe:	58eb      	ldr	r3, [r5, r3]
  2bdfc0:	3108      	adds	r1, #8
  2bdfc2:	1c20      	adds	r0, r4, #0
  2bdfc4:	1c1a      	adds	r2, r3, #0
  2bdfc6:	3208      	adds	r2, #8
  2bdfc8:	6022      	str	r2, [r4, #0]
  2bdfca:	3370      	adds	r3, #112
  2bdfcc:	324c      	adds	r2, #76
  2bdfce:	6062      	str	r2, [r4, #4]
  2bdfd0:	60a3      	str	r3, [r4, #8]
  2bdfd2:	2258      	movs	r2, #88
  2bdfd4:	2300      	movs	r3, #0
  2bdfd6:	54a3      	strb	r3, [r4, r2]
  2bdfd8:	2259      	movs	r2, #89
  2bdfda:	54a3      	strb	r3, [r4, r2]
  2bdfdc:	225a      	movs	r2, #90
  2bdfde:	54a3      	strb	r3, [r4, r2]
  2bdfe0:	2280      	movs	r2, #128
  2bdfe2:	50a3      	str	r3, [r4, r2]
  2bdfe4:	2284      	movs	r2, #132
  2bdfe6:	50a3      	str	r3, [r4, r2]
  2bdfe8:	2288      	movs	r2, #136
  2bdfea:	50a3      	str	r3, [r4, r2]
  2bdfec:	228c      	movs	r2, #140
  2bdfee:	50a3      	str	r3, [r4, r2]
  2bdff0:	2290      	movs	r2, #144
  2bdff2:	50a3      	str	r3, [r4, r2]
  2bdff4:	65e3      	str	r3, [r4, #92]
  2bdff6:	6623      	str	r3, [r4, #96]
  2bdff8:	6663      	str	r3, [r4, #100]
  2bdffa:	66a3      	str	r3, [r4, #104]
  2bdffc:	66e3      	str	r3, [r4, #108]
  2bdffe:	6723      	str	r3, [r4, #112]
  2be000:	6763      	str	r3, [r4, #116]
  2be002:	67a3      	str	r3, [r4, #120]
  2be004:	67e3      	str	r3, [r4, #124]
  2be006:	4b06      	ldr	r3, [pc, #24]	(2be020 <_ZN9HudScreenC2Ev+0x78>)
  2be008:	58eb      	ldr	r3, [r5, r3]
  2be00a:	681a      	ldr	r2, [r3, #0]
  2be00c:	23e0      	movs	r3, #224
  2be00e:	50d1      	str	r1, [r2, r3]
  2be010:	f7ff faba 	bl	2bd588 <_ZN9HudScreen16setupScreenZonesEv>
  2be014:	1c20      	adds	r0, r4, #0
  2be016:	bd70      	pop	{r4, r5, r6, pc}
  2be018:	003b5bca 	.word	0x003b5bca
  2be01c:	00000940 	.word	0x00000940
  2be020:	000034a4 	.word	0x000034a4
