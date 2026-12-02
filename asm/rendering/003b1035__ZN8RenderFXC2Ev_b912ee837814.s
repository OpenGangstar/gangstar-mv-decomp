/* _ZN8RenderFXC2Ev
 * RenderFX::RenderFX()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51919
 * Address: 0x003b1035  Size: 0xb0
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51919
 * Status: analysis listing
 */

003b1034 <_ZN8RenderFXC2Ev>:
  3b1034:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  3b1036:	4657      	mov	r7, sl
  3b1038:	4646      	mov	r6, r8
  3b103a:	b4c0      	push	{r6, r7}
  3b103c:	4b26      	ldr	r3, [pc, #152]	(3b10d8 <_ZN8RenderFXC2Ev+0xa4>)
  3b103e:	4a27      	ldr	r2, [pc, #156]	(3b10dc <_ZN8RenderFXC2Ev+0xa8>)
  3b1040:	2144      	movs	r1, #68
  3b1042:	447b      	add	r3, pc
  3b1044:	589a      	ldr	r2, [r3, r2]
  3b1046:	2300      	movs	r3, #0
  3b1048:	6043      	str	r3, [r0, #4]
  3b104a:	3208      	adds	r2, #8
  3b104c:	6002      	str	r2, [r0, #0]
  3b104e:	2224      	movs	r2, #36
  3b1050:	5483      	strb	r3, [r0, r2]
  3b1052:	2234      	movs	r2, #52
  3b1054:	5483      	strb	r3, [r0, r2]
  3b1056:	2201      	movs	r2, #1
  3b1058:	5442      	strb	r2, [r0, r1]
  3b105a:	2145      	movs	r1, #69
  3b105c:	5443      	strb	r3, [r0, r1]
  3b105e:	6d41      	ldr	r1, [r0, #84]
  3b1060:	6083      	str	r3, [r0, #8]
  3b1062:	60c3      	str	r3, [r0, #12]
  3b1064:	7403      	strb	r3, [r0, #16]
  3b1066:	6143      	str	r3, [r0, #20]
  3b1068:	6183      	str	r3, [r0, #24]
  3b106a:	61c3      	str	r3, [r0, #28]
  3b106c:	6203      	str	r3, [r0, #32]
  3b106e:	6283      	str	r3, [r0, #40]
  3b1070:	62c3      	str	r3, [r0, #44]
  3b1072:	6303      	str	r3, [r0, #48]
  3b1074:	6383      	str	r3, [r0, #56]
  3b1076:	63c3      	str	r3, [r0, #60]
  3b1078:	6403      	str	r3, [r0, #64]
  3b107a:	4b19      	ldr	r3, [pc, #100]	(3b10e0 <_ZN8RenderFXC2Ev+0xac>)
  3b107c:	1c05      	adds	r5, r0, #0
  3b107e:	1c04      	adds	r4, r0, #0
  3b1080:	430b      	orrs	r3, r1
  3b1082:	6543      	str	r3, [r0, #84]
  3b1084:	2357      	movs	r3, #87
  3b1086:	5cc1      	ldrb	r1, [r0, r3]
  3b1088:	3458      	adds	r4, #88
  3b108a:	2700      	movs	r7, #0
  3b108c:	4391      	bics	r1, r2
  3b108e:	54e9      	strb	r1, [r5, r3]
  3b1090:	2200      	movs	r2, #0
  3b1092:	2301      	movs	r3, #1
  3b1094:	4690      	mov	r8, r2
  3b1096:	2600      	movs	r6, #0
  3b1098:	469a      	mov	sl, r3
  3b109a:	4642      	mov	r2, r8
  3b109c:	1c23      	adds	r3, r4, #0
  3b109e:	6062      	str	r2, [r4, #4]
  3b10a0:	6022      	str	r2, [r4, #0]
  3b10a2:	60a2      	str	r2, [r4, #8]
  3b10a4:	3324      	adds	r3, #36
  3b10a6:	4652      	mov	r2, sl
  3b10a8:	60e6      	str	r6, [r4, #12]
  3b10aa:	6126      	str	r6, [r4, #16]
  3b10ac:	6166      	str	r6, [r4, #20]
  3b10ae:	61a6      	str	r6, [r4, #24]
  3b10b0:	61e6      	str	r6, [r4, #28]
  3b10b2:	6226      	str	r6, [r4, #32]
  3b10b4:	1c20      	adds	r0, r4, #0
  3b10b6:	701a      	strb	r2, [r3, #0]
  3b10b8:	3728      	adds	r7, #40
  3b10ba:	f7ff ff47 	bl	3b0f4c <_ZN8RenderFX10Controller5ResetEv>
  3b10be:	3428      	adds	r4, #40
  3b10c0:	2fa0      	cmp	r7, #160
  3b10c2:	d1ea      	bne.n	3b109a <_ZN8RenderFXC2Ev+0x66>
  3b10c4:	23f8      	movs	r3, #248
  3b10c6:	50ee      	str	r6, [r5, r3]
  3b10c8:	23fc      	movs	r3, #252
  3b10ca:	50ee      	str	r6, [r5, r3]
  3b10cc:	1c28      	adds	r0, r5, #0
  3b10ce:	bc0c      	pop	{r2, r3}
  3b10d0:	4690      	mov	r8, r2
  3b10d2:	469a      	mov	sl, r3
  3b10d4:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3b10d6:	46c0      	nop			(mov r8, r8)
  3b10d8:	002c2b42 	.word	0x002c2b42
  3b10dc:	000034c8 	.word	0x000034c8
  3b10e0:	00ffffff 	.word	0x00ffffff
