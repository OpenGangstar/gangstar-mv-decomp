/* _ZN4Data9ActorStop4readEP11IStreamBase
 * Data::ActorStop::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65754
 * Address: 0x00302a01  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStop
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65754
 * Status: analysis listing
 */

00302a00 <_ZN4Data9ActorStop4readEP11IStreamBase>:
  302a00:	b5f0      	push	{r4, r5, r6, r7, lr}
  302a02:	4647      	mov	r7, r8
  302a04:	b480      	push	{r7}
  302a06:	1d03      	adds	r3, r0, #4
  302a08:	b082      	sub	sp, #8
  302a0a:	1c04      	adds	r4, r0, #0
  302a0c:	1c0e      	adds	r6, r1, #0
  302a0e:	1c08      	adds	r0, r1, #0
  302a10:	1c19      	adds	r1, r3, #0
  302a12:	4698      	mov	r8, r3
  302a14:	f7c6 fb24 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  302a18:	2301      	movs	r3, #1
  302a1a:	9301      	str	r3, [sp, #4]
  302a1c:	af01      	add	r7, sp, #4
  302a1e:	4d27      	ldr	r5, [pc, #156]	(302abc <_ZN4Data9ActorStop4readEP11IStreamBase+0xbc>)
  302a20:	783b      	ldrb	r3, [r7, #0]
  302a22:	447d      	add	r5, pc
  302a24:	2b00      	cmp	r3, #0
  302a26:	d10f      	bne.n	302a48 <_ZN4Data9ActorStop4readEP11IStreamBase+0x48>
  302a28:	4643      	mov	r3, r8
  302a2a:	1de2      	adds	r2, r4, #7
  302a2c:	7810      	ldrb	r0, [r2, #0]
  302a2e:	7819      	ldrb	r1, [r3, #0]
  302a30:	4041      	eors	r1, r0
  302a32:	7019      	strb	r1, [r3, #0]
  302a34:	7810      	ldrb	r0, [r2, #0]
  302a36:	4041      	eors	r1, r0
  302a38:	7011      	strb	r1, [r2, #0]
  302a3a:	7818      	ldrb	r0, [r3, #0]
  302a3c:	3a01      	subs	r2, #1
  302a3e:	4041      	eors	r1, r0
  302a40:	7019      	strb	r1, [r3, #0]
  302a42:	3301      	adds	r3, #1
  302a44:	4293      	cmp	r3, r2
  302a46:	d3f1      	bcc.n	302a2c <_ZN4Data9ActorStop4readEP11IStreamBase+0x2c>
  302a48:	2308      	movs	r3, #8
  302a4a:	191b      	adds	r3, r3, r4
  302a4c:	1c19      	adds	r1, r3, #0
  302a4e:	1c30      	adds	r0, r6, #0
  302a50:	4698      	mov	r8, r3
  302a52:	f7c6 fb0d 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  302a56:	2301      	movs	r3, #1
  302a58:	9301      	str	r3, [sp, #4]
  302a5a:	783b      	ldrb	r3, [r7, #0]
  302a5c:	2b00      	cmp	r3, #0
  302a5e:	d110      	bne.n	302a82 <_ZN4Data9ActorStop4readEP11IStreamBase+0x82>
  302a60:	1c22      	adds	r2, r4, #0
  302a62:	4643      	mov	r3, r8
  302a64:	320b      	adds	r2, #11
  302a66:	7810      	ldrb	r0, [r2, #0]
  302a68:	7819      	ldrb	r1, [r3, #0]
  302a6a:	4041      	eors	r1, r0
  302a6c:	7019      	strb	r1, [r3, #0]
  302a6e:	7810      	ldrb	r0, [r2, #0]
  302a70:	4041      	eors	r1, r0
  302a72:	7011      	strb	r1, [r2, #0]
  302a74:	7818      	ldrb	r0, [r3, #0]
  302a76:	3a01      	subs	r2, #1
  302a78:	4041      	eors	r1, r0
  302a7a:	7019      	strb	r1, [r3, #0]
  302a7c:	3301      	adds	r3, #1
  302a7e:	4293      	cmp	r3, r2
  302a80:	d3f1      	bcc.n	302a66 <_ZN4Data9ActorStop4readEP11IStreamBase+0x66>
  302a82:	68e0      	ldr	r0, [r4, #12]
  302a84:	2800      	cmp	r0, #0
  302a86:	d001      	beq.n	302a8c <_ZN4Data9ActorStop4readEP11IStreamBase+0x8c>
  302a88:	f77e fcc6 	bl	281418 <_ZdaPv>
  302a8c:	68a0      	ldr	r0, [r4, #8]
  302a8e:	490c      	ldr	r1, [pc, #48]	(302ac0 <_ZN4Data9ActorStop4readEP11IStreamBase+0xc0>)
  302a90:	4a0c      	ldr	r2, [pc, #48]	(302ac4 <_ZN4Data9ActorStop4readEP11IStreamBase+0xc4>)
  302a92:	2302      	movs	r3, #2
  302a94:	1869      	adds	r1, r5, r1
  302a96:	3001      	adds	r0, #1
  302a98:	f77e fd42 	bl	281520 <_Z11CustomAllocjPKcii>
  302a9c:	68a2      	ldr	r2, [r4, #8]
  302a9e:	1c01      	adds	r1, r0, #0
  302aa0:	60e0      	str	r0, [r4, #12]
  302aa2:	2300      	movs	r3, #0
  302aa4:	1c30      	adds	r0, r6, #0
  302aa6:	f77e feef 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  302aaa:	68e2      	ldr	r2, [r4, #12]
  302aac:	68a3      	ldr	r3, [r4, #8]
  302aae:	2100      	movs	r1, #0
  302ab0:	b002      	add	sp, #8
  302ab2:	54d1      	strb	r1, [r2, r3]
  302ab4:	bc04      	pop	{r2}
  302ab6:	4690      	mov	r8, r2
  302ab8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  302aba:	46c0      	nop			(mov r8, r8)
  302abc:	00371162 	.word	0x00371162
  302ac0:	fff48c6c 	.word	0xfff48c6c
  302ac4:	0000049e 	.word	0x0000049e
