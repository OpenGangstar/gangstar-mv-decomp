/* _ZN4Data13VehicleBounce4readEP11IStreamBase
 * Data::VehicleBounce::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56197
 * Address: 0x00303c65  Size: 0x13c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleBounce
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56197
 * Status: analysis listing
 */

00303c64 <_ZN4Data13VehicleBounce4readEP11IStreamBase>:
  303c64:	b5f0      	push	{r4, r5, r6, r7, lr}
  303c66:	4647      	mov	r7, r8
  303c68:	b480      	push	{r7}
  303c6a:	1d03      	adds	r3, r0, #4
  303c6c:	b082      	sub	sp, #8
  303c6e:	1c04      	adds	r4, r0, #0
  303c70:	1c0d      	adds	r5, r1, #0
  303c72:	1c08      	adds	r0, r1, #0
  303c74:	1c19      	adds	r1, r3, #0
  303c76:	4698      	mov	r8, r3
  303c78:	f7c5 f9f2 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  303c7c:	2301      	movs	r3, #1
  303c7e:	9301      	str	r3, [sp, #4]
  303c80:	af01      	add	r7, sp, #4
  303c82:	4e44      	ldr	r6, [pc, #272]	(303d94 <_ZN4Data13VehicleBounce4readEP11IStreamBase+0x130>)
  303c84:	783b      	ldrb	r3, [r7, #0]
  303c86:	447e      	add	r6, pc
  303c88:	2b00      	cmp	r3, #0
  303c8a:	d10f      	bne.n	303cac <_ZN4Data13VehicleBounce4readEP11IStreamBase+0x48>
  303c8c:	4643      	mov	r3, r8
  303c8e:	1de2      	adds	r2, r4, #7
  303c90:	7810      	ldrb	r0, [r2, #0]
  303c92:	7819      	ldrb	r1, [r3, #0]
  303c94:	4041      	eors	r1, r0
  303c96:	7019      	strb	r1, [r3, #0]
  303c98:	7810      	ldrb	r0, [r2, #0]
  303c9a:	4041      	eors	r1, r0
  303c9c:	7011      	strb	r1, [r2, #0]
  303c9e:	7818      	ldrb	r0, [r3, #0]
  303ca0:	3a01      	subs	r2, #1
  303ca2:	4041      	eors	r1, r0
  303ca4:	7019      	strb	r1, [r3, #0]
  303ca6:	3301      	adds	r3, #1
  303ca8:	4293      	cmp	r3, r2
  303caa:	d3f1      	bcc.n	303c90 <_ZN4Data13VehicleBounce4readEP11IStreamBase+0x2c>
  303cac:	2308      	movs	r3, #8
  303cae:	191b      	adds	r3, r3, r4
  303cb0:	1c19      	adds	r1, r3, #0
  303cb2:	1c28      	adds	r0, r5, #0
  303cb4:	4698      	mov	r8, r3
  303cb6:	f7c5 f9d3 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  303cba:	2301      	movs	r3, #1
  303cbc:	9301      	str	r3, [sp, #4]
  303cbe:	783b      	ldrb	r3, [r7, #0]
  303cc0:	2b00      	cmp	r3, #0
  303cc2:	d110      	bne.n	303ce6 <_ZN4Data13VehicleBounce4readEP11IStreamBase+0x82>
  303cc4:	1c22      	adds	r2, r4, #0
  303cc6:	4643      	mov	r3, r8
  303cc8:	320b      	adds	r2, #11
  303cca:	7810      	ldrb	r0, [r2, #0]
  303ccc:	7819      	ldrb	r1, [r3, #0]
  303cce:	4041      	eors	r1, r0
  303cd0:	7019      	strb	r1, [r3, #0]
  303cd2:	7810      	ldrb	r0, [r2, #0]
  303cd4:	4041      	eors	r1, r0
  303cd6:	7011      	strb	r1, [r2, #0]
  303cd8:	7818      	ldrb	r0, [r3, #0]
  303cda:	3a01      	subs	r2, #1
  303cdc:	4041      	eors	r1, r0
  303cde:	7019      	strb	r1, [r3, #0]
  303ce0:	3301      	adds	r3, #1
  303ce2:	4293      	cmp	r3, r2
  303ce4:	d3f1      	bcc.n	303cca <_ZN4Data13VehicleBounce4readEP11IStreamBase+0x66>
  303ce6:	230c      	movs	r3, #12
  303ce8:	191b      	adds	r3, r3, r4
  303cea:	1c19      	adds	r1, r3, #0
  303cec:	1c28      	adds	r0, r5, #0
  303cee:	4698      	mov	r8, r3
  303cf0:	f7c5 f9b6 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  303cf4:	2301      	movs	r3, #1
  303cf6:	9301      	str	r3, [sp, #4]
  303cf8:	783b      	ldrb	r3, [r7, #0]
  303cfa:	2b00      	cmp	r3, #0
  303cfc:	d110      	bne.n	303d20 <_ZN4Data13VehicleBounce4readEP11IStreamBase+0xbc>
  303cfe:	1c22      	adds	r2, r4, #0
  303d00:	4643      	mov	r3, r8
  303d02:	320f      	adds	r2, #15
  303d04:	7810      	ldrb	r0, [r2, #0]
  303d06:	7819      	ldrb	r1, [r3, #0]
  303d08:	4041      	eors	r1, r0
  303d0a:	7019      	strb	r1, [r3, #0]
  303d0c:	7810      	ldrb	r0, [r2, #0]
  303d0e:	4041      	eors	r1, r0
  303d10:	7011      	strb	r1, [r2, #0]
  303d12:	7818      	ldrb	r0, [r3, #0]
  303d14:	3a01      	subs	r2, #1
  303d16:	4041      	eors	r1, r0
  303d18:	7019      	strb	r1, [r3, #0]
  303d1a:	3301      	adds	r3, #1
  303d1c:	4293      	cmp	r3, r2
  303d1e:	d3f1      	bcc.n	303d04 <_ZN4Data13VehicleBounce4readEP11IStreamBase+0xa0>
  303d20:	2310      	movs	r3, #16
  303d22:	191b      	adds	r3, r3, r4
  303d24:	1c19      	adds	r1, r3, #0
  303d26:	1c28      	adds	r0, r5, #0
  303d28:	4698      	mov	r8, r3
  303d2a:	f7c5 f9a1 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  303d2e:	2301      	movs	r3, #1
  303d30:	9301      	str	r3, [sp, #4]
  303d32:	783b      	ldrb	r3, [r7, #0]
  303d34:	2b00      	cmp	r3, #0
  303d36:	d110      	bne.n	303d5a <_ZN4Data13VehicleBounce4readEP11IStreamBase+0xf6>
  303d38:	1c22      	adds	r2, r4, #0
  303d3a:	4643      	mov	r3, r8
  303d3c:	3213      	adds	r2, #19
  303d3e:	7810      	ldrb	r0, [r2, #0]
  303d40:	7819      	ldrb	r1, [r3, #0]
  303d42:	4041      	eors	r1, r0
  303d44:	7019      	strb	r1, [r3, #0]
  303d46:	7810      	ldrb	r0, [r2, #0]
  303d48:	4041      	eors	r1, r0
  303d4a:	7011      	strb	r1, [r2, #0]
  303d4c:	7818      	ldrb	r0, [r3, #0]
  303d4e:	3a01      	subs	r2, #1
  303d50:	4041      	eors	r1, r0
  303d52:	7019      	strb	r1, [r3, #0]
  303d54:	3301      	adds	r3, #1
  303d56:	4293      	cmp	r3, r2
  303d58:	d3f1      	bcc.n	303d3e <_ZN4Data13VehicleBounce4readEP11IStreamBase+0xda>
  303d5a:	6960      	ldr	r0, [r4, #20]
  303d5c:	2800      	cmp	r0, #0
  303d5e:	d001      	beq.n	303d64 <_ZN4Data13VehicleBounce4readEP11IStreamBase+0x100>
  303d60:	f77d fb5a 	bl	281418 <_ZdaPv>
  303d64:	6920      	ldr	r0, [r4, #16]
  303d66:	490c      	ldr	r1, [pc, #48]	(303d98 <_ZN4Data13VehicleBounce4readEP11IStreamBase+0x134>)
  303d68:	4a0c      	ldr	r2, [pc, #48]	(303d9c <_ZN4Data13VehicleBounce4readEP11IStreamBase+0x138>)
  303d6a:	2302      	movs	r3, #2
  303d6c:	1871      	adds	r1, r6, r1
  303d6e:	3001      	adds	r0, #1
  303d70:	f77d fbd6 	bl	281520 <_Z11CustomAllocjPKcii>
  303d74:	6922      	ldr	r2, [r4, #16]
  303d76:	1c01      	adds	r1, r0, #0
  303d78:	6160      	str	r0, [r4, #20]
  303d7a:	2300      	movs	r3, #0
  303d7c:	1c28      	adds	r0, r5, #0
  303d7e:	f77d fd83 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  303d82:	6962      	ldr	r2, [r4, #20]
  303d84:	6923      	ldr	r3, [r4, #16]
  303d86:	2100      	movs	r1, #0
  303d88:	b002      	add	sp, #8
  303d8a:	54d1      	strb	r1, [r2, r3]
  303d8c:	bc04      	pop	{r2}
  303d8e:	4690      	mov	r8, r2
  303d90:	bdf0      	pop	{r4, r5, r6, r7, pc}
  303d92:	46c0      	nop			(mov r8, r8)
  303d94:	0036fefe 	.word	0x0036fefe
  303d98:	fff48c6c 	.word	0xfff48c6c
  303d9c:	00000b7c 	.word	0x00000b7c
