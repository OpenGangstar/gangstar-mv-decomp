/* _ZN4Data23ObjectDisableCollisions4readEP11IStreamBase
 * Data::ObjectDisableCollisions::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72098
 * Address: 0x00304f25  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectDisableCollisions
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72098
 * Status: analysis listing
 */

00304f24 <_ZN4Data23ObjectDisableCollisions4readEP11IStreamBase>:
  304f24:	b5f0      	push	{r4, r5, r6, r7, lr}
  304f26:	4647      	mov	r7, r8
  304f28:	b480      	push	{r7}
  304f2a:	1d03      	adds	r3, r0, #4
  304f2c:	b082      	sub	sp, #8
  304f2e:	1c04      	adds	r4, r0, #0
  304f30:	1c0e      	adds	r6, r1, #0
  304f32:	1c08      	adds	r0, r1, #0
  304f34:	1c19      	adds	r1, r3, #0
  304f36:	4698      	mov	r8, r3
  304f38:	f7c4 f892 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  304f3c:	2301      	movs	r3, #1
  304f3e:	9301      	str	r3, [sp, #4]
  304f40:	af01      	add	r7, sp, #4
  304f42:	4d27      	ldr	r5, [pc, #156]	(304fe0 <_ZN4Data23ObjectDisableCollisions4readEP11IStreamBase+0xbc>)
  304f44:	783b      	ldrb	r3, [r7, #0]
  304f46:	447d      	add	r5, pc
  304f48:	2b00      	cmp	r3, #0
  304f4a:	d10f      	bne.n	304f6c <_ZN4Data23ObjectDisableCollisions4readEP11IStreamBase+0x48>
  304f4c:	4643      	mov	r3, r8
  304f4e:	1de2      	adds	r2, r4, #7
  304f50:	7810      	ldrb	r0, [r2, #0]
  304f52:	7819      	ldrb	r1, [r3, #0]
  304f54:	4041      	eors	r1, r0
  304f56:	7019      	strb	r1, [r3, #0]
  304f58:	7810      	ldrb	r0, [r2, #0]
  304f5a:	4041      	eors	r1, r0
  304f5c:	7011      	strb	r1, [r2, #0]
  304f5e:	7818      	ldrb	r0, [r3, #0]
  304f60:	3a01      	subs	r2, #1
  304f62:	4041      	eors	r1, r0
  304f64:	7019      	strb	r1, [r3, #0]
  304f66:	3301      	adds	r3, #1
  304f68:	4293      	cmp	r3, r2
  304f6a:	d3f1      	bcc.n	304f50 <_ZN4Data23ObjectDisableCollisions4readEP11IStreamBase+0x2c>
  304f6c:	2308      	movs	r3, #8
  304f6e:	191b      	adds	r3, r3, r4
  304f70:	1c19      	adds	r1, r3, #0
  304f72:	1c30      	adds	r0, r6, #0
  304f74:	4698      	mov	r8, r3
  304f76:	f7c4 f87b 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  304f7a:	2301      	movs	r3, #1
  304f7c:	9301      	str	r3, [sp, #4]
  304f7e:	783b      	ldrb	r3, [r7, #0]
  304f80:	2b00      	cmp	r3, #0
  304f82:	d110      	bne.n	304fa6 <_ZN4Data23ObjectDisableCollisions4readEP11IStreamBase+0x82>
  304f84:	1c22      	adds	r2, r4, #0
  304f86:	4643      	mov	r3, r8
  304f88:	320b      	adds	r2, #11
  304f8a:	7810      	ldrb	r0, [r2, #0]
  304f8c:	7819      	ldrb	r1, [r3, #0]
  304f8e:	4041      	eors	r1, r0
  304f90:	7019      	strb	r1, [r3, #0]
  304f92:	7810      	ldrb	r0, [r2, #0]
  304f94:	4041      	eors	r1, r0
  304f96:	7011      	strb	r1, [r2, #0]
  304f98:	7818      	ldrb	r0, [r3, #0]
  304f9a:	3a01      	subs	r2, #1
  304f9c:	4041      	eors	r1, r0
  304f9e:	7019      	strb	r1, [r3, #0]
  304fa0:	3301      	adds	r3, #1
  304fa2:	4293      	cmp	r3, r2
  304fa4:	d3f1      	bcc.n	304f8a <_ZN4Data23ObjectDisableCollisions4readEP11IStreamBase+0x66>
  304fa6:	68e0      	ldr	r0, [r4, #12]
  304fa8:	2800      	cmp	r0, #0
  304faa:	d001      	beq.n	304fb0 <_ZN4Data23ObjectDisableCollisions4readEP11IStreamBase+0x8c>
  304fac:	f77c fa34 	bl	281418 <_ZdaPv>
  304fb0:	68a0      	ldr	r0, [r4, #8]
  304fb2:	490c      	ldr	r1, [pc, #48]	(304fe4 <_ZN4Data23ObjectDisableCollisions4readEP11IStreamBase+0xc0>)
  304fb4:	4a0c      	ldr	r2, [pc, #48]	(304fe8 <_ZN4Data23ObjectDisableCollisions4readEP11IStreamBase+0xc4>)
  304fb6:	2302      	movs	r3, #2
  304fb8:	1869      	adds	r1, r5, r1
  304fba:	3001      	adds	r0, #1
  304fbc:	f77c fab0 	bl	281520 <_Z11CustomAllocjPKcii>
  304fc0:	68a2      	ldr	r2, [r4, #8]
  304fc2:	1c01      	adds	r1, r0, #0
  304fc4:	60e0      	str	r0, [r4, #12]
  304fc6:	2300      	movs	r3, #0
  304fc8:	1c30      	adds	r0, r6, #0
  304fca:	f77c fc5d 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  304fce:	68e2      	ldr	r2, [r4, #12]
  304fd0:	68a3      	ldr	r3, [r4, #8]
  304fd2:	2100      	movs	r1, #0
  304fd4:	b002      	add	sp, #8
  304fd6:	54d1      	strb	r1, [r2, r3]
  304fd8:	bc04      	pop	{r2}
  304fda:	4690      	mov	r8, r2
  304fdc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  304fde:	46c0      	nop			(mov r8, r8)
  304fe0:	0036ec3e 	.word	0x0036ec3e
  304fe4:	fff48c6c 	.word	0xfff48c6c
  304fe8:	00000736 	.word	0x00000736
