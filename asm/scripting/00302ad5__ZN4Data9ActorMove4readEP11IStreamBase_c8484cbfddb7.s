/* _ZN4Data9ActorMove4readEP11IStreamBase
 * Data::ActorMove::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60812
 * Address: 0x00302ad5  Size: 0x140
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorMove
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60812
 * Status: analysis listing
 */

00302ad4 <_ZN4Data9ActorMove4readEP11IStreamBase>:
  302ad4:	b5f0      	push	{r4, r5, r6, r7, lr}
  302ad6:	4647      	mov	r7, r8
  302ad8:	b480      	push	{r7}
  302ada:	1d04      	adds	r4, r0, #4
  302adc:	b082      	sub	sp, #8
  302ade:	1c05      	adds	r5, r0, #0
  302ae0:	1c0e      	adds	r6, r1, #0
  302ae2:	1c08      	adds	r0, r1, #0
  302ae4:	1c21      	adds	r1, r4, #0
  302ae6:	f7c6 fabb 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  302aea:	2301      	movs	r3, #1
  302aec:	aa01      	add	r2, sp, #4
  302aee:	9301      	str	r3, [sp, #4]
  302af0:	4f46      	ldr	r7, [pc, #280]	(302c0c <_ZN4Data9ActorMove4readEP11IStreamBase+0x138>)
  302af2:	7813      	ldrb	r3, [r2, #0]
  302af4:	4690      	mov	r8, r2
  302af6:	447f      	add	r7, pc
  302af8:	2b00      	cmp	r3, #0
  302afa:	d10e      	bne.n	302b1a <_ZN4Data9ActorMove4readEP11IStreamBase+0x46>
  302afc:	1deb      	adds	r3, r5, #7
  302afe:	7819      	ldrb	r1, [r3, #0]
  302b00:	7822      	ldrb	r2, [r4, #0]
  302b02:	404a      	eors	r2, r1
  302b04:	7022      	strb	r2, [r4, #0]
  302b06:	7819      	ldrb	r1, [r3, #0]
  302b08:	404a      	eors	r2, r1
  302b0a:	701a      	strb	r2, [r3, #0]
  302b0c:	7821      	ldrb	r1, [r4, #0]
  302b0e:	3b01      	subs	r3, #1
  302b10:	404a      	eors	r2, r1
  302b12:	7022      	strb	r2, [r4, #0]
  302b14:	3401      	adds	r4, #1
  302b16:	429c      	cmp	r4, r3
  302b18:	d3f1      	bcc.n	302afe <_ZN4Data9ActorMove4readEP11IStreamBase+0x2a>
  302b1a:	6833      	ldr	r3, [r6, #0]
  302b1c:	1c2c      	adds	r4, r5, #0
  302b1e:	3408      	adds	r4, #8
  302b20:	695b      	ldr	r3, [r3, #20]
  302b22:	1c30      	adds	r0, r6, #0
  302b24:	1c21      	adds	r1, r4, #0
  302b26:	469c      	mov	ip, r3
  302b28:	2204      	movs	r2, #4
  302b2a:	2300      	movs	r3, #0
  302b2c:	47e0      	blx	ip
  302b2e:	2301      	movs	r3, #1
  302b30:	9301      	str	r3, [sp, #4]
  302b32:	4642      	mov	r2, r8
  302b34:	7813      	ldrb	r3, [r2, #0]
  302b36:	2b00      	cmp	r3, #0
  302b38:	d10f      	bne.n	302b5a <_ZN4Data9ActorMove4readEP11IStreamBase+0x86>
  302b3a:	1c2b      	adds	r3, r5, #0
  302b3c:	330b      	adds	r3, #11
  302b3e:	7819      	ldrb	r1, [r3, #0]
  302b40:	7822      	ldrb	r2, [r4, #0]
  302b42:	404a      	eors	r2, r1
  302b44:	7022      	strb	r2, [r4, #0]
  302b46:	7819      	ldrb	r1, [r3, #0]
  302b48:	404a      	eors	r2, r1
  302b4a:	701a      	strb	r2, [r3, #0]
  302b4c:	7821      	ldrb	r1, [r4, #0]
  302b4e:	3b01      	subs	r3, #1
  302b50:	404a      	eors	r2, r1
  302b52:	7022      	strb	r2, [r4, #0]
  302b54:	3401      	adds	r4, #1
  302b56:	429c      	cmp	r4, r3
  302b58:	d3f1      	bcc.n	302b3e <_ZN4Data9ActorMove4readEP11IStreamBase+0x6a>
  302b5a:	6833      	ldr	r3, [r6, #0]
  302b5c:	1c2c      	adds	r4, r5, #0
  302b5e:	340c      	adds	r4, #12
  302b60:	695b      	ldr	r3, [r3, #20]
  302b62:	1c30      	adds	r0, r6, #0
  302b64:	1c21      	adds	r1, r4, #0
  302b66:	469c      	mov	ip, r3
  302b68:	2204      	movs	r2, #4
  302b6a:	2300      	movs	r3, #0
  302b6c:	47e0      	blx	ip
  302b6e:	2301      	movs	r3, #1
  302b70:	9301      	str	r3, [sp, #4]
  302b72:	4642      	mov	r2, r8
  302b74:	7813      	ldrb	r3, [r2, #0]
  302b76:	2b00      	cmp	r3, #0
  302b78:	d10f      	bne.n	302b9a <_ZN4Data9ActorMove4readEP11IStreamBase+0xc6>
  302b7a:	1c2b      	adds	r3, r5, #0
  302b7c:	330f      	adds	r3, #15
  302b7e:	7819      	ldrb	r1, [r3, #0]
  302b80:	7822      	ldrb	r2, [r4, #0]
  302b82:	404a      	eors	r2, r1
  302b84:	7022      	strb	r2, [r4, #0]
  302b86:	7819      	ldrb	r1, [r3, #0]
  302b88:	404a      	eors	r2, r1
  302b8a:	701a      	strb	r2, [r3, #0]
  302b8c:	7821      	ldrb	r1, [r4, #0]
  302b8e:	3b01      	subs	r3, #1
  302b90:	404a      	eors	r2, r1
  302b92:	7022      	strb	r2, [r4, #0]
  302b94:	3401      	adds	r4, #1
  302b96:	429c      	cmp	r4, r3
  302b98:	d3f1      	bcc.n	302b7e <_ZN4Data9ActorMove4readEP11IStreamBase+0xaa>
  302b9a:	1c2c      	adds	r4, r5, #0
  302b9c:	3410      	adds	r4, #16
  302b9e:	1c30      	adds	r0, r6, #0
  302ba0:	1c21      	adds	r1, r4, #0
  302ba2:	f7c6 fa65 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  302ba6:	2301      	movs	r3, #1
  302ba8:	9301      	str	r3, [sp, #4]
  302baa:	4642      	mov	r2, r8
  302bac:	7813      	ldrb	r3, [r2, #0]
  302bae:	2b00      	cmp	r3, #0
  302bb0:	d10f      	bne.n	302bd2 <_ZN4Data9ActorMove4readEP11IStreamBase+0xfe>
  302bb2:	1c2b      	adds	r3, r5, #0
  302bb4:	3313      	adds	r3, #19
  302bb6:	7819      	ldrb	r1, [r3, #0]
  302bb8:	7822      	ldrb	r2, [r4, #0]
  302bba:	404a      	eors	r2, r1
  302bbc:	7022      	strb	r2, [r4, #0]
  302bbe:	7819      	ldrb	r1, [r3, #0]
  302bc0:	404a      	eors	r2, r1
  302bc2:	701a      	strb	r2, [r3, #0]
  302bc4:	7821      	ldrb	r1, [r4, #0]
  302bc6:	3b01      	subs	r3, #1
  302bc8:	404a      	eors	r2, r1
  302bca:	7022      	strb	r2, [r4, #0]
  302bcc:	3401      	adds	r4, #1
  302bce:	429c      	cmp	r4, r3
  302bd0:	d3f1      	bcc.n	302bb6 <_ZN4Data9ActorMove4readEP11IStreamBase+0xe2>
  302bd2:	6968      	ldr	r0, [r5, #20]
  302bd4:	2800      	cmp	r0, #0
  302bd6:	d001      	beq.n	302bdc <_ZN4Data9ActorMove4readEP11IStreamBase+0x108>
  302bd8:	f77e fc1e 	bl	281418 <_ZdaPv>
  302bdc:	6928      	ldr	r0, [r5, #16]
  302bde:	490c      	ldr	r1, [pc, #48]	(302c10 <_ZN4Data9ActorMove4readEP11IStreamBase+0x13c>)
  302be0:	22b1      	movs	r2, #177
  302be2:	0092      	lsls	r2, r2, #2
  302be4:	1879      	adds	r1, r7, r1
  302be6:	2302      	movs	r3, #2
  302be8:	3001      	adds	r0, #1
  302bea:	f77e fc99 	bl	281520 <_Z11CustomAllocjPKcii>
  302bee:	692a      	ldr	r2, [r5, #16]
  302bf0:	6168      	str	r0, [r5, #20]
  302bf2:	1c01      	adds	r1, r0, #0
  302bf4:	2300      	movs	r3, #0
  302bf6:	1c30      	adds	r0, r6, #0
  302bf8:	f77e fe46 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  302bfc:	696a      	ldr	r2, [r5, #20]
  302bfe:	692b      	ldr	r3, [r5, #16]
  302c00:	2100      	movs	r1, #0
  302c02:	b002      	add	sp, #8
  302c04:	54d1      	strb	r1, [r2, r3]
  302c06:	bc04      	pop	{r2}
  302c08:	4690      	mov	r8, r2
  302c0a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  302c0c:	0037108e 	.word	0x0037108e
  302c10:	fff48c6c 	.word	0xfff48c6c
