/* _ZN18GSInterruptLoading6updateEP12StateMachine
 * GSInterruptLoading::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49424
 * Address: 0x0029ab75  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInterruptLoading
 * Source file candidate: GSInterruptLoading.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49424
 * Status: analysis listing
 */

0029ab74 <_ZN18GSInterruptLoading6updateEP12StateMachine>:
  29ab74:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  29ab76:	4c1e      	ldr	r4, [pc, #120]	(29abf0 <_ZN18GSInterruptLoading6updateEP12StateMachine+0x7c>)
  29ab78:	68c3      	ldr	r3, [r0, #12]
  29ab7a:	1c05      	adds	r5, r0, #0
  29ab7c:	447c      	add	r4, pc
  29ab7e:	1c0f      	adds	r7, r1, #0
  29ab80:	2b05      	cmp	r3, #5
  29ab82:	d02f      	beq.n	29abe4 <_ZN18GSInterruptLoading6updateEP12StateMachine+0x70>
  29ab84:	4e1b      	ldr	r6, [pc, #108]	(29abf4 <_ZN18GSInterruptLoading6updateEP12StateMachine+0x80>)
  29ab86:	491c      	ldr	r1, [pc, #112]	(29abf8 <_ZN18GSInterruptLoading6updateEP12StateMachine+0x84>)
  29ab88:	19a6      	adds	r6, r4, r6
  29ab8a:	1861      	adds	r1, r4, r1
  29ab8c:	1c30      	adds	r0, r6, #0
  29ab8e:	f0d8 fe47 	bl	373820 <appDebugLog>
  29ab92:	68eb      	ldr	r3, [r5, #12]
  29ab94:	2b3c      	cmp	r3, #60
  29ab96:	d00b      	beq.n	29abb0 <_ZN18GSInterruptLoading6updateEP12StateMachine+0x3c>
  29ab98:	3301      	adds	r3, #1
  29ab9a:	60eb      	str	r3, [r5, #12]
  29ab9c:	2b3d      	cmp	r3, #61
  29ab9e:	dd06      	ble.n	29abae <_ZN18GSInterruptLoading6updateEP12StateMachine+0x3a>
  29aba0:	1c38      	adds	r0, r7, #0
  29aba2:	f7f3 fb67 	bl	28e274 <_ZN12StateMachine8popStateEv>
  29aba6:	4b15      	ldr	r3, [pc, #84]	(29abfc <_ZN18GSInterruptLoading6updateEP12StateMachine+0x88>)
  29aba8:	7d2a      	ldrb	r2, [r5, #20]
  29abaa:	58e3      	ldr	r3, [r4, r3]
  29abac:	701a      	strb	r2, [r3, #0]
  29abae:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  29abb0:	4913      	ldr	r1, [pc, #76]	(29ac00 <_ZN18GSInterruptLoading6updateEP12StateMachine+0x8c>)
  29abb2:	1c30      	adds	r0, r6, #0
  29abb4:	1861      	adds	r1, r4, r1
  29abb6:	f0d8 fe33 	bl	373820 <appDebugLog>
  29abba:	68aa      	ldr	r2, [r5, #8]
  29abbc:	23e0      	movs	r3, #224
  29abbe:	1c29      	adds	r1, r5, #0
  29abc0:	58d0      	ldr	r0, [r2, r3]
  29abc2:	3110      	adds	r1, #16
  29abc4:	f1ab fb22 	bl	44620c <_ZN6glitch5video15CTextureManager14loadAllTextureERi>
  29abc8:	4b0e      	ldr	r3, [pc, #56]	(29ac04 <_ZN18GSInterruptLoading6updateEP12StateMachine+0x90>)
  29abca:	58e0      	ldr	r0, [r4, r3]
  29abcc:	f190 fefa 	bl	42b9c4 <_ZN13ResumeManager15ReloadBOBuffersEv>
  29abd0:	68eb      	ldr	r3, [r5, #12]
  29abd2:	490d      	ldr	r1, [pc, #52]	(29ac08 <_ZN18GSInterruptLoading6updateEP12StateMachine+0x94>)
  29abd4:	1c30      	adds	r0, r6, #0
  29abd6:	3301      	adds	r3, #1
  29abd8:	60eb      	str	r3, [r5, #12]
  29abda:	1861      	adds	r1, r4, r1
  29abdc:	f0d8 fe20 	bl	373820 <appDebugLog>
  29abe0:	68eb      	ldr	r3, [r5, #12]
  29abe2:	e7db      	b.n	29ab9c <_ZN18GSInterruptLoading6updateEP12StateMachine+0x28>
  29abe4:	6882      	ldr	r2, [r0, #8]
  29abe6:	23e0      	movs	r3, #224
  29abe8:	58d0      	ldr	r0, [r2, r3]
  29abea:	f1ab fb71 	bl	4462d0 <_ZN6glitch5video15CTextureManager17LoadLoadingScreenEv>
  29abee:	e7c9      	b.n	29ab84 <_ZN18GSInterruptLoading6updateEP12StateMachine+0x10>
  29abf0:	003d9008 	.word	0x003d9008
  29abf4:	fff43a64 	.word	0xfff43a64
  29abf8:	fff450b8 	.word	0xfff450b8
  29abfc:	00003344 	.word	0x00003344
  29ac00:	fff450e8 	.word	0xfff450e8
  29ac04:	00000f8c 	.word	0x00000f8c
  29ac08:	fff45114 	.word	0xfff45114
