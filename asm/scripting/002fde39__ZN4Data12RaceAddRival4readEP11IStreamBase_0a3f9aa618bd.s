/* _ZN4Data12RaceAddRival4readEP11IStreamBase
 * Data::RaceAddRival::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64710
 * Address: 0x002fde39  Size: 0x16c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::RaceAddRival
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64710
 * Status: analysis listing
 */

002fde38 <_ZN4Data12RaceAddRival4readEP11IStreamBase>:
  2fde38:	b5f0      	push	{r4, r5, r6, r7, lr}
  2fde3a:	4657      	mov	r7, sl
  2fde3c:	4646      	mov	r6, r8
  2fde3e:	b4c0      	push	{r6, r7}
  2fde40:	1d03      	adds	r3, r0, #4
  2fde42:	b083      	sub	sp, #12
  2fde44:	1c04      	adds	r4, r0, #0
  2fde46:	1c0d      	adds	r5, r1, #0
  2fde48:	1c08      	adds	r0, r1, #0
  2fde4a:	1c19      	adds	r1, r3, #0
  2fde4c:	4698      	mov	r8, r3
  2fde4e:	f7cb f907 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fde52:	2301      	movs	r3, #1
  2fde54:	9301      	str	r3, [sp, #4]
  2fde56:	af01      	add	r7, sp, #4
  2fde58:	4e4f      	ldr	r6, [pc, #316]	(2fdf98 <_ZN4Data12RaceAddRival4readEP11IStreamBase+0x160>)
  2fde5a:	783b      	ldrb	r3, [r7, #0]
  2fde5c:	447e      	add	r6, pc
  2fde5e:	2b00      	cmp	r3, #0
  2fde60:	d10f      	bne.n	2fde82 <_ZN4Data12RaceAddRival4readEP11IStreamBase+0x4a>
  2fde62:	4643      	mov	r3, r8
  2fde64:	1de2      	adds	r2, r4, #7
  2fde66:	7810      	ldrb	r0, [r2, #0]
  2fde68:	7819      	ldrb	r1, [r3, #0]
  2fde6a:	4041      	eors	r1, r0
  2fde6c:	7019      	strb	r1, [r3, #0]
  2fde6e:	7810      	ldrb	r0, [r2, #0]
  2fde70:	4041      	eors	r1, r0
  2fde72:	7011      	strb	r1, [r2, #0]
  2fde74:	7818      	ldrb	r0, [r3, #0]
  2fde76:	3a01      	subs	r2, #1
  2fde78:	4041      	eors	r1, r0
  2fde7a:	7019      	strb	r1, [r3, #0]
  2fde7c:	3301      	adds	r3, #1
  2fde7e:	4293      	cmp	r3, r2
  2fde80:	d3f1      	bcc.n	2fde66 <_ZN4Data12RaceAddRival4readEP11IStreamBase+0x2e>
  2fde82:	2308      	movs	r3, #8
  2fde84:	191b      	adds	r3, r3, r4
  2fde86:	1c19      	adds	r1, r3, #0
  2fde88:	1c28      	adds	r0, r5, #0
  2fde8a:	4698      	mov	r8, r3
  2fde8c:	f7cb f8f0 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2fde90:	2301      	movs	r3, #1
  2fde92:	9301      	str	r3, [sp, #4]
  2fde94:	783b      	ldrb	r3, [r7, #0]
  2fde96:	2b00      	cmp	r3, #0
  2fde98:	d110      	bne.n	2fdebc <_ZN4Data12RaceAddRival4readEP11IStreamBase+0x84>
  2fde9a:	1c22      	adds	r2, r4, #0
  2fde9c:	4643      	mov	r3, r8
  2fde9e:	320b      	adds	r2, #11
  2fdea0:	7810      	ldrb	r0, [r2, #0]
  2fdea2:	7819      	ldrb	r1, [r3, #0]
  2fdea4:	4041      	eors	r1, r0
  2fdea6:	7019      	strb	r1, [r3, #0]
  2fdea8:	7810      	ldrb	r0, [r2, #0]
  2fdeaa:	4041      	eors	r1, r0
  2fdeac:	7011      	strb	r1, [r2, #0]
  2fdeae:	7818      	ldrb	r0, [r3, #0]
  2fdeb0:	3a01      	subs	r2, #1
  2fdeb2:	4041      	eors	r1, r0
  2fdeb4:	7019      	strb	r1, [r3, #0]
  2fdeb6:	3301      	adds	r3, #1
  2fdeb8:	4293      	cmp	r3, r2
  2fdeba:	d3f1      	bcc.n	2fdea0 <_ZN4Data12RaceAddRival4readEP11IStreamBase+0x68>
  2fdebc:	68e0      	ldr	r0, [r4, #12]
  2fdebe:	2800      	cmp	r0, #0
  2fdec0:	d001      	beq.n	2fdec6 <_ZN4Data12RaceAddRival4readEP11IStreamBase+0x8e>
  2fdec2:	f783 faa9 	bl	281418 <_ZdaPv>
  2fdec6:	4b35      	ldr	r3, [pc, #212]	(2fdf9c <_ZN4Data12RaceAddRival4readEP11IStreamBase+0x164>)
  2fdec8:	68a0      	ldr	r0, [r4, #8]
  2fdeca:	228c      	movs	r2, #140
  2fdecc:	18f1      	adds	r1, r6, r3
  2fdece:	0112      	lsls	r2, r2, #4
  2fded0:	3001      	adds	r0, #1
  2fded2:	4698      	mov	r8, r3
  2fded4:	2302      	movs	r3, #2
  2fded6:	f783 fb23 	bl	281520 <_Z11CustomAllocjPKcii>
  2fdeda:	68a2      	ldr	r2, [r4, #8]
  2fdedc:	1c01      	adds	r1, r0, #0
  2fdede:	60e0      	str	r0, [r4, #12]
  2fdee0:	2300      	movs	r3, #0
  2fdee2:	1c28      	adds	r0, r5, #0
  2fdee4:	f783 fcd0 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  2fdee8:	68a3      	ldr	r3, [r4, #8]
  2fdeea:	68e2      	ldr	r2, [r4, #12]
  2fdeec:	2100      	movs	r1, #0
  2fdeee:	1c28      	adds	r0, r5, #0
  2fdef0:	54d1      	strb	r1, [r2, r3]
  2fdef2:	2310      	movs	r3, #16
  2fdef4:	191b      	adds	r3, r3, r4
  2fdef6:	1c19      	adds	r1, r3, #0
  2fdef8:	469a      	mov	sl, r3
  2fdefa:	f7cb f8b9 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2fdefe:	2301      	movs	r3, #1
  2fdf00:	9301      	str	r3, [sp, #4]
  2fdf02:	783b      	ldrb	r3, [r7, #0]
  2fdf04:	2b00      	cmp	r3, #0
  2fdf06:	d110      	bne.n	2fdf2a <_ZN4Data12RaceAddRival4readEP11IStreamBase+0xf2>
  2fdf08:	1c22      	adds	r2, r4, #0
  2fdf0a:	4653      	mov	r3, sl
  2fdf0c:	3213      	adds	r2, #19
  2fdf0e:	7810      	ldrb	r0, [r2, #0]
  2fdf10:	7819      	ldrb	r1, [r3, #0]
  2fdf12:	4041      	eors	r1, r0
  2fdf14:	7019      	strb	r1, [r3, #0]
  2fdf16:	7810      	ldrb	r0, [r2, #0]
  2fdf18:	4041      	eors	r1, r0
  2fdf1a:	7011      	strb	r1, [r2, #0]
  2fdf1c:	7818      	ldrb	r0, [r3, #0]
  2fdf1e:	3a01      	subs	r2, #1
  2fdf20:	4041      	eors	r1, r0
  2fdf22:	7019      	strb	r1, [r3, #0]
  2fdf24:	3301      	adds	r3, #1
  2fdf26:	4293      	cmp	r3, r2
  2fdf28:	d3f1      	bcc.n	2fdf0e <_ZN4Data12RaceAddRival4readEP11IStreamBase+0xd6>
  2fdf2a:	6960      	ldr	r0, [r4, #20]
  2fdf2c:	2800      	cmp	r0, #0
  2fdf2e:	d001      	beq.n	2fdf34 <_ZN4Data12RaceAddRival4readEP11IStreamBase+0xfc>
  2fdf30:	f783 fa72 	bl	281418 <_ZdaPv>
  2fdf34:	6920      	ldr	r0, [r4, #16]
  2fdf36:	4643      	mov	r3, r8
  2fdf38:	18f1      	adds	r1, r6, r3
  2fdf3a:	4a19      	ldr	r2, [pc, #100]	(2fdfa0 <_ZN4Data12RaceAddRival4readEP11IStreamBase+0x168>)
  2fdf3c:	2302      	movs	r3, #2
  2fdf3e:	3001      	adds	r0, #1
  2fdf40:	f783 faee 	bl	281520 <_Z11CustomAllocjPKcii>
  2fdf44:	6922      	ldr	r2, [r4, #16]
  2fdf46:	1c01      	adds	r1, r0, #0
  2fdf48:	6160      	str	r0, [r4, #20]
  2fdf4a:	2300      	movs	r3, #0
  2fdf4c:	1c28      	adds	r0, r5, #0
  2fdf4e:	f783 fc9b 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  2fdf52:	6923      	ldr	r3, [r4, #16]
  2fdf54:	6962      	ldr	r2, [r4, #20]
  2fdf56:	1c26      	adds	r6, r4, #0
  2fdf58:	2100      	movs	r1, #0
  2fdf5a:	3618      	adds	r6, #24
  2fdf5c:	54d1      	strb	r1, [r2, r3]
  2fdf5e:	1c28      	adds	r0, r5, #0
  2fdf60:	1c31      	adds	r1, r6, #0
  2fdf62:	f7cb f87d 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fdf66:	2301      	movs	r3, #1
  2fdf68:	9301      	str	r3, [sp, #4]
  2fdf6a:	783b      	ldrb	r3, [r7, #0]
  2fdf6c:	2b00      	cmp	r3, #0
  2fdf6e:	d10e      	bne.n	2fdf8e <_ZN4Data12RaceAddRival4readEP11IStreamBase+0x156>
  2fdf70:	341b      	adds	r4, #27
  2fdf72:	7822      	ldrb	r2, [r4, #0]
  2fdf74:	7833      	ldrb	r3, [r6, #0]
  2fdf76:	4053      	eors	r3, r2
  2fdf78:	7033      	strb	r3, [r6, #0]
  2fdf7a:	7822      	ldrb	r2, [r4, #0]
  2fdf7c:	4053      	eors	r3, r2
  2fdf7e:	7023      	strb	r3, [r4, #0]
  2fdf80:	7832      	ldrb	r2, [r6, #0]
  2fdf82:	3c01      	subs	r4, #1
  2fdf84:	4053      	eors	r3, r2
  2fdf86:	7033      	strb	r3, [r6, #0]
  2fdf88:	3601      	adds	r6, #1
  2fdf8a:	42a6      	cmp	r6, r4
  2fdf8c:	d3f1      	bcc.n	2fdf72 <_ZN4Data12RaceAddRival4readEP11IStreamBase+0x13a>
  2fdf8e:	b003      	add	sp, #12
  2fdf90:	bc0c      	pop	{r2, r3}
  2fdf92:	4690      	mov	r8, r2
  2fdf94:	469a      	mov	sl, r3
  2fdf96:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2fdf98:	00375d28 	.word	0x00375d28
  2fdf9c:	fff48c6c 	.word	0xfff48c6c
  2fdfa0:	000008ca 	.word	0x000008ca
