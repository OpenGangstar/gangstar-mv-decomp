/* _ZN8RenderFXC1Ev
 * RenderFX::RenderFX()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53459
 * Address: 0x003b0f85  Size: 0xb0
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53459
 * Status: analysis listing
 */

003b0f84 <_ZN8RenderFXC1Ev>:
  3b0f84:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  3b0f86:	4657      	mov	r7, sl
  3b0f88:	4646      	mov	r6, r8
  3b0f8a:	b4c0      	push	{r6, r7}
  3b0f8c:	4b26      	ldr	r3, [pc, #152]	(3b1028 <_ZN8RenderFXC1Ev+0xa4>)
  3b0f8e:	4a27      	ldr	r2, [pc, #156]	(3b102c <_ZN8RenderFXC1Ev+0xa8>)
  3b0f90:	2144      	movs	r1, #68
  3b0f92:	447b      	add	r3, pc
  3b0f94:	589a      	ldr	r2, [r3, r2]
  3b0f96:	2300      	movs	r3, #0
  3b0f98:	6043      	str	r3, [r0, #4]
  3b0f9a:	3208      	adds	r2, #8
  3b0f9c:	6002      	str	r2, [r0, #0]
  3b0f9e:	2224      	movs	r2, #36
  3b0fa0:	5483      	strb	r3, [r0, r2]
  3b0fa2:	2234      	movs	r2, #52
  3b0fa4:	5483      	strb	r3, [r0, r2]
  3b0fa6:	2201      	movs	r2, #1
  3b0fa8:	5442      	strb	r2, [r0, r1]
  3b0faa:	2145      	movs	r1, #69
  3b0fac:	5443      	strb	r3, [r0, r1]
  3b0fae:	6d41      	ldr	r1, [r0, #84]
  3b0fb0:	6083      	str	r3, [r0, #8]
  3b0fb2:	60c3      	str	r3, [r0, #12]
  3b0fb4:	7403      	strb	r3, [r0, #16]
  3b0fb6:	6143      	str	r3, [r0, #20]
  3b0fb8:	6183      	str	r3, [r0, #24]
  3b0fba:	61c3      	str	r3, [r0, #28]
  3b0fbc:	6203      	str	r3, [r0, #32]
  3b0fbe:	6283      	str	r3, [r0, #40]
  3b0fc0:	62c3      	str	r3, [r0, #44]
  3b0fc2:	6303      	str	r3, [r0, #48]
  3b0fc4:	6383      	str	r3, [r0, #56]
  3b0fc6:	63c3      	str	r3, [r0, #60]
  3b0fc8:	6403      	str	r3, [r0, #64]
  3b0fca:	4b19      	ldr	r3, [pc, #100]	(3b1030 <_ZN8RenderFXC1Ev+0xac>)
  3b0fcc:	1c05      	adds	r5, r0, #0
  3b0fce:	1c04      	adds	r4, r0, #0
  3b0fd0:	430b      	orrs	r3, r1
  3b0fd2:	6543      	str	r3, [r0, #84]
  3b0fd4:	2357      	movs	r3, #87
  3b0fd6:	5cc1      	ldrb	r1, [r0, r3]
  3b0fd8:	3458      	adds	r4, #88
  3b0fda:	2700      	movs	r7, #0
  3b0fdc:	4391      	bics	r1, r2
  3b0fde:	54e9      	strb	r1, [r5, r3]
  3b0fe0:	2200      	movs	r2, #0
  3b0fe2:	2301      	movs	r3, #1
  3b0fe4:	4690      	mov	r8, r2
  3b0fe6:	2600      	movs	r6, #0
  3b0fe8:	469a      	mov	sl, r3
  3b0fea:	4642      	mov	r2, r8
  3b0fec:	1c23      	adds	r3, r4, #0
  3b0fee:	6062      	str	r2, [r4, #4]
  3b0ff0:	6022      	str	r2, [r4, #0]
  3b0ff2:	60a2      	str	r2, [r4, #8]
  3b0ff4:	3324      	adds	r3, #36
  3b0ff6:	4652      	mov	r2, sl
  3b0ff8:	60e6      	str	r6, [r4, #12]
  3b0ffa:	6126      	str	r6, [r4, #16]
  3b0ffc:	6166      	str	r6, [r4, #20]
  3b0ffe:	61a6      	str	r6, [r4, #24]
  3b1000:	61e6      	str	r6, [r4, #28]
  3b1002:	6226      	str	r6, [r4, #32]
  3b1004:	1c20      	adds	r0, r4, #0
  3b1006:	701a      	strb	r2, [r3, #0]
  3b1008:	3728      	adds	r7, #40
  3b100a:	f7ff ff9f 	bl	3b0f4c <_ZN8RenderFX10Controller5ResetEv>
  3b100e:	3428      	adds	r4, #40
  3b1010:	2fa0      	cmp	r7, #160
  3b1012:	d1ea      	bne.n	3b0fea <_ZN8RenderFXC1Ev+0x66>
  3b1014:	23f8      	movs	r3, #248
  3b1016:	50ee      	str	r6, [r5, r3]
  3b1018:	23fc      	movs	r3, #252
  3b101a:	50ee      	str	r6, [r5, r3]
  3b101c:	1c28      	adds	r0, r5, #0
  3b101e:	bc0c      	pop	{r2, r3}
  3b1020:	4690      	mov	r8, r2
  3b1022:	469a      	mov	sl, r3
  3b1024:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3b1026:	46c0      	nop			(mov r8, r8)
  3b1028:	002c2bf2 	.word	0x002c2bf2
  3b102c:	000034c8 	.word	0x000034c8
  3b1030:	00ffffff 	.word	0x00ffffff
