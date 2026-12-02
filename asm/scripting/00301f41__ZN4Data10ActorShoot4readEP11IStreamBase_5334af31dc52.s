/* _ZN4Data10ActorShoot4readEP11IStreamBase
 * Data::ActorShoot::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53212
 * Address: 0x00301f41  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorShoot
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53212
 * Status: analysis listing
 */

00301f40 <_ZN4Data10ActorShoot4readEP11IStreamBase>:
  301f40:	b5f0      	push	{r4, r5, r6, r7, lr}
  301f42:	4647      	mov	r7, r8
  301f44:	b480      	push	{r7}
  301f46:	1d03      	adds	r3, r0, #4
  301f48:	b082      	sub	sp, #8
  301f4a:	1c04      	adds	r4, r0, #0
  301f4c:	1c0e      	adds	r6, r1, #0
  301f4e:	1c08      	adds	r0, r1, #0
  301f50:	1c19      	adds	r1, r3, #0
  301f52:	4698      	mov	r8, r3
  301f54:	f7c7 f884 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  301f58:	2301      	movs	r3, #1
  301f5a:	9301      	str	r3, [sp, #4]
  301f5c:	af01      	add	r7, sp, #4
  301f5e:	4d27      	ldr	r5, [pc, #156]	(301ffc <_ZN4Data10ActorShoot4readEP11IStreamBase+0xbc>)
  301f60:	783b      	ldrb	r3, [r7, #0]
  301f62:	447d      	add	r5, pc
  301f64:	2b00      	cmp	r3, #0
  301f66:	d10f      	bne.n	301f88 <_ZN4Data10ActorShoot4readEP11IStreamBase+0x48>
  301f68:	4643      	mov	r3, r8
  301f6a:	1de2      	adds	r2, r4, #7
  301f6c:	7810      	ldrb	r0, [r2, #0]
  301f6e:	7819      	ldrb	r1, [r3, #0]
  301f70:	4041      	eors	r1, r0
  301f72:	7019      	strb	r1, [r3, #0]
  301f74:	7810      	ldrb	r0, [r2, #0]
  301f76:	4041      	eors	r1, r0
  301f78:	7011      	strb	r1, [r2, #0]
  301f7a:	7818      	ldrb	r0, [r3, #0]
  301f7c:	3a01      	subs	r2, #1
  301f7e:	4041      	eors	r1, r0
  301f80:	7019      	strb	r1, [r3, #0]
  301f82:	3301      	adds	r3, #1
  301f84:	4293      	cmp	r3, r2
  301f86:	d3f1      	bcc.n	301f6c <_ZN4Data10ActorShoot4readEP11IStreamBase+0x2c>
  301f88:	2308      	movs	r3, #8
  301f8a:	191b      	adds	r3, r3, r4
  301f8c:	1c19      	adds	r1, r3, #0
  301f8e:	1c30      	adds	r0, r6, #0
  301f90:	4698      	mov	r8, r3
  301f92:	f7c7 f86d 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  301f96:	2301      	movs	r3, #1
  301f98:	9301      	str	r3, [sp, #4]
  301f9a:	783b      	ldrb	r3, [r7, #0]
  301f9c:	2b00      	cmp	r3, #0
  301f9e:	d110      	bne.n	301fc2 <_ZN4Data10ActorShoot4readEP11IStreamBase+0x82>
  301fa0:	1c22      	adds	r2, r4, #0
  301fa2:	4643      	mov	r3, r8
  301fa4:	320b      	adds	r2, #11
  301fa6:	7810      	ldrb	r0, [r2, #0]
  301fa8:	7819      	ldrb	r1, [r3, #0]
  301faa:	4041      	eors	r1, r0
  301fac:	7019      	strb	r1, [r3, #0]
  301fae:	7810      	ldrb	r0, [r2, #0]
  301fb0:	4041      	eors	r1, r0
  301fb2:	7011      	strb	r1, [r2, #0]
  301fb4:	7818      	ldrb	r0, [r3, #0]
  301fb6:	3a01      	subs	r2, #1
  301fb8:	4041      	eors	r1, r0
  301fba:	7019      	strb	r1, [r3, #0]
  301fbc:	3301      	adds	r3, #1
  301fbe:	4293      	cmp	r3, r2
  301fc0:	d3f1      	bcc.n	301fa6 <_ZN4Data10ActorShoot4readEP11IStreamBase+0x66>
  301fc2:	68e0      	ldr	r0, [r4, #12]
  301fc4:	2800      	cmp	r0, #0
  301fc6:	d001      	beq.n	301fcc <_ZN4Data10ActorShoot4readEP11IStreamBase+0x8c>
  301fc8:	f77f fa26 	bl	281418 <_ZdaPv>
  301fcc:	68a0      	ldr	r0, [r4, #8]
  301fce:	490c      	ldr	r1, [pc, #48]	(302000 <_ZN4Data10ActorShoot4readEP11IStreamBase+0xc0>)
  301fd0:	4a0c      	ldr	r2, [pc, #48]	(302004 <_ZN4Data10ActorShoot4readEP11IStreamBase+0xc4>)
  301fd2:	2302      	movs	r3, #2
  301fd4:	1869      	adds	r1, r5, r1
  301fd6:	3001      	adds	r0, #1
  301fd8:	f77f faa2 	bl	281520 <_Z11CustomAllocjPKcii>
  301fdc:	68a2      	ldr	r2, [r4, #8]
  301fde:	1c01      	adds	r1, r0, #0
  301fe0:	60e0      	str	r0, [r4, #12]
  301fe2:	2300      	movs	r3, #0
  301fe4:	1c30      	adds	r0, r6, #0
  301fe6:	f77f fc4f 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  301fea:	68e2      	ldr	r2, [r4, #12]
  301fec:	68a3      	ldr	r3, [r4, #8]
  301fee:	2100      	movs	r1, #0
  301ff0:	b002      	add	sp, #8
  301ff2:	54d1      	strb	r1, [r2, r3]
  301ff4:	bc04      	pop	{r2}
  301ff6:	4690      	mov	r8, r2
  301ff8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  301ffa:	46c0      	nop			(mov r8, r8)
  301ffc:	00371c22 	.word	0x00371c22
  302000:	fff48c6c 	.word	0xfff48c6c
  302004:	000003f1 	.word	0x000003f1
