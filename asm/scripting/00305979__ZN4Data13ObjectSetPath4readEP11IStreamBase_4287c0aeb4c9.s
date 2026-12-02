/* _ZN4Data13ObjectSetPath4readEP11IStreamBase
 * Data::ObjectSetPath::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71473
 * Address: 0x00305979  Size: 0x144
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectSetPath
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71473
 * Status: analysis listing
 */

00305978 <_ZN4Data13ObjectSetPath4readEP11IStreamBase>:
  305978:	b5f0      	push	{r4, r5, r6, r7, lr}
  30597a:	4657      	mov	r7, sl
  30597c:	4646      	mov	r6, r8
  30597e:	b4c0      	push	{r6, r7}
  305980:	1d03      	adds	r3, r0, #4
  305982:	b083      	sub	sp, #12
  305984:	1c04      	adds	r4, r0, #0
  305986:	1c0d      	adds	r5, r1, #0
  305988:	1c08      	adds	r0, r1, #0
  30598a:	1c19      	adds	r1, r3, #0
  30598c:	4698      	mov	r8, r3
  30598e:	f7c3 fb67 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  305992:	2301      	movs	r3, #1
  305994:	9301      	str	r3, [sp, #4]
  305996:	af01      	add	r7, sp, #4
  305998:	4e44      	ldr	r6, [pc, #272]	(305aac <_ZN4Data13ObjectSetPath4readEP11IStreamBase+0x134>)
  30599a:	783b      	ldrb	r3, [r7, #0]
  30599c:	447e      	add	r6, pc
  30599e:	2b00      	cmp	r3, #0
  3059a0:	d10f      	bne.n	3059c2 <_ZN4Data13ObjectSetPath4readEP11IStreamBase+0x4a>
  3059a2:	4643      	mov	r3, r8
  3059a4:	1de2      	adds	r2, r4, #7
  3059a6:	7810      	ldrb	r0, [r2, #0]
  3059a8:	7819      	ldrb	r1, [r3, #0]
  3059aa:	4041      	eors	r1, r0
  3059ac:	7019      	strb	r1, [r3, #0]
  3059ae:	7810      	ldrb	r0, [r2, #0]
  3059b0:	4041      	eors	r1, r0
  3059b2:	7011      	strb	r1, [r2, #0]
  3059b4:	7818      	ldrb	r0, [r3, #0]
  3059b6:	3a01      	subs	r2, #1
  3059b8:	4041      	eors	r1, r0
  3059ba:	7019      	strb	r1, [r3, #0]
  3059bc:	3301      	adds	r3, #1
  3059be:	4293      	cmp	r3, r2
  3059c0:	d3f1      	bcc.n	3059a6 <_ZN4Data13ObjectSetPath4readEP11IStreamBase+0x2e>
  3059c2:	1c21      	adds	r1, r4, #0
  3059c4:	3108      	adds	r1, #8
  3059c6:	1c28      	adds	r0, r5, #0
  3059c8:	f7e5 fc5a 	bl	2eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>
  3059cc:	230c      	movs	r3, #12
  3059ce:	191b      	adds	r3, r3, r4
  3059d0:	1c19      	adds	r1, r3, #0
  3059d2:	1c28      	adds	r0, r5, #0
  3059d4:	4698      	mov	r8, r3
  3059d6:	f7c3 fb4b 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3059da:	2301      	movs	r3, #1
  3059dc:	9301      	str	r3, [sp, #4]
  3059de:	783b      	ldrb	r3, [r7, #0]
  3059e0:	2b00      	cmp	r3, #0
  3059e2:	d110      	bne.n	305a06 <_ZN4Data13ObjectSetPath4readEP11IStreamBase+0x8e>
  3059e4:	1c22      	adds	r2, r4, #0
  3059e6:	4643      	mov	r3, r8
  3059e8:	320f      	adds	r2, #15
  3059ea:	7810      	ldrb	r0, [r2, #0]
  3059ec:	7819      	ldrb	r1, [r3, #0]
  3059ee:	4041      	eors	r1, r0
  3059f0:	7019      	strb	r1, [r3, #0]
  3059f2:	7810      	ldrb	r0, [r2, #0]
  3059f4:	4041      	eors	r1, r0
  3059f6:	7011      	strb	r1, [r2, #0]
  3059f8:	7818      	ldrb	r0, [r3, #0]
  3059fa:	3a01      	subs	r2, #1
  3059fc:	4041      	eors	r1, r0
  3059fe:	7019      	strb	r1, [r3, #0]
  305a00:	3301      	adds	r3, #1
  305a02:	4293      	cmp	r3, r2
  305a04:	d3f1      	bcc.n	3059ea <_ZN4Data13ObjectSetPath4readEP11IStreamBase+0x72>
  305a06:	6920      	ldr	r0, [r4, #16]
  305a08:	2800      	cmp	r0, #0
  305a0a:	d001      	beq.n	305a10 <_ZN4Data13ObjectSetPath4readEP11IStreamBase+0x98>
  305a0c:	f77b fd04 	bl	281418 <_ZdaPv>
  305a10:	4b27      	ldr	r3, [pc, #156]	(305ab0 <_ZN4Data13ObjectSetPath4readEP11IStreamBase+0x138>)
  305a12:	68e0      	ldr	r0, [r4, #12]
  305a14:	4a27      	ldr	r2, [pc, #156]	(305ab4 <_ZN4Data13ObjectSetPath4readEP11IStreamBase+0x13c>)
  305a16:	18f1      	adds	r1, r6, r3
  305a18:	3001      	adds	r0, #1
  305a1a:	4698      	mov	r8, r3
  305a1c:	2302      	movs	r3, #2
  305a1e:	f77b fd7f 	bl	281520 <_Z11CustomAllocjPKcii>
  305a22:	68e2      	ldr	r2, [r4, #12]
  305a24:	1c01      	adds	r1, r0, #0
  305a26:	6120      	str	r0, [r4, #16]
  305a28:	2300      	movs	r3, #0
  305a2a:	1c28      	adds	r0, r5, #0
  305a2c:	f77b ff2c 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  305a30:	68e3      	ldr	r3, [r4, #12]
  305a32:	6922      	ldr	r2, [r4, #16]
  305a34:	2100      	movs	r1, #0
  305a36:	1c28      	adds	r0, r5, #0
  305a38:	54d1      	strb	r1, [r2, r3]
  305a3a:	2314      	movs	r3, #20
  305a3c:	191b      	adds	r3, r3, r4
  305a3e:	1c19      	adds	r1, r3, #0
  305a40:	469a      	mov	sl, r3
  305a42:	f7c3 fb15 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  305a46:	2301      	movs	r3, #1
  305a48:	9301      	str	r3, [sp, #4]
  305a4a:	783b      	ldrb	r3, [r7, #0]
  305a4c:	2b00      	cmp	r3, #0
  305a4e:	d110      	bne.n	305a72 <_ZN4Data13ObjectSetPath4readEP11IStreamBase+0xfa>
  305a50:	1c22      	adds	r2, r4, #0
  305a52:	4653      	mov	r3, sl
  305a54:	3217      	adds	r2, #23
  305a56:	7810      	ldrb	r0, [r2, #0]
  305a58:	7819      	ldrb	r1, [r3, #0]
  305a5a:	4041      	eors	r1, r0
  305a5c:	7019      	strb	r1, [r3, #0]
  305a5e:	7810      	ldrb	r0, [r2, #0]
  305a60:	4041      	eors	r1, r0
  305a62:	7011      	strb	r1, [r2, #0]
  305a64:	7818      	ldrb	r0, [r3, #0]
  305a66:	3a01      	subs	r2, #1
  305a68:	4041      	eors	r1, r0
  305a6a:	7019      	strb	r1, [r3, #0]
  305a6c:	3301      	adds	r3, #1
  305a6e:	4293      	cmp	r3, r2
  305a70:	d3f1      	bcc.n	305a56 <_ZN4Data13ObjectSetPath4readEP11IStreamBase+0xde>
  305a72:	69a0      	ldr	r0, [r4, #24]
  305a74:	2800      	cmp	r0, #0
  305a76:	d001      	beq.n	305a7c <_ZN4Data13ObjectSetPath4readEP11IStreamBase+0x104>
  305a78:	f77b fcce 	bl	281418 <_ZdaPv>
  305a7c:	6960      	ldr	r0, [r4, #20]
  305a7e:	4643      	mov	r3, r8
  305a80:	18f1      	adds	r1, r6, r3
  305a82:	4a0d      	ldr	r2, [pc, #52]	(305ab8 <_ZN4Data13ObjectSetPath4readEP11IStreamBase+0x140>)
  305a84:	2302      	movs	r3, #2
  305a86:	3001      	adds	r0, #1
  305a88:	f77b fd4a 	bl	281520 <_Z11CustomAllocjPKcii>
  305a8c:	6962      	ldr	r2, [r4, #20]
  305a8e:	1c01      	adds	r1, r0, #0
  305a90:	61a0      	str	r0, [r4, #24]
  305a92:	2300      	movs	r3, #0
  305a94:	1c28      	adds	r0, r5, #0
  305a96:	f77b fef7 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  305a9a:	69a2      	ldr	r2, [r4, #24]
  305a9c:	6963      	ldr	r3, [r4, #20]
  305a9e:	2100      	movs	r1, #0
  305aa0:	b003      	add	sp, #12
  305aa2:	54d1      	strb	r1, [r2, r3]
  305aa4:	bc0c      	pop	{r2, r3}
  305aa6:	4690      	mov	r8, r2
  305aa8:	469a      	mov	sl, r3
  305aaa:	bdf0      	pop	{r4, r5, r6, r7, pc}
  305aac:	0036e1e8 	.word	0x0036e1e8
  305ab0:	fff48c6c 	.word	0xfff48c6c
  305ab4:	000007f7 	.word	0x000007f7
  305ab8:	00000801 	.word	0x00000801
