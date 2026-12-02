/* _ZN4Data13CineExplosion4readEP11IStreamBase
 * Data::CineExplosion::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60768
 * Address: 0x00303f29  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::CineExplosion
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60768
 * Status: analysis listing
 */

00303f28 <_ZN4Data13CineExplosion4readEP11IStreamBase>:
  303f28:	b5f0      	push	{r4, r5, r6, r7, lr}
  303f2a:	4647      	mov	r7, r8
  303f2c:	b480      	push	{r7}
  303f2e:	1d03      	adds	r3, r0, #4
  303f30:	b082      	sub	sp, #8
  303f32:	1c04      	adds	r4, r0, #0
  303f34:	1c0e      	adds	r6, r1, #0
  303f36:	1c08      	adds	r0, r1, #0
  303f38:	1c19      	adds	r1, r3, #0
  303f3a:	4698      	mov	r8, r3
  303f3c:	f7c5 f890 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  303f40:	2301      	movs	r3, #1
  303f42:	9301      	str	r3, [sp, #4]
  303f44:	af01      	add	r7, sp, #4
  303f46:	4d27      	ldr	r5, [pc, #156]	(303fe4 <_ZN4Data13CineExplosion4readEP11IStreamBase+0xbc>)
  303f48:	783b      	ldrb	r3, [r7, #0]
  303f4a:	447d      	add	r5, pc
  303f4c:	2b00      	cmp	r3, #0
  303f4e:	d10f      	bne.n	303f70 <_ZN4Data13CineExplosion4readEP11IStreamBase+0x48>
  303f50:	4643      	mov	r3, r8
  303f52:	1de2      	adds	r2, r4, #7
  303f54:	7810      	ldrb	r0, [r2, #0]
  303f56:	7819      	ldrb	r1, [r3, #0]
  303f58:	4041      	eors	r1, r0
  303f5a:	7019      	strb	r1, [r3, #0]
  303f5c:	7810      	ldrb	r0, [r2, #0]
  303f5e:	4041      	eors	r1, r0
  303f60:	7011      	strb	r1, [r2, #0]
  303f62:	7818      	ldrb	r0, [r3, #0]
  303f64:	3a01      	subs	r2, #1
  303f66:	4041      	eors	r1, r0
  303f68:	7019      	strb	r1, [r3, #0]
  303f6a:	3301      	adds	r3, #1
  303f6c:	4293      	cmp	r3, r2
  303f6e:	d3f1      	bcc.n	303f54 <_ZN4Data13CineExplosion4readEP11IStreamBase+0x2c>
  303f70:	2308      	movs	r3, #8
  303f72:	191b      	adds	r3, r3, r4
  303f74:	1c19      	adds	r1, r3, #0
  303f76:	1c30      	adds	r0, r6, #0
  303f78:	4698      	mov	r8, r3
  303f7a:	f7c5 f879 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  303f7e:	2301      	movs	r3, #1
  303f80:	9301      	str	r3, [sp, #4]
  303f82:	783b      	ldrb	r3, [r7, #0]
  303f84:	2b00      	cmp	r3, #0
  303f86:	d110      	bne.n	303faa <_ZN4Data13CineExplosion4readEP11IStreamBase+0x82>
  303f88:	1c22      	adds	r2, r4, #0
  303f8a:	4643      	mov	r3, r8
  303f8c:	320b      	adds	r2, #11
  303f8e:	7810      	ldrb	r0, [r2, #0]
  303f90:	7819      	ldrb	r1, [r3, #0]
  303f92:	4041      	eors	r1, r0
  303f94:	7019      	strb	r1, [r3, #0]
  303f96:	7810      	ldrb	r0, [r2, #0]
  303f98:	4041      	eors	r1, r0
  303f9a:	7011      	strb	r1, [r2, #0]
  303f9c:	7818      	ldrb	r0, [r3, #0]
  303f9e:	3a01      	subs	r2, #1
  303fa0:	4041      	eors	r1, r0
  303fa2:	7019      	strb	r1, [r3, #0]
  303fa4:	3301      	adds	r3, #1
  303fa6:	4293      	cmp	r3, r2
  303fa8:	d3f1      	bcc.n	303f8e <_ZN4Data13CineExplosion4readEP11IStreamBase+0x66>
  303faa:	68e0      	ldr	r0, [r4, #12]
  303fac:	2800      	cmp	r0, #0
  303fae:	d001      	beq.n	303fb4 <_ZN4Data13CineExplosion4readEP11IStreamBase+0x8c>
  303fb0:	f77d fa32 	bl	281418 <_ZdaPv>
  303fb4:	68a0      	ldr	r0, [r4, #8]
  303fb6:	490c      	ldr	r1, [pc, #48]	(303fe8 <_ZN4Data13CineExplosion4readEP11IStreamBase+0xc0>)
  303fb8:	4a0c      	ldr	r2, [pc, #48]	(303fec <_ZN4Data13CineExplosion4readEP11IStreamBase+0xc4>)
  303fba:	2302      	movs	r3, #2
  303fbc:	1869      	adds	r1, r5, r1
  303fbe:	3001      	adds	r0, #1
  303fc0:	f77d faae 	bl	281520 <_Z11CustomAllocjPKcii>
  303fc4:	68a2      	ldr	r2, [r4, #8]
  303fc6:	1c01      	adds	r1, r0, #0
  303fc8:	60e0      	str	r0, [r4, #12]
  303fca:	2300      	movs	r3, #0
  303fcc:	1c30      	adds	r0, r6, #0
  303fce:	f77d fc5b 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  303fd2:	68e2      	ldr	r2, [r4, #12]
  303fd4:	68a3      	ldr	r3, [r4, #8]
  303fd6:	2100      	movs	r1, #0
  303fd8:	b002      	add	sp, #8
  303fda:	54d1      	strb	r1, [r2, r3]
  303fdc:	bc04      	pop	{r2}
  303fde:	4690      	mov	r8, r2
  303fe0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  303fe2:	46c0      	nop			(mov r8, r8)
  303fe4:	0036fc3a 	.word	0x0036fc3a
  303fe8:	fff48c6c 	.word	0xfff48c6c
  303fec:	0000062f 	.word	0x0000062f
