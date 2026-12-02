/* _ZN4Data17VehicleStartChase4readEP11IStreamBase
 * Data::VehicleStartChase::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69076
 * Address: 0x0030396d  Size: 0x13c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleStartChase
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69076
 * Status: analysis listing
 */

0030396c <_ZN4Data17VehicleStartChase4readEP11IStreamBase>:
  30396c:	b5f0      	push	{r4, r5, r6, r7, lr}
  30396e:	4657      	mov	r7, sl
  303970:	4646      	mov	r6, r8
  303972:	b4c0      	push	{r6, r7}
  303974:	1d03      	adds	r3, r0, #4
  303976:	b083      	sub	sp, #12
  303978:	1c04      	adds	r4, r0, #0
  30397a:	1c0d      	adds	r5, r1, #0
  30397c:	1c08      	adds	r0, r1, #0
  30397e:	1c19      	adds	r1, r3, #0
  303980:	4698      	mov	r8, r3
  303982:	f7c5 fb6d 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  303986:	2301      	movs	r3, #1
  303988:	9301      	str	r3, [sp, #4]
  30398a:	af01      	add	r7, sp, #4
  30398c:	4e42      	ldr	r6, [pc, #264]	(303a98 <_ZN4Data17VehicleStartChase4readEP11IStreamBase+0x12c>)
  30398e:	783b      	ldrb	r3, [r7, #0]
  303990:	447e      	add	r6, pc
  303992:	2b00      	cmp	r3, #0
  303994:	d10f      	bne.n	3039b6 <_ZN4Data17VehicleStartChase4readEP11IStreamBase+0x4a>
  303996:	4643      	mov	r3, r8
  303998:	1de2      	adds	r2, r4, #7
  30399a:	7810      	ldrb	r0, [r2, #0]
  30399c:	7819      	ldrb	r1, [r3, #0]
  30399e:	4041      	eors	r1, r0
  3039a0:	7019      	strb	r1, [r3, #0]
  3039a2:	7810      	ldrb	r0, [r2, #0]
  3039a4:	4041      	eors	r1, r0
  3039a6:	7011      	strb	r1, [r2, #0]
  3039a8:	7818      	ldrb	r0, [r3, #0]
  3039aa:	3a01      	subs	r2, #1
  3039ac:	4041      	eors	r1, r0
  3039ae:	7019      	strb	r1, [r3, #0]
  3039b0:	3301      	adds	r3, #1
  3039b2:	4293      	cmp	r3, r2
  3039b4:	d3f1      	bcc.n	30399a <_ZN4Data17VehicleStartChase4readEP11IStreamBase+0x2e>
  3039b6:	2308      	movs	r3, #8
  3039b8:	191b      	adds	r3, r3, r4
  3039ba:	1c19      	adds	r1, r3, #0
  3039bc:	1c28      	adds	r0, r5, #0
  3039be:	4698      	mov	r8, r3
  3039c0:	f7c5 fb56 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3039c4:	2301      	movs	r3, #1
  3039c6:	9301      	str	r3, [sp, #4]
  3039c8:	783b      	ldrb	r3, [r7, #0]
  3039ca:	2b00      	cmp	r3, #0
  3039cc:	d110      	bne.n	3039f0 <_ZN4Data17VehicleStartChase4readEP11IStreamBase+0x84>
  3039ce:	1c22      	adds	r2, r4, #0
  3039d0:	4643      	mov	r3, r8
  3039d2:	320b      	adds	r2, #11
  3039d4:	7810      	ldrb	r0, [r2, #0]
  3039d6:	7819      	ldrb	r1, [r3, #0]
  3039d8:	4041      	eors	r1, r0
  3039da:	7019      	strb	r1, [r3, #0]
  3039dc:	7810      	ldrb	r0, [r2, #0]
  3039de:	4041      	eors	r1, r0
  3039e0:	7011      	strb	r1, [r2, #0]
  3039e2:	7818      	ldrb	r0, [r3, #0]
  3039e4:	3a01      	subs	r2, #1
  3039e6:	4041      	eors	r1, r0
  3039e8:	7019      	strb	r1, [r3, #0]
  3039ea:	3301      	adds	r3, #1
  3039ec:	4293      	cmp	r3, r2
  3039ee:	d3f1      	bcc.n	3039d4 <_ZN4Data17VehicleStartChase4readEP11IStreamBase+0x68>
  3039f0:	68e0      	ldr	r0, [r4, #12]
  3039f2:	2800      	cmp	r0, #0
  3039f4:	d001      	beq.n	3039fa <_ZN4Data17VehicleStartChase4readEP11IStreamBase+0x8e>
  3039f6:	f77d fd0f 	bl	281418 <_ZdaPv>
  3039fa:	4b28      	ldr	r3, [pc, #160]	(303a9c <_ZN4Data17VehicleStartChase4readEP11IStreamBase+0x130>)
  3039fc:	68a0      	ldr	r0, [r4, #8]
  3039fe:	4a28      	ldr	r2, [pc, #160]	(303aa0 <_ZN4Data17VehicleStartChase4readEP11IStreamBase+0x134>)
  303a00:	18f1      	adds	r1, r6, r3
  303a02:	3001      	adds	r0, #1
  303a04:	4698      	mov	r8, r3
  303a06:	2302      	movs	r3, #2
  303a08:	f77d fd8a 	bl	281520 <_Z11CustomAllocjPKcii>
  303a0c:	68a2      	ldr	r2, [r4, #8]
  303a0e:	1c01      	adds	r1, r0, #0
  303a10:	60e0      	str	r0, [r4, #12]
  303a12:	2300      	movs	r3, #0
  303a14:	1c28      	adds	r0, r5, #0
  303a16:	f77d ff37 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  303a1a:	68a3      	ldr	r3, [r4, #8]
  303a1c:	68e2      	ldr	r2, [r4, #12]
  303a1e:	2100      	movs	r1, #0
  303a20:	1c28      	adds	r0, r5, #0
  303a22:	54d1      	strb	r1, [r2, r3]
  303a24:	2310      	movs	r3, #16
  303a26:	191b      	adds	r3, r3, r4
  303a28:	1c19      	adds	r1, r3, #0
  303a2a:	469a      	mov	sl, r3
  303a2c:	f7c5 fb20 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  303a30:	2301      	movs	r3, #1
  303a32:	9301      	str	r3, [sp, #4]
  303a34:	783b      	ldrb	r3, [r7, #0]
  303a36:	2b00      	cmp	r3, #0
  303a38:	d110      	bne.n	303a5c <_ZN4Data17VehicleStartChase4readEP11IStreamBase+0xf0>
  303a3a:	1c22      	adds	r2, r4, #0
  303a3c:	4653      	mov	r3, sl
  303a3e:	3213      	adds	r2, #19
  303a40:	7810      	ldrb	r0, [r2, #0]
  303a42:	7819      	ldrb	r1, [r3, #0]
  303a44:	4041      	eors	r1, r0
  303a46:	7019      	strb	r1, [r3, #0]
  303a48:	7810      	ldrb	r0, [r2, #0]
  303a4a:	4041      	eors	r1, r0
  303a4c:	7011      	strb	r1, [r2, #0]
  303a4e:	7818      	ldrb	r0, [r3, #0]
  303a50:	3a01      	subs	r2, #1
  303a52:	4041      	eors	r1, r0
  303a54:	7019      	strb	r1, [r3, #0]
  303a56:	3301      	adds	r3, #1
  303a58:	4293      	cmp	r3, r2
  303a5a:	d3f1      	bcc.n	303a40 <_ZN4Data17VehicleStartChase4readEP11IStreamBase+0xd4>
  303a5c:	6960      	ldr	r0, [r4, #20]
  303a5e:	2800      	cmp	r0, #0
  303a60:	d001      	beq.n	303a66 <_ZN4Data17VehicleStartChase4readEP11IStreamBase+0xfa>
  303a62:	f77d fcd9 	bl	281418 <_ZdaPv>
  303a66:	6920      	ldr	r0, [r4, #16]
  303a68:	4643      	mov	r3, r8
  303a6a:	18f1      	adds	r1, r6, r3
  303a6c:	4a0d      	ldr	r2, [pc, #52]	(303aa4 <_ZN4Data17VehicleStartChase4readEP11IStreamBase+0x138>)
  303a6e:	2302      	movs	r3, #2
  303a70:	3001      	adds	r0, #1
  303a72:	f77d fd55 	bl	281520 <_Z11CustomAllocjPKcii>
  303a76:	6922      	ldr	r2, [r4, #16]
  303a78:	1c01      	adds	r1, r0, #0
  303a7a:	6160      	str	r0, [r4, #20]
  303a7c:	2300      	movs	r3, #0
  303a7e:	1c28      	adds	r0, r5, #0
  303a80:	f77d ff02 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  303a84:	6962      	ldr	r2, [r4, #20]
  303a86:	6923      	ldr	r3, [r4, #16]
  303a88:	2100      	movs	r1, #0
  303a8a:	b003      	add	sp, #12
  303a8c:	54d1      	strb	r1, [r2, r3]
  303a8e:	bc0c      	pop	{r2, r3}
  303a90:	4690      	mov	r8, r2
  303a92:	469a      	mov	sl, r3
  303a94:	bdf0      	pop	{r4, r5, r6, r7, pc}
  303a96:	46c0      	nop			(mov r8, r8)
  303a98:	003701f4 	.word	0x003701f4
  303a9c:	fff48c6c 	.word	0xfff48c6c
  303aa0:	00000c02 	.word	0x00000c02
  303aa4:	00000c0c 	.word	0x00000c0c
