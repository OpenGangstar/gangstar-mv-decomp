/* _ZN6MenuFXC2Ev
 * MenuFX::MenuFX()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49171
 * Address: 0x003b114d  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFX
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49171
 * Status: analysis listing
 */

003b114c <_ZN6MenuFXC2Ev>:
  3b114c:	b570      	push	{r4, r5, r6, lr}
  3b114e:	4d17      	ldr	r5, [pc, #92]	(3b11ac <_ZN6MenuFXC2Ev+0x60>)
  3b1150:	1c04      	adds	r4, r0, #0
  3b1152:	f7ff ff6f 	bl	3b1034 <_ZN8RenderFXC2Ev>
  3b1156:	4b16      	ldr	r3, [pc, #88]	(3b11b0 <_ZN6MenuFXC2Ev+0x64>)
  3b1158:	447d      	add	r5, pc
  3b115a:	2280      	movs	r2, #128
  3b115c:	58eb      	ldr	r3, [r5, r3]
  3b115e:	0052      	lsls	r2, r2, #1
  3b1160:	1c20      	adds	r0, r4, #0
  3b1162:	1c19      	adds	r1, r3, #0
  3b1164:	3344      	adds	r3, #68
  3b1166:	50a3      	str	r3, [r4, r2]
  3b1168:	2282      	movs	r2, #130
  3b116a:	2300      	movs	r3, #0
  3b116c:	0052      	lsls	r2, r2, #1
  3b116e:	50a3      	str	r3, [r4, r2]
  3b1170:	2284      	movs	r2, #132
  3b1172:	0052      	lsls	r2, r2, #1
  3b1174:	50a3      	str	r3, [r4, r2]
  3b1176:	2286      	movs	r2, #134
  3b1178:	0052      	lsls	r2, r2, #1
  3b117a:	50a3      	str	r3, [r4, r2]
  3b117c:	2288      	movs	r2, #136
  3b117e:	0052      	lsls	r2, r2, #1
  3b1180:	54a3      	strb	r3, [r4, r2]
  3b1182:	228a      	movs	r2, #138
  3b1184:	0052      	lsls	r2, r2, #1
  3b1186:	50a3      	str	r3, [r4, r2]
  3b1188:	228c      	movs	r2, #140
  3b118a:	0052      	lsls	r2, r2, #1
  3b118c:	50a3      	str	r3, [r4, r2]
  3b118e:	228e      	movs	r2, #142
  3b1190:	0052      	lsls	r2, r2, #1
  3b1192:	50a3      	str	r3, [r4, r2]
  3b1194:	3108      	adds	r1, #8
  3b1196:	2290      	movs	r2, #144
  3b1198:	6021      	str	r1, [r4, #0]
  3b119a:	0052      	lsls	r2, r2, #1
  3b119c:	1c61      	adds	r1, r4, #1
  3b119e:	54a3      	strb	r3, [r4, r2]
  3b11a0:	31ff      	adds	r1, #255
  3b11a2:	f7ff fbef 	bl	3b0984 <_ZN8RenderFX16SetEventListenerEPNS_13EventListenerE>
  3b11a6:	1c20      	adds	r0, r4, #0
  3b11a8:	bd70      	pop	{r4, r5, r6, pc}
  3b11aa:	46c0      	nop			(mov r8, r8)
  3b11ac:	002c2a2c 	.word	0x002c2a2c
  3b11b0:	00001c50 	.word	0x00001c50
