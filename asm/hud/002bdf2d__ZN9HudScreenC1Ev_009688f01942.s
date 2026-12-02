/* _ZN9HudScreenC1Ev
 * HudScreen::HudScreen()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67514
 * Address: 0x002bdf2d  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen; source-marker subsystem differs:ui
 * Source file candidate: Screen.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67514
 * Status: analysis listing
 */

002bdf2c <_ZN9HudScreenC1Ev>:
  2bdf2c:	b570      	push	{r4, r5, r6, lr}
  2bdf2e:	2100      	movs	r1, #0
  2bdf30:	2200      	movs	r2, #0
  2bdf32:	2301      	movs	r3, #1
  2bdf34:	4d19      	ldr	r5, [pc, #100]	(2bdf9c <_ZN9HudScreenC1Ev+0x70>)
  2bdf36:	1c04      	adds	r4, r0, #0
  2bdf38:	f7fc fc38 	bl	2ba7ac <_ZN10HudElementC2EP7ASpriteib>
  2bdf3c:	4b18      	ldr	r3, [pc, #96]	(2bdfa0 <_ZN9HudScreenC1Ev+0x74>)
  2bdf3e:	447d      	add	r5, pc
  2bdf40:	1c21      	adds	r1, r4, #0
  2bdf42:	58eb      	ldr	r3, [r5, r3]
  2bdf44:	3108      	adds	r1, #8
  2bdf46:	1c20      	adds	r0, r4, #0
  2bdf48:	1c1a      	adds	r2, r3, #0
  2bdf4a:	3208      	adds	r2, #8
  2bdf4c:	6022      	str	r2, [r4, #0]
  2bdf4e:	3370      	adds	r3, #112
  2bdf50:	324c      	adds	r2, #76
  2bdf52:	6062      	str	r2, [r4, #4]
  2bdf54:	60a3      	str	r3, [r4, #8]
  2bdf56:	2258      	movs	r2, #88
  2bdf58:	2300      	movs	r3, #0
  2bdf5a:	54a3      	strb	r3, [r4, r2]
  2bdf5c:	2259      	movs	r2, #89
  2bdf5e:	54a3      	strb	r3, [r4, r2]
  2bdf60:	225a      	movs	r2, #90
  2bdf62:	54a3      	strb	r3, [r4, r2]
  2bdf64:	2280      	movs	r2, #128
  2bdf66:	50a3      	str	r3, [r4, r2]
  2bdf68:	2284      	movs	r2, #132
  2bdf6a:	50a3      	str	r3, [r4, r2]
  2bdf6c:	2288      	movs	r2, #136
  2bdf6e:	50a3      	str	r3, [r4, r2]
  2bdf70:	228c      	movs	r2, #140
  2bdf72:	50a3      	str	r3, [r4, r2]
  2bdf74:	2290      	movs	r2, #144
  2bdf76:	50a3      	str	r3, [r4, r2]
  2bdf78:	65e3      	str	r3, [r4, #92]
  2bdf7a:	6623      	str	r3, [r4, #96]
  2bdf7c:	6663      	str	r3, [r4, #100]
  2bdf7e:	66a3      	str	r3, [r4, #104]
  2bdf80:	66e3      	str	r3, [r4, #108]
  2bdf82:	6723      	str	r3, [r4, #112]
  2bdf84:	6763      	str	r3, [r4, #116]
  2bdf86:	67a3      	str	r3, [r4, #120]
  2bdf88:	67e3      	str	r3, [r4, #124]
  2bdf8a:	4b06      	ldr	r3, [pc, #24]	(2bdfa4 <_ZN9HudScreenC1Ev+0x78>)
  2bdf8c:	58eb      	ldr	r3, [r5, r3]
  2bdf8e:	681a      	ldr	r2, [r3, #0]
  2bdf90:	23e0      	movs	r3, #224
  2bdf92:	50d1      	str	r1, [r2, r3]
  2bdf94:	f7ff faf8 	bl	2bd588 <_ZN9HudScreen16setupScreenZonesEv>
  2bdf98:	1c20      	adds	r0, r4, #0
  2bdf9a:	bd70      	pop	{r4, r5, r6, pc}
  2bdf9c:	003b5c46 	.word	0x003b5c46
  2bdfa0:	00000940 	.word	0x00000940
  2bdfa4:	000034a4 	.word	0x000034a4
