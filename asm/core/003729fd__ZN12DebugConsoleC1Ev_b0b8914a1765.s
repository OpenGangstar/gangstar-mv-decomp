/* _ZN12DebugConsoleC1Ev
 * DebugConsole::DebugConsole()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51350
 * Address: 0x003729fd  Size: 0x170
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugConsole
 * Source file candidate: DebugConsole.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51350
 * Status: analysis listing
 */

003729fc <_ZN12DebugConsoleC1Ev>:
  3729fc:	b570      	push	{r4, r5, r6, lr}
  3729fe:	b086      	sub	sp, #24
  372a00:	1c06      	adds	r6, r0, #0
  372a02:	200c      	movs	r0, #12
  372a04:	f70e fe8e 	bl	281724 <_Znwj>
  372a08:	4c4b      	ldr	r4, [pc, #300]	(372b38 <_ZN12DebugConsoleC1Ev+0x13c>)
  372a0a:	2300      	movs	r3, #0
  372a0c:	7103      	strb	r3, [r0, #4]
  372a0e:	4b4b      	ldr	r3, [pc, #300]	(372b3c <_ZN12DebugConsoleC1Ev+0x140>)
  372a10:	447c      	add	r4, pc
  372a12:	4d4b      	ldr	r5, [pc, #300]	(372b40 <_ZN12DebugConsoleC1Ev+0x144>)
  372a14:	18e3      	adds	r3, r4, r3
  372a16:	6083      	str	r3, [r0, #8]
  372a18:	4b4a      	ldr	r3, [pc, #296]	(372b44 <_ZN12DebugConsoleC1Ev+0x148>)
  372a1a:	58e3      	ldr	r3, [r4, r3]
  372a1c:	3308      	adds	r3, #8
  372a1e:	6003      	str	r3, [r0, #0]
  372a20:	5963      	ldr	r3, [r4, r5]
  372a22:	9005      	str	r0, [sp, #20]
  372a24:	685a      	ldr	r2, [r3, #4]
  372a26:	6899      	ldr	r1, [r3, #8]
  372a28:	428a      	cmp	r2, r1
  372a2a:	d100      	bne.n	372a2e <_ZN12DebugConsoleC1Ev+0x32>
  372a2c:	e06b      	b.n	372b06 <_ZN12DebugConsoleC1Ev+0x10a>
  372a2e:	6010      	str	r0, [r2, #0]
  372a30:	685a      	ldr	r2, [r3, #4]
  372a32:	3204      	adds	r2, #4
  372a34:	605a      	str	r2, [r3, #4]
  372a36:	2018      	movs	r0, #24
  372a38:	f70e fe74 	bl	281724 <_Znwj>
  372a3c:	4b42      	ldr	r3, [pc, #264]	(372b48 <_ZN12DebugConsoleC1Ev+0x14c>)
  372a3e:	2200      	movs	r2, #0
  372a40:	7102      	strb	r2, [r0, #4]
  372a42:	18e3      	adds	r3, r4, r3
  372a44:	6083      	str	r3, [r0, #8]
  372a46:	4b41      	ldr	r3, [pc, #260]	(372b4c <_ZN12DebugConsoleC1Ev+0x150>)
  372a48:	7502      	strb	r2, [r0, #20]
  372a4a:	58e3      	ldr	r3, [r4, r3]
  372a4c:	3308      	adds	r3, #8
  372a4e:	6003      	str	r3, [r0, #0]
  372a50:	2300      	movs	r3, #0
  372a52:	60c3      	str	r3, [r0, #12]
  372a54:	6103      	str	r3, [r0, #16]
  372a56:	5963      	ldr	r3, [r4, r5]
  372a58:	9004      	str	r0, [sp, #16]
  372a5a:	685a      	ldr	r2, [r3, #4]
  372a5c:	6899      	ldr	r1, [r3, #8]
  372a5e:	428a      	cmp	r2, r1
  372a60:	d056      	beq.n	372b10 <_ZN12DebugConsoleC1Ev+0x114>
  372a62:	6010      	str	r0, [r2, #0]
  372a64:	685a      	ldr	r2, [r3, #4]
  372a66:	3204      	adds	r2, #4
  372a68:	605a      	str	r2, [r3, #4]
  372a6a:	2010      	movs	r0, #16
  372a6c:	f70e fe5a 	bl	281724 <_Znwj>
  372a70:	2300      	movs	r3, #0
  372a72:	7103      	strb	r3, [r0, #4]
  372a74:	4b36      	ldr	r3, [pc, #216]	(372b50 <_ZN12DebugConsoleC1Ev+0x154>)
  372a76:	18e3      	adds	r3, r4, r3
  372a78:	6083      	str	r3, [r0, #8]
  372a7a:	4b36      	ldr	r3, [pc, #216]	(372b54 <_ZN12DebugConsoleC1Ev+0x158>)
  372a7c:	58e3      	ldr	r3, [r4, r3]
  372a7e:	3308      	adds	r3, #8
  372a80:	6003      	str	r3, [r0, #0]
  372a82:	2301      	movs	r3, #1
  372a84:	425b      	negs	r3, r3
  372a86:	60c3      	str	r3, [r0, #12]
  372a88:	5963      	ldr	r3, [r4, r5]
  372a8a:	9003      	str	r0, [sp, #12]
  372a8c:	685a      	ldr	r2, [r3, #4]
  372a8e:	6899      	ldr	r1, [r3, #8]
  372a90:	428a      	cmp	r2, r1
  372a92:	d042      	beq.n	372b1a <_ZN12DebugConsoleC1Ev+0x11e>
  372a94:	6010      	str	r0, [r2, #0]
  372a96:	685a      	ldr	r2, [r3, #4]
  372a98:	3204      	adds	r2, #4
  372a9a:	605a      	str	r2, [r3, #4]
  372a9c:	201c      	movs	r0, #28
  372a9e:	f70e fe41 	bl	281724 <_Znwj>
  372aa2:	4b2d      	ldr	r3, [pc, #180]	(372b58 <_ZN12DebugConsoleC1Ev+0x15c>)
  372aa4:	2200      	movs	r2, #0
  372aa6:	7102      	strb	r2, [r0, #4]
  372aa8:	18e3      	adds	r3, r4, r3
  372aaa:	6083      	str	r3, [r0, #8]
  372aac:	4b2b      	ldr	r3, [pc, #172]	(372b5c <_ZN12DebugConsoleC1Ev+0x160>)
  372aae:	60c2      	str	r2, [r0, #12]
  372ab0:	58e3      	ldr	r3, [r4, r3]
  372ab2:	3308      	adds	r3, #8
  372ab4:	6003      	str	r3, [r0, #0]
  372ab6:	5963      	ldr	r3, [r4, r5]
  372ab8:	9002      	str	r0, [sp, #8]
  372aba:	685a      	ldr	r2, [r3, #4]
  372abc:	6899      	ldr	r1, [r3, #8]
  372abe:	428a      	cmp	r2, r1
  372ac0:	d030      	beq.n	372b24 <_ZN12DebugConsoleC1Ev+0x128>
  372ac2:	6010      	str	r0, [r2, #0]
  372ac4:	685a      	ldr	r2, [r3, #4]
  372ac6:	3204      	adds	r2, #4
  372ac8:	605a      	str	r2, [r3, #4]
  372aca:	2010      	movs	r0, #16
  372acc:	f70e fe2a 	bl	281724 <_Znwj>
  372ad0:	4b23      	ldr	r3, [pc, #140]	(372b60 <_ZN12DebugConsoleC1Ev+0x164>)
  372ad2:	2200      	movs	r2, #0
  372ad4:	7102      	strb	r2, [r0, #4]
  372ad6:	18e3      	adds	r3, r4, r3
  372ad8:	6083      	str	r3, [r0, #8]
  372ada:	4b22      	ldr	r3, [pc, #136]	(372b64 <_ZN12DebugConsoleC1Ev+0x168>)
  372adc:	60c2      	str	r2, [r0, #12]
  372ade:	58e3      	ldr	r3, [r4, r3]
  372ae0:	3308      	adds	r3, #8
  372ae2:	6003      	str	r3, [r0, #0]
  372ae4:	5963      	ldr	r3, [r4, r5]
  372ae6:	9001      	str	r0, [sp, #4]
  372ae8:	685a      	ldr	r2, [r3, #4]
  372aea:	6899      	ldr	r1, [r3, #8]
  372aec:	428a      	cmp	r2, r1
  372aee:	d01e      	beq.n	372b2e <_ZN12DebugConsoleC1Ev+0x132>
  372af0:	6010      	str	r0, [r2, #0]
  372af2:	685a      	ldr	r2, [r3, #4]
  372af4:	3204      	adds	r2, #4
  372af6:	605a      	str	r2, [r3, #4]
  372af8:	4b1b      	ldr	r3, [pc, #108]	(372b68 <_ZN12DebugConsoleC1Ev+0x16c>)
  372afa:	2200      	movs	r2, #0
  372afc:	b006      	add	sp, #24
  372afe:	58e3      	ldr	r3, [r4, r3]
  372b00:	1c30      	adds	r0, r6, #0
  372b02:	601a      	str	r2, [r3, #0]
  372b04:	bd70      	pop	{r4, r5, r6, pc}
  372b06:	1c10      	adds	r0, r2, #0
  372b08:	a905      	add	r1, sp, #20
  372b0a:	f7ff fe21 	bl	372750 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.1>
  372b0e:	e792      	b.n	372a36 <_ZN12DebugConsoleC1Ev+0x3a>
  372b10:	1c10      	adds	r0, r2, #0
  372b12:	a904      	add	r1, sp, #16
  372b14:	f7ff fe1c 	bl	372750 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.1>
  372b18:	e7a7      	b.n	372a6a <_ZN12DebugConsoleC1Ev+0x6e>
  372b1a:	1c10      	adds	r0, r2, #0
  372b1c:	a903      	add	r1, sp, #12
  372b1e:	f7ff fe17 	bl	372750 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.1>
  372b22:	e7bb      	b.n	372a9c <_ZN12DebugConsoleC1Ev+0xa0>
  372b24:	1c10      	adds	r0, r2, #0
  372b26:	a902      	add	r1, sp, #8
  372b28:	f7ff fe12 	bl	372750 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.1>
  372b2c:	e7cd      	b.n	372aca <_ZN12DebugConsoleC1Ev+0xce>
  372b2e:	1c10      	adds	r0, r2, #0
  372b30:	a901      	add	r1, sp, #4
  372b32:	f7ff fe0d 	bl	372750 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.1>
  372b36:	e7df      	b.n	372af8 <_ZN12DebugConsoleC1Ev+0xfc>
  372b38:	00301174 	.word	0x00301174
  372b3c:	fff51f50 	.word	0xfff51f50
  372b40:	00001e88 	.word	0x00001e88
  372b44:	00002550 	.word	0x00002550
  372b48:	fff51f58 	.word	0xfff51f58
  372b4c:	00001bb0 	.word	0x00001bb0
  372b50:	fff51f64 	.word	0xfff51f64
  372b54:	00001e80 	.word	0x00001e80
  372b58:	fff51f6c 	.word	0xfff51f6c
  372b5c:	00000c04 	.word	0x00000c04
  372b60:	fff51f74 	.word	0xfff51f74
  372b64:	000006e4 	.word	0x000006e4
  372b68:	00003280 	.word	0x00003280
