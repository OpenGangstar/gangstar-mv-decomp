/* _ZN4Data9RaceStart4readEP11IStreamBase
 * Data::RaceStart::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65768
 * Address: 0x002fdd65  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::RaceStart
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65768
 * Status: analysis listing
 */

002fdd64 <_ZN4Data9RaceStart4readEP11IStreamBase>:
  2fdd64:	b5f0      	push	{r4, r5, r6, r7, lr}
  2fdd66:	4647      	mov	r7, r8
  2fdd68:	b480      	push	{r7}
  2fdd6a:	1d03      	adds	r3, r0, #4
  2fdd6c:	b082      	sub	sp, #8
  2fdd6e:	1c04      	adds	r4, r0, #0
  2fdd70:	1c0e      	adds	r6, r1, #0
  2fdd72:	1c08      	adds	r0, r1, #0
  2fdd74:	1c19      	adds	r1, r3, #0
  2fdd76:	4698      	mov	r8, r3
  2fdd78:	f7cb f972 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fdd7c:	2301      	movs	r3, #1
  2fdd7e:	9301      	str	r3, [sp, #4]
  2fdd80:	af01      	add	r7, sp, #4
  2fdd82:	4d27      	ldr	r5, [pc, #156]	(2fde20 <_ZN4Data9RaceStart4readEP11IStreamBase+0xbc>)
  2fdd84:	783b      	ldrb	r3, [r7, #0]
  2fdd86:	447d      	add	r5, pc
  2fdd88:	2b00      	cmp	r3, #0
  2fdd8a:	d10f      	bne.n	2fddac <_ZN4Data9RaceStart4readEP11IStreamBase+0x48>
  2fdd8c:	4643      	mov	r3, r8
  2fdd8e:	1de2      	adds	r2, r4, #7
  2fdd90:	7810      	ldrb	r0, [r2, #0]
  2fdd92:	7819      	ldrb	r1, [r3, #0]
  2fdd94:	4041      	eors	r1, r0
  2fdd96:	7019      	strb	r1, [r3, #0]
  2fdd98:	7810      	ldrb	r0, [r2, #0]
  2fdd9a:	4041      	eors	r1, r0
  2fdd9c:	7011      	strb	r1, [r2, #0]
  2fdd9e:	7818      	ldrb	r0, [r3, #0]
  2fdda0:	3a01      	subs	r2, #1
  2fdda2:	4041      	eors	r1, r0
  2fdda4:	7019      	strb	r1, [r3, #0]
  2fdda6:	3301      	adds	r3, #1
  2fdda8:	4293      	cmp	r3, r2
  2fddaa:	d3f1      	bcc.n	2fdd90 <_ZN4Data9RaceStart4readEP11IStreamBase+0x2c>
  2fddac:	2308      	movs	r3, #8
  2fddae:	191b      	adds	r3, r3, r4
  2fddb0:	1c19      	adds	r1, r3, #0
  2fddb2:	1c30      	adds	r0, r6, #0
  2fddb4:	4698      	mov	r8, r3
  2fddb6:	f7cb f95b 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2fddba:	2301      	movs	r3, #1
  2fddbc:	9301      	str	r3, [sp, #4]
  2fddbe:	783b      	ldrb	r3, [r7, #0]
  2fddc0:	2b00      	cmp	r3, #0
  2fddc2:	d110      	bne.n	2fdde6 <_ZN4Data9RaceStart4readEP11IStreamBase+0x82>
  2fddc4:	1c22      	adds	r2, r4, #0
  2fddc6:	4643      	mov	r3, r8
  2fddc8:	320b      	adds	r2, #11
  2fddca:	7810      	ldrb	r0, [r2, #0]
  2fddcc:	7819      	ldrb	r1, [r3, #0]
  2fddce:	4041      	eors	r1, r0
  2fddd0:	7019      	strb	r1, [r3, #0]
  2fddd2:	7810      	ldrb	r0, [r2, #0]
  2fddd4:	4041      	eors	r1, r0
  2fddd6:	7011      	strb	r1, [r2, #0]
  2fddd8:	7818      	ldrb	r0, [r3, #0]
  2fddda:	3a01      	subs	r2, #1
  2fdddc:	4041      	eors	r1, r0
  2fddde:	7019      	strb	r1, [r3, #0]
  2fdde0:	3301      	adds	r3, #1
  2fdde2:	4293      	cmp	r3, r2
  2fdde4:	d3f1      	bcc.n	2fddca <_ZN4Data9RaceStart4readEP11IStreamBase+0x66>
  2fdde6:	68e0      	ldr	r0, [r4, #12]
  2fdde8:	2800      	cmp	r0, #0
  2fddea:	d001      	beq.n	2fddf0 <_ZN4Data9RaceStart4readEP11IStreamBase+0x8c>
  2fddec:	f783 fb14 	bl	281418 <_ZdaPv>
  2fddf0:	68a0      	ldr	r0, [r4, #8]
  2fddf2:	490c      	ldr	r1, [pc, #48]	(2fde24 <_ZN4Data9RaceStart4readEP11IStreamBase+0xc0>)
  2fddf4:	4a0c      	ldr	r2, [pc, #48]	(2fde28 <_ZN4Data9RaceStart4readEP11IStreamBase+0xc4>)
  2fddf6:	2302      	movs	r3, #2
  2fddf8:	1869      	adds	r1, r5, r1
  2fddfa:	3001      	adds	r0, #1
  2fddfc:	f783 fb90 	bl	281520 <_Z11CustomAllocjPKcii>
  2fde00:	68a2      	ldr	r2, [r4, #8]
  2fde02:	1c01      	adds	r1, r0, #0
  2fde04:	60e0      	str	r0, [r4, #12]
  2fde06:	2300      	movs	r3, #0
  2fde08:	1c30      	adds	r0, r6, #0
  2fde0a:	f783 fd3d 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  2fde0e:	68e2      	ldr	r2, [r4, #12]
  2fde10:	68a3      	ldr	r3, [r4, #8]
  2fde12:	2100      	movs	r1, #0
  2fde14:	b002      	add	sp, #8
  2fde16:	54d1      	strb	r1, [r2, r3]
  2fde18:	bc04      	pop	{r2}
  2fde1a:	4690      	mov	r8, r2
  2fde1c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2fde1e:	46c0      	nop			(mov r8, r8)
  2fde20:	00375dfe 	.word	0x00375dfe
  2fde24:	fff48c6c 	.word	0xfff48c6c
  2fde28:	000008df 	.word	0x000008df
