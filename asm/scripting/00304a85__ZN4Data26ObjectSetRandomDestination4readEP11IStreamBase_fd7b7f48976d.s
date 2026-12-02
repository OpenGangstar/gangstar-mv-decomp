/* _ZN4Data26ObjectSetRandomDestination4readEP11IStreamBase
 * Data::ObjectSetRandomDestination::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46166
 * Address: 0x00304a85  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectSetRandomDestination
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46166
 * Status: analysis listing
 */

00304a84 <_ZN4Data26ObjectSetRandomDestination4readEP11IStreamBase>:
  304a84:	b5f0      	push	{r4, r5, r6, r7, lr}
  304a86:	4647      	mov	r7, r8
  304a88:	b480      	push	{r7}
  304a8a:	1d03      	adds	r3, r0, #4
  304a8c:	b082      	sub	sp, #8
  304a8e:	1c04      	adds	r4, r0, #0
  304a90:	1c0e      	adds	r6, r1, #0
  304a92:	1c08      	adds	r0, r1, #0
  304a94:	1c19      	adds	r1, r3, #0
  304a96:	4698      	mov	r8, r3
  304a98:	f7c4 fae2 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  304a9c:	2301      	movs	r3, #1
  304a9e:	9301      	str	r3, [sp, #4]
  304aa0:	af01      	add	r7, sp, #4
  304aa2:	4d27      	ldr	r5, [pc, #156]	(304b40 <_ZN4Data26ObjectSetRandomDestination4readEP11IStreamBase+0xbc>)
  304aa4:	783b      	ldrb	r3, [r7, #0]
  304aa6:	447d      	add	r5, pc
  304aa8:	2b00      	cmp	r3, #0
  304aaa:	d10f      	bne.n	304acc <_ZN4Data26ObjectSetRandomDestination4readEP11IStreamBase+0x48>
  304aac:	4643      	mov	r3, r8
  304aae:	1de2      	adds	r2, r4, #7
  304ab0:	7810      	ldrb	r0, [r2, #0]
  304ab2:	7819      	ldrb	r1, [r3, #0]
  304ab4:	4041      	eors	r1, r0
  304ab6:	7019      	strb	r1, [r3, #0]
  304ab8:	7810      	ldrb	r0, [r2, #0]
  304aba:	4041      	eors	r1, r0
  304abc:	7011      	strb	r1, [r2, #0]
  304abe:	7818      	ldrb	r0, [r3, #0]
  304ac0:	3a01      	subs	r2, #1
  304ac2:	4041      	eors	r1, r0
  304ac4:	7019      	strb	r1, [r3, #0]
  304ac6:	3301      	adds	r3, #1
  304ac8:	4293      	cmp	r3, r2
  304aca:	d3f1      	bcc.n	304ab0 <_ZN4Data26ObjectSetRandomDestination4readEP11IStreamBase+0x2c>
  304acc:	2308      	movs	r3, #8
  304ace:	191b      	adds	r3, r3, r4
  304ad0:	1c19      	adds	r1, r3, #0
  304ad2:	1c30      	adds	r0, r6, #0
  304ad4:	4698      	mov	r8, r3
  304ad6:	f7c4 facb 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  304ada:	2301      	movs	r3, #1
  304adc:	9301      	str	r3, [sp, #4]
  304ade:	783b      	ldrb	r3, [r7, #0]
  304ae0:	2b00      	cmp	r3, #0
  304ae2:	d110      	bne.n	304b06 <_ZN4Data26ObjectSetRandomDestination4readEP11IStreamBase+0x82>
  304ae4:	1c22      	adds	r2, r4, #0
  304ae6:	4643      	mov	r3, r8
  304ae8:	320b      	adds	r2, #11
  304aea:	7810      	ldrb	r0, [r2, #0]
  304aec:	7819      	ldrb	r1, [r3, #0]
  304aee:	4041      	eors	r1, r0
  304af0:	7019      	strb	r1, [r3, #0]
  304af2:	7810      	ldrb	r0, [r2, #0]
  304af4:	4041      	eors	r1, r0
  304af6:	7011      	strb	r1, [r2, #0]
  304af8:	7818      	ldrb	r0, [r3, #0]
  304afa:	3a01      	subs	r2, #1
  304afc:	4041      	eors	r1, r0
  304afe:	7019      	strb	r1, [r3, #0]
  304b00:	3301      	adds	r3, #1
  304b02:	4293      	cmp	r3, r2
  304b04:	d3f1      	bcc.n	304aea <_ZN4Data26ObjectSetRandomDestination4readEP11IStreamBase+0x66>
  304b06:	68e0      	ldr	r0, [r4, #12]
  304b08:	2800      	cmp	r0, #0
  304b0a:	d001      	beq.n	304b10 <_ZN4Data26ObjectSetRandomDestination4readEP11IStreamBase+0x8c>
  304b0c:	f77c fc84 	bl	281418 <_ZdaPv>
  304b10:	68a0      	ldr	r0, [r4, #8]
  304b12:	490c      	ldr	r1, [pc, #48]	(304b44 <_ZN4Data26ObjectSetRandomDestination4readEP11IStreamBase+0xc0>)
  304b14:	4a0c      	ldr	r2, [pc, #48]	(304b48 <_ZN4Data26ObjectSetRandomDestination4readEP11IStreamBase+0xc4>)
  304b16:	2302      	movs	r3, #2
  304b18:	1869      	adds	r1, r5, r1
  304b1a:	3001      	adds	r0, #1
  304b1c:	f77c fd00 	bl	281520 <_Z11CustomAllocjPKcii>
  304b20:	68a2      	ldr	r2, [r4, #8]
  304b22:	1c01      	adds	r1, r0, #0
  304b24:	60e0      	str	r0, [r4, #12]
  304b26:	2300      	movs	r3, #0
  304b28:	1c30      	adds	r0, r6, #0
  304b2a:	f77c fead 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  304b2e:	68e2      	ldr	r2, [r4, #12]
  304b30:	68a3      	ldr	r3, [r4, #8]
  304b32:	2100      	movs	r1, #0
  304b34:	b002      	add	sp, #8
  304b36:	54d1      	strb	r1, [r2, r3]
  304b38:	bc04      	pop	{r2}
  304b3a:	4690      	mov	r8, r2
  304b3c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  304b3e:	46c0      	nop			(mov r8, r8)
  304b40:	0036f0de 	.word	0x0036f0de
  304b44:	fff48c6c 	.word	0xfff48c6c
  304b48:	0000082b 	.word	0x0000082b
