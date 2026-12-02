/* _ZN4Data9ActorSail4readEP11IStreamBase
 * Data::ActorSail::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52313
 * Address: 0x002ffbe1  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSail
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52313
 * Status: analysis listing
 */

002ffbe0 <_ZN4Data9ActorSail4readEP11IStreamBase>:
  2ffbe0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ffbe2:	4647      	mov	r7, r8
  2ffbe4:	b480      	push	{r7}
  2ffbe6:	1d03      	adds	r3, r0, #4
  2ffbe8:	b082      	sub	sp, #8
  2ffbea:	1c04      	adds	r4, r0, #0
  2ffbec:	1c0e      	adds	r6, r1, #0
  2ffbee:	1c08      	adds	r0, r1, #0
  2ffbf0:	1c19      	adds	r1, r3, #0
  2ffbf2:	4698      	mov	r8, r3
  2ffbf4:	f7c9 fa34 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2ffbf8:	2301      	movs	r3, #1
  2ffbfa:	9301      	str	r3, [sp, #4]
  2ffbfc:	af01      	add	r7, sp, #4
  2ffbfe:	4d27      	ldr	r5, [pc, #156]	(2ffc9c <_ZN4Data9ActorSail4readEP11IStreamBase+0xbc>)
  2ffc00:	783b      	ldrb	r3, [r7, #0]
  2ffc02:	447d      	add	r5, pc
  2ffc04:	2b00      	cmp	r3, #0
  2ffc06:	d10f      	bne.n	2ffc28 <_ZN4Data9ActorSail4readEP11IStreamBase+0x48>
  2ffc08:	4643      	mov	r3, r8
  2ffc0a:	1de2      	adds	r2, r4, #7
  2ffc0c:	7810      	ldrb	r0, [r2, #0]
  2ffc0e:	7819      	ldrb	r1, [r3, #0]
  2ffc10:	4041      	eors	r1, r0
  2ffc12:	7019      	strb	r1, [r3, #0]
  2ffc14:	7810      	ldrb	r0, [r2, #0]
  2ffc16:	4041      	eors	r1, r0
  2ffc18:	7011      	strb	r1, [r2, #0]
  2ffc1a:	7818      	ldrb	r0, [r3, #0]
  2ffc1c:	3a01      	subs	r2, #1
  2ffc1e:	4041      	eors	r1, r0
  2ffc20:	7019      	strb	r1, [r3, #0]
  2ffc22:	3301      	adds	r3, #1
  2ffc24:	4293      	cmp	r3, r2
  2ffc26:	d3f1      	bcc.n	2ffc0c <_ZN4Data9ActorSail4readEP11IStreamBase+0x2c>
  2ffc28:	2308      	movs	r3, #8
  2ffc2a:	191b      	adds	r3, r3, r4
  2ffc2c:	1c19      	adds	r1, r3, #0
  2ffc2e:	1c30      	adds	r0, r6, #0
  2ffc30:	4698      	mov	r8, r3
  2ffc32:	f7c9 fa1d 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2ffc36:	2301      	movs	r3, #1
  2ffc38:	9301      	str	r3, [sp, #4]
  2ffc3a:	783b      	ldrb	r3, [r7, #0]
  2ffc3c:	2b00      	cmp	r3, #0
  2ffc3e:	d110      	bne.n	2ffc62 <_ZN4Data9ActorSail4readEP11IStreamBase+0x82>
  2ffc40:	1c22      	adds	r2, r4, #0
  2ffc42:	4643      	mov	r3, r8
  2ffc44:	320b      	adds	r2, #11
  2ffc46:	7810      	ldrb	r0, [r2, #0]
  2ffc48:	7819      	ldrb	r1, [r3, #0]
  2ffc4a:	4041      	eors	r1, r0
  2ffc4c:	7019      	strb	r1, [r3, #0]
  2ffc4e:	7810      	ldrb	r0, [r2, #0]
  2ffc50:	4041      	eors	r1, r0
  2ffc52:	7011      	strb	r1, [r2, #0]
  2ffc54:	7818      	ldrb	r0, [r3, #0]
  2ffc56:	3a01      	subs	r2, #1
  2ffc58:	4041      	eors	r1, r0
  2ffc5a:	7019      	strb	r1, [r3, #0]
  2ffc5c:	3301      	adds	r3, #1
  2ffc5e:	4293      	cmp	r3, r2
  2ffc60:	d3f1      	bcc.n	2ffc46 <_ZN4Data9ActorSail4readEP11IStreamBase+0x66>
  2ffc62:	68e0      	ldr	r0, [r4, #12]
  2ffc64:	2800      	cmp	r0, #0
  2ffc66:	d001      	beq.n	2ffc6c <_ZN4Data9ActorSail4readEP11IStreamBase+0x8c>
  2ffc68:	f781 fbd6 	bl	281418 <_ZdaPv>
  2ffc6c:	68a0      	ldr	r0, [r4, #8]
  2ffc6e:	490c      	ldr	r1, [pc, #48]	(2ffca0 <_ZN4Data9ActorSail4readEP11IStreamBase+0xc0>)
  2ffc70:	4a0c      	ldr	r2, [pc, #48]	(2ffca4 <_ZN4Data9ActorSail4readEP11IStreamBase+0xc4>)
  2ffc72:	2302      	movs	r3, #2
  2ffc74:	1869      	adds	r1, r5, r1
  2ffc76:	3001      	adds	r0, #1
  2ffc78:	f781 fc52 	bl	281520 <_Z11CustomAllocjPKcii>
  2ffc7c:	68a2      	ldr	r2, [r4, #8]
  2ffc7e:	1c01      	adds	r1, r0, #0
  2ffc80:	60e0      	str	r0, [r4, #12]
  2ffc82:	2300      	movs	r3, #0
  2ffc84:	1c30      	adds	r0, r6, #0
  2ffc86:	f781 fdff 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  2ffc8a:	68e2      	ldr	r2, [r4, #12]
  2ffc8c:	68a3      	ldr	r3, [r4, #8]
  2ffc8e:	2100      	movs	r1, #0
  2ffc90:	b002      	add	sp, #8
  2ffc92:	54d1      	strb	r1, [r2, r3]
  2ffc94:	bc04      	pop	{r2}
  2ffc96:	4690      	mov	r8, r2
  2ffc98:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ffc9a:	46c0      	nop			(mov r8, r8)
  2ffc9c:	00373f82 	.word	0x00373f82
  2ffca0:	fff48c6c 	.word	0xfff48c6c
  2ffca4:	0000035a 	.word	0x0000035a
