/* _ZN4Data17ActorCorrectCrash4readEP11IStreamBase
 * Data::ActorCorrectCrash::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54922
 * Address: 0x002fff29  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorCorrectCrash
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54922
 * Status: analysis listing
 */

002fff28 <_ZN4Data17ActorCorrectCrash4readEP11IStreamBase>:
  2fff28:	b5f0      	push	{r4, r5, r6, r7, lr}
  2fff2a:	4647      	mov	r7, r8
  2fff2c:	b480      	push	{r7}
  2fff2e:	1d03      	adds	r3, r0, #4
  2fff30:	b082      	sub	sp, #8
  2fff32:	1c04      	adds	r4, r0, #0
  2fff34:	1c0e      	adds	r6, r1, #0
  2fff36:	1c08      	adds	r0, r1, #0
  2fff38:	1c19      	adds	r1, r3, #0
  2fff3a:	4698      	mov	r8, r3
  2fff3c:	f7c9 f890 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fff40:	2301      	movs	r3, #1
  2fff42:	9301      	str	r3, [sp, #4]
  2fff44:	af01      	add	r7, sp, #4
  2fff46:	4d27      	ldr	r5, [pc, #156]	(2fffe4 <_ZN4Data17ActorCorrectCrash4readEP11IStreamBase+0xbc>)
  2fff48:	783b      	ldrb	r3, [r7, #0]
  2fff4a:	447d      	add	r5, pc
  2fff4c:	2b00      	cmp	r3, #0
  2fff4e:	d10f      	bne.n	2fff70 <_ZN4Data17ActorCorrectCrash4readEP11IStreamBase+0x48>
  2fff50:	4643      	mov	r3, r8
  2fff52:	1de2      	adds	r2, r4, #7
  2fff54:	7810      	ldrb	r0, [r2, #0]
  2fff56:	7819      	ldrb	r1, [r3, #0]
  2fff58:	4041      	eors	r1, r0
  2fff5a:	7019      	strb	r1, [r3, #0]
  2fff5c:	7810      	ldrb	r0, [r2, #0]
  2fff5e:	4041      	eors	r1, r0
  2fff60:	7011      	strb	r1, [r2, #0]
  2fff62:	7818      	ldrb	r0, [r3, #0]
  2fff64:	3a01      	subs	r2, #1
  2fff66:	4041      	eors	r1, r0
  2fff68:	7019      	strb	r1, [r3, #0]
  2fff6a:	3301      	adds	r3, #1
  2fff6c:	4293      	cmp	r3, r2
  2fff6e:	d3f1      	bcc.n	2fff54 <_ZN4Data17ActorCorrectCrash4readEP11IStreamBase+0x2c>
  2fff70:	2308      	movs	r3, #8
  2fff72:	191b      	adds	r3, r3, r4
  2fff74:	1c19      	adds	r1, r3, #0
  2fff76:	1c30      	adds	r0, r6, #0
  2fff78:	4698      	mov	r8, r3
  2fff7a:	f7c9 f879 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2fff7e:	2301      	movs	r3, #1
  2fff80:	9301      	str	r3, [sp, #4]
  2fff82:	783b      	ldrb	r3, [r7, #0]
  2fff84:	2b00      	cmp	r3, #0
  2fff86:	d110      	bne.n	2fffaa <_ZN4Data17ActorCorrectCrash4readEP11IStreamBase+0x82>
  2fff88:	1c22      	adds	r2, r4, #0
  2fff8a:	4643      	mov	r3, r8
  2fff8c:	320b      	adds	r2, #11
  2fff8e:	7810      	ldrb	r0, [r2, #0]
  2fff90:	7819      	ldrb	r1, [r3, #0]
  2fff92:	4041      	eors	r1, r0
  2fff94:	7019      	strb	r1, [r3, #0]
  2fff96:	7810      	ldrb	r0, [r2, #0]
  2fff98:	4041      	eors	r1, r0
  2fff9a:	7011      	strb	r1, [r2, #0]
  2fff9c:	7818      	ldrb	r0, [r3, #0]
  2fff9e:	3a01      	subs	r2, #1
  2fffa0:	4041      	eors	r1, r0
  2fffa2:	7019      	strb	r1, [r3, #0]
  2fffa4:	3301      	adds	r3, #1
  2fffa6:	4293      	cmp	r3, r2
  2fffa8:	d3f1      	bcc.n	2fff8e <_ZN4Data17ActorCorrectCrash4readEP11IStreamBase+0x66>
  2fffaa:	68e0      	ldr	r0, [r4, #12]
  2fffac:	2800      	cmp	r0, #0
  2fffae:	d001      	beq.n	2fffb4 <_ZN4Data17ActorCorrectCrash4readEP11IStreamBase+0x8c>
  2fffb0:	f781 fa32 	bl	281418 <_ZdaPv>
  2fffb4:	68a0      	ldr	r0, [r4, #8]
  2fffb6:	490c      	ldr	r1, [pc, #48]	(2fffe8 <_ZN4Data17ActorCorrectCrash4readEP11IStreamBase+0xc0>)
  2fffb8:	22cb      	movs	r2, #203
  2fffba:	2302      	movs	r3, #2
  2fffbc:	1869      	adds	r1, r5, r1
  2fffbe:	3001      	adds	r0, #1
  2fffc0:	f781 faae 	bl	281520 <_Z11CustomAllocjPKcii>
  2fffc4:	68a2      	ldr	r2, [r4, #8]
  2fffc6:	1c01      	adds	r1, r0, #0
  2fffc8:	60e0      	str	r0, [r4, #12]
  2fffca:	2300      	movs	r3, #0
  2fffcc:	1c30      	adds	r0, r6, #0
  2fffce:	f781 fc5b 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  2fffd2:	68e2      	ldr	r2, [r4, #12]
  2fffd4:	68a3      	ldr	r3, [r4, #8]
  2fffd6:	2100      	movs	r1, #0
  2fffd8:	b002      	add	sp, #8
  2fffda:	54d1      	strb	r1, [r2, r3]
  2fffdc:	bc04      	pop	{r2}
  2fffde:	4690      	mov	r8, r2
  2fffe0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2fffe2:	46c0      	nop			(mov r8, r8)
  2fffe4:	00373c3a 	.word	0x00373c3a
  2fffe8:	fff48c6c 	.word	0xfff48c6c
