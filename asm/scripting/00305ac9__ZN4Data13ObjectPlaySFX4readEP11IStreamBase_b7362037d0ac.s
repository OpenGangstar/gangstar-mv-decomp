/* _ZN4Data13ObjectPlaySFX4readEP11IStreamBase
 * Data::ObjectPlaySFX::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55651
 * Address: 0x00305ac9  Size: 0x100
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectPlaySFX
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55651
 * Status: analysis listing
 */

00305ac8 <_ZN4Data13ObjectPlaySFX4readEP11IStreamBase>:
  305ac8:	b5f0      	push	{r4, r5, r6, r7, lr}
  305aca:	4647      	mov	r7, r8
  305acc:	b480      	push	{r7}
  305ace:	1d03      	adds	r3, r0, #4
  305ad0:	b082      	sub	sp, #8
  305ad2:	1c04      	adds	r4, r0, #0
  305ad4:	1c0d      	adds	r5, r1, #0
  305ad6:	1c08      	adds	r0, r1, #0
  305ad8:	1c19      	adds	r1, r3, #0
  305ada:	4698      	mov	r8, r3
  305adc:	f7c3 fac0 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  305ae0:	2301      	movs	r3, #1
  305ae2:	9301      	str	r3, [sp, #4]
  305ae4:	af01      	add	r7, sp, #4
  305ae6:	4e35      	ldr	r6, [pc, #212]	(305bbc <_ZN4Data13ObjectPlaySFX4readEP11IStreamBase+0xf4>)
  305ae8:	783b      	ldrb	r3, [r7, #0]
  305aea:	447e      	add	r6, pc
  305aec:	2b00      	cmp	r3, #0
  305aee:	d10f      	bne.n	305b10 <_ZN4Data13ObjectPlaySFX4readEP11IStreamBase+0x48>
  305af0:	4643      	mov	r3, r8
  305af2:	1de2      	adds	r2, r4, #7
  305af4:	7810      	ldrb	r0, [r2, #0]
  305af6:	7819      	ldrb	r1, [r3, #0]
  305af8:	4041      	eors	r1, r0
  305afa:	7019      	strb	r1, [r3, #0]
  305afc:	7810      	ldrb	r0, [r2, #0]
  305afe:	4041      	eors	r1, r0
  305b00:	7011      	strb	r1, [r2, #0]
  305b02:	7818      	ldrb	r0, [r3, #0]
  305b04:	3a01      	subs	r2, #1
  305b06:	4041      	eors	r1, r0
  305b08:	7019      	strb	r1, [r3, #0]
  305b0a:	3301      	adds	r3, #1
  305b0c:	4293      	cmp	r3, r2
  305b0e:	d3f1      	bcc.n	305af4 <_ZN4Data13ObjectPlaySFX4readEP11IStreamBase+0x2c>
  305b10:	2308      	movs	r3, #8
  305b12:	191b      	adds	r3, r3, r4
  305b14:	1c19      	adds	r1, r3, #0
  305b16:	1c28      	adds	r0, r5, #0
  305b18:	4698      	mov	r8, r3
  305b1a:	f7c3 faa1 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  305b1e:	2301      	movs	r3, #1
  305b20:	9301      	str	r3, [sp, #4]
  305b22:	783b      	ldrb	r3, [r7, #0]
  305b24:	2b00      	cmp	r3, #0
  305b26:	d110      	bne.n	305b4a <_ZN4Data13ObjectPlaySFX4readEP11IStreamBase+0x82>
  305b28:	1c22      	adds	r2, r4, #0
  305b2a:	4643      	mov	r3, r8
  305b2c:	320b      	adds	r2, #11
  305b2e:	7810      	ldrb	r0, [r2, #0]
  305b30:	7819      	ldrb	r1, [r3, #0]
  305b32:	4041      	eors	r1, r0
  305b34:	7019      	strb	r1, [r3, #0]
  305b36:	7810      	ldrb	r0, [r2, #0]
  305b38:	4041      	eors	r1, r0
  305b3a:	7011      	strb	r1, [r2, #0]
  305b3c:	7818      	ldrb	r0, [r3, #0]
  305b3e:	3a01      	subs	r2, #1
  305b40:	4041      	eors	r1, r0
  305b42:	7019      	strb	r1, [r3, #0]
  305b44:	3301      	adds	r3, #1
  305b46:	4293      	cmp	r3, r2
  305b48:	d3f1      	bcc.n	305b2e <_ZN4Data13ObjectPlaySFX4readEP11IStreamBase+0x66>
  305b4a:	230c      	movs	r3, #12
  305b4c:	191b      	adds	r3, r3, r4
  305b4e:	1c19      	adds	r1, r3, #0
  305b50:	1c28      	adds	r0, r5, #0
  305b52:	4698      	mov	r8, r3
  305b54:	f7c3 fa8c 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  305b58:	2301      	movs	r3, #1
  305b5a:	9301      	str	r3, [sp, #4]
  305b5c:	783b      	ldrb	r3, [r7, #0]
  305b5e:	2b00      	cmp	r3, #0
  305b60:	d110      	bne.n	305b84 <_ZN4Data13ObjectPlaySFX4readEP11IStreamBase+0xbc>
  305b62:	1c22      	adds	r2, r4, #0
  305b64:	4643      	mov	r3, r8
  305b66:	320f      	adds	r2, #15
  305b68:	7810      	ldrb	r0, [r2, #0]
  305b6a:	7819      	ldrb	r1, [r3, #0]
  305b6c:	4041      	eors	r1, r0
  305b6e:	7019      	strb	r1, [r3, #0]
  305b70:	7810      	ldrb	r0, [r2, #0]
  305b72:	4041      	eors	r1, r0
  305b74:	7011      	strb	r1, [r2, #0]
  305b76:	7818      	ldrb	r0, [r3, #0]
  305b78:	3a01      	subs	r2, #1
  305b7a:	4041      	eors	r1, r0
  305b7c:	7019      	strb	r1, [r3, #0]
  305b7e:	3301      	adds	r3, #1
  305b80:	4293      	cmp	r3, r2
  305b82:	d3f1      	bcc.n	305b68 <_ZN4Data13ObjectPlaySFX4readEP11IStreamBase+0xa0>
  305b84:	6920      	ldr	r0, [r4, #16]
  305b86:	2800      	cmp	r0, #0
  305b88:	d001      	beq.n	305b8e <_ZN4Data13ObjectPlaySFX4readEP11IStreamBase+0xc6>
  305b8a:	f77b fc45 	bl	281418 <_ZdaPv>
  305b8e:	68e0      	ldr	r0, [r4, #12]
  305b90:	490b      	ldr	r1, [pc, #44]	(305bc0 <_ZN4Data13ObjectPlaySFX4readEP11IStreamBase+0xf8>)
  305b92:	4a0c      	ldr	r2, [pc, #48]	(305bc4 <_ZN4Data13ObjectPlaySFX4readEP11IStreamBase+0xfc>)
  305b94:	2302      	movs	r3, #2
  305b96:	1871      	adds	r1, r6, r1
  305b98:	3001      	adds	r0, #1
  305b9a:	f77b fcc1 	bl	281520 <_Z11CustomAllocjPKcii>
  305b9e:	68e2      	ldr	r2, [r4, #12]
  305ba0:	1c01      	adds	r1, r0, #0
  305ba2:	6120      	str	r0, [r4, #16]
  305ba4:	2300      	movs	r3, #0
  305ba6:	1c28      	adds	r0, r5, #0
  305ba8:	f77b fe6e 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  305bac:	6922      	ldr	r2, [r4, #16]
  305bae:	68e3      	ldr	r3, [r4, #12]
  305bb0:	2100      	movs	r1, #0
  305bb2:	b002      	add	sp, #8
  305bb4:	54d1      	strb	r1, [r2, r3]
  305bb6:	bc04      	pop	{r2}
  305bb8:	4690      	mov	r8, r2
  305bba:	bdf0      	pop	{r4, r5, r6, r7, pc}
  305bbc:	0036e09a 	.word	0x0036e09a
  305bc0:	fff48c6c 	.word	0xfff48c6c
  305bc4:	00000796 	.word	0x00000796
