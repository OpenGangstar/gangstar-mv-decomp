/* _ZN4Data14VehicleSetLock4readEP11IStreamBase
 * Data::VehicleSetLock::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49947
 * Address: 0x00303b89  Size: 0xd0
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleSetLock
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49947
 * Status: analysis listing
 */

00303b88 <_ZN4Data14VehicleSetLock4readEP11IStreamBase>:
  303b88:	b5f0      	push	{r4, r5, r6, r7, lr}
  303b8a:	4647      	mov	r7, r8
  303b8c:	b480      	push	{r7}
  303b8e:	1d03      	adds	r3, r0, #4
  303b90:	b082      	sub	sp, #8
  303b92:	1c04      	adds	r4, r0, #0
  303b94:	1c0d      	adds	r5, r1, #0
  303b96:	1c08      	adds	r0, r1, #0
  303b98:	1c19      	adds	r1, r3, #0
  303b9a:	4698      	mov	r8, r3
  303b9c:	f7c5 fa60 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  303ba0:	2301      	movs	r3, #1
  303ba2:	9301      	str	r3, [sp, #4]
  303ba4:	af01      	add	r7, sp, #4
  303ba6:	4e29      	ldr	r6, [pc, #164]	(303c4c <_ZN4Data14VehicleSetLock4readEP11IStreamBase+0xc4>)
  303ba8:	783b      	ldrb	r3, [r7, #0]
  303baa:	447e      	add	r6, pc
  303bac:	2b00      	cmp	r3, #0
  303bae:	d10f      	bne.n	303bd0 <_ZN4Data14VehicleSetLock4readEP11IStreamBase+0x48>
  303bb0:	4643      	mov	r3, r8
  303bb2:	1de2      	adds	r2, r4, #7
  303bb4:	7810      	ldrb	r0, [r2, #0]
  303bb6:	7819      	ldrb	r1, [r3, #0]
  303bb8:	4041      	eors	r1, r0
  303bba:	7019      	strb	r1, [r3, #0]
  303bbc:	7810      	ldrb	r0, [r2, #0]
  303bbe:	4041      	eors	r1, r0
  303bc0:	7011      	strb	r1, [r2, #0]
  303bc2:	7818      	ldrb	r0, [r3, #0]
  303bc4:	3a01      	subs	r2, #1
  303bc6:	4041      	eors	r1, r0
  303bc8:	7019      	strb	r1, [r3, #0]
  303bca:	3301      	adds	r3, #1
  303bcc:	4293      	cmp	r3, r2
  303bce:	d3f1      	bcc.n	303bb4 <_ZN4Data14VehicleSetLock4readEP11IStreamBase+0x2c>
  303bd0:	1c21      	adds	r1, r4, #0
  303bd2:	3108      	adds	r1, #8
  303bd4:	1c28      	adds	r0, r5, #0
  303bd6:	f7e7 fb53 	bl	2eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>
  303bda:	230c      	movs	r3, #12
  303bdc:	191b      	adds	r3, r3, r4
  303bde:	1c19      	adds	r1, r3, #0
  303be0:	1c28      	adds	r0, r5, #0
  303be2:	4698      	mov	r8, r3
  303be4:	f7c5 fa44 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  303be8:	2301      	movs	r3, #1
  303bea:	9301      	str	r3, [sp, #4]
  303bec:	783b      	ldrb	r3, [r7, #0]
  303bee:	2b00      	cmp	r3, #0
  303bf0:	d110      	bne.n	303c14 <_ZN4Data14VehicleSetLock4readEP11IStreamBase+0x8c>
  303bf2:	1c22      	adds	r2, r4, #0
  303bf4:	4643      	mov	r3, r8
  303bf6:	320f      	adds	r2, #15
  303bf8:	7810      	ldrb	r0, [r2, #0]
  303bfa:	7819      	ldrb	r1, [r3, #0]
  303bfc:	4041      	eors	r1, r0
  303bfe:	7019      	strb	r1, [r3, #0]
  303c00:	7810      	ldrb	r0, [r2, #0]
  303c02:	4041      	eors	r1, r0
  303c04:	7011      	strb	r1, [r2, #0]
  303c06:	7818      	ldrb	r0, [r3, #0]
  303c08:	3a01      	subs	r2, #1
  303c0a:	4041      	eors	r1, r0
  303c0c:	7019      	strb	r1, [r3, #0]
  303c0e:	3301      	adds	r3, #1
  303c10:	4293      	cmp	r3, r2
  303c12:	d3f1      	bcc.n	303bf8 <_ZN4Data14VehicleSetLock4readEP11IStreamBase+0x70>
  303c14:	6920      	ldr	r0, [r4, #16]
  303c16:	2800      	cmp	r0, #0
  303c18:	d001      	beq.n	303c1e <_ZN4Data14VehicleSetLock4readEP11IStreamBase+0x96>
  303c1a:	f77d fbfd 	bl	281418 <_ZdaPv>
  303c1e:	68e0      	ldr	r0, [r4, #12]
  303c20:	490b      	ldr	r1, [pc, #44]	(303c50 <_ZN4Data14VehicleSetLock4readEP11IStreamBase+0xc8>)
  303c22:	4a0c      	ldr	r2, [pc, #48]	(303c54 <_ZN4Data14VehicleSetLock4readEP11IStreamBase+0xcc>)
  303c24:	2302      	movs	r3, #2
  303c26:	1871      	adds	r1, r6, r1
  303c28:	3001      	adds	r0, #1
  303c2a:	f77d fc79 	bl	281520 <_Z11CustomAllocjPKcii>
  303c2e:	68e2      	ldr	r2, [r4, #12]
  303c30:	1c01      	adds	r1, r0, #0
  303c32:	6120      	str	r0, [r4, #16]
  303c34:	2300      	movs	r3, #0
  303c36:	1c28      	adds	r0, r5, #0
  303c38:	f77d fe26 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  303c3c:	6922      	ldr	r2, [r4, #16]
  303c3e:	68e3      	ldr	r3, [r4, #12]
  303c40:	2100      	movs	r1, #0
  303c42:	b002      	add	sp, #8
  303c44:	54d1      	strb	r1, [r2, r3]
  303c46:	bc04      	pop	{r2}
  303c48:	4690      	mov	r8, r2
  303c4a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  303c4c:	0036ffda 	.word	0x0036ffda
  303c50:	fff48c6c 	.word	0xfff48c6c
  303c54:	00000bdc 	.word	0x00000bdc
