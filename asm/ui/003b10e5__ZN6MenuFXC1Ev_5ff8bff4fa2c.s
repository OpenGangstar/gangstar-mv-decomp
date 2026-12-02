/* _ZN6MenuFXC1Ev
 * MenuFX::MenuFX()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54021
 * Address: 0x003b10e5  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFX
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54021
 * Status: analysis listing
 */

003b10e4 <_ZN6MenuFXC1Ev>:
  3b10e4:	b570      	push	{r4, r5, r6, lr}
  3b10e6:	4d17      	ldr	r5, [pc, #92]	(3b1144 <_ZN6MenuFXC1Ev+0x60>)
  3b10e8:	1c04      	adds	r4, r0, #0
  3b10ea:	f7ff ffa3 	bl	3b1034 <_ZN8RenderFXC2Ev>
  3b10ee:	4b16      	ldr	r3, [pc, #88]	(3b1148 <_ZN6MenuFXC1Ev+0x64>)
  3b10f0:	447d      	add	r5, pc
  3b10f2:	2280      	movs	r2, #128
  3b10f4:	58eb      	ldr	r3, [r5, r3]
  3b10f6:	0052      	lsls	r2, r2, #1
  3b10f8:	1c20      	adds	r0, r4, #0
  3b10fa:	1c19      	adds	r1, r3, #0
  3b10fc:	3344      	adds	r3, #68
  3b10fe:	50a3      	str	r3, [r4, r2]
  3b1100:	2282      	movs	r2, #130
  3b1102:	2300      	movs	r3, #0
  3b1104:	0052      	lsls	r2, r2, #1
  3b1106:	50a3      	str	r3, [r4, r2]
  3b1108:	2284      	movs	r2, #132
  3b110a:	0052      	lsls	r2, r2, #1
  3b110c:	50a3      	str	r3, [r4, r2]
  3b110e:	2286      	movs	r2, #134
  3b1110:	0052      	lsls	r2, r2, #1
  3b1112:	50a3      	str	r3, [r4, r2]
  3b1114:	2288      	movs	r2, #136
  3b1116:	0052      	lsls	r2, r2, #1
  3b1118:	54a3      	strb	r3, [r4, r2]
  3b111a:	228a      	movs	r2, #138
  3b111c:	0052      	lsls	r2, r2, #1
  3b111e:	50a3      	str	r3, [r4, r2]
  3b1120:	228c      	movs	r2, #140
  3b1122:	0052      	lsls	r2, r2, #1
  3b1124:	50a3      	str	r3, [r4, r2]
  3b1126:	228e      	movs	r2, #142
  3b1128:	0052      	lsls	r2, r2, #1
  3b112a:	50a3      	str	r3, [r4, r2]
  3b112c:	3108      	adds	r1, #8
  3b112e:	2290      	movs	r2, #144
  3b1130:	6021      	str	r1, [r4, #0]
  3b1132:	0052      	lsls	r2, r2, #1
  3b1134:	1c61      	adds	r1, r4, #1
  3b1136:	54a3      	strb	r3, [r4, r2]
  3b1138:	31ff      	adds	r1, #255
  3b113a:	f7ff fc23 	bl	3b0984 <_ZN8RenderFX16SetEventListenerEPNS_13EventListenerE>
  3b113e:	1c20      	adds	r0, r4, #0
  3b1140:	bd70      	pop	{r4, r5, r6, pc}
  3b1142:	46c0      	nop			(mov r8, r8)
  3b1144:	002c2a94 	.word	0x002c2a94
  3b1148:	00001c50 	.word	0x00001c50
