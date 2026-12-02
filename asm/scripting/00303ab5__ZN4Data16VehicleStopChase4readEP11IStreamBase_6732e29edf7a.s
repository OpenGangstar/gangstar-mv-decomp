/* _ZN4Data16VehicleStopChase4readEP11IStreamBase
 * Data::VehicleStopChase::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56302
 * Address: 0x00303ab5  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleStopChase
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56302
 * Status: analysis listing
 */

00303ab4 <_ZN4Data16VehicleStopChase4readEP11IStreamBase>:
  303ab4:	b5f0      	push	{r4, r5, r6, r7, lr}
  303ab6:	4647      	mov	r7, r8
  303ab8:	b480      	push	{r7}
  303aba:	1d03      	adds	r3, r0, #4
  303abc:	b082      	sub	sp, #8
  303abe:	1c04      	adds	r4, r0, #0
  303ac0:	1c0e      	adds	r6, r1, #0
  303ac2:	1c08      	adds	r0, r1, #0
  303ac4:	1c19      	adds	r1, r3, #0
  303ac6:	4698      	mov	r8, r3
  303ac8:	f7c5 faca 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  303acc:	2301      	movs	r3, #1
  303ace:	9301      	str	r3, [sp, #4]
  303ad0:	af01      	add	r7, sp, #4
  303ad2:	4d27      	ldr	r5, [pc, #156]	(303b70 <_ZN4Data16VehicleStopChase4readEP11IStreamBase+0xbc>)
  303ad4:	783b      	ldrb	r3, [r7, #0]
  303ad6:	447d      	add	r5, pc
  303ad8:	2b00      	cmp	r3, #0
  303ada:	d10f      	bne.n	303afc <_ZN4Data16VehicleStopChase4readEP11IStreamBase+0x48>
  303adc:	4643      	mov	r3, r8
  303ade:	1de2      	adds	r2, r4, #7
  303ae0:	7810      	ldrb	r0, [r2, #0]
  303ae2:	7819      	ldrb	r1, [r3, #0]
  303ae4:	4041      	eors	r1, r0
  303ae6:	7019      	strb	r1, [r3, #0]
  303ae8:	7810      	ldrb	r0, [r2, #0]
  303aea:	4041      	eors	r1, r0
  303aec:	7011      	strb	r1, [r2, #0]
  303aee:	7818      	ldrb	r0, [r3, #0]
  303af0:	3a01      	subs	r2, #1
  303af2:	4041      	eors	r1, r0
  303af4:	7019      	strb	r1, [r3, #0]
  303af6:	3301      	adds	r3, #1
  303af8:	4293      	cmp	r3, r2
  303afa:	d3f1      	bcc.n	303ae0 <_ZN4Data16VehicleStopChase4readEP11IStreamBase+0x2c>
  303afc:	2308      	movs	r3, #8
  303afe:	191b      	adds	r3, r3, r4
  303b00:	1c19      	adds	r1, r3, #0
  303b02:	1c30      	adds	r0, r6, #0
  303b04:	4698      	mov	r8, r3
  303b06:	f7c5 fab3 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  303b0a:	2301      	movs	r3, #1
  303b0c:	9301      	str	r3, [sp, #4]
  303b0e:	783b      	ldrb	r3, [r7, #0]
  303b10:	2b00      	cmp	r3, #0
  303b12:	d110      	bne.n	303b36 <_ZN4Data16VehicleStopChase4readEP11IStreamBase+0x82>
  303b14:	1c22      	adds	r2, r4, #0
  303b16:	4643      	mov	r3, r8
  303b18:	320b      	adds	r2, #11
  303b1a:	7810      	ldrb	r0, [r2, #0]
  303b1c:	7819      	ldrb	r1, [r3, #0]
  303b1e:	4041      	eors	r1, r0
  303b20:	7019      	strb	r1, [r3, #0]
  303b22:	7810      	ldrb	r0, [r2, #0]
  303b24:	4041      	eors	r1, r0
  303b26:	7011      	strb	r1, [r2, #0]
  303b28:	7818      	ldrb	r0, [r3, #0]
  303b2a:	3a01      	subs	r2, #1
  303b2c:	4041      	eors	r1, r0
  303b2e:	7019      	strb	r1, [r3, #0]
  303b30:	3301      	adds	r3, #1
  303b32:	4293      	cmp	r3, r2
  303b34:	d3f1      	bcc.n	303b1a <_ZN4Data16VehicleStopChase4readEP11IStreamBase+0x66>
  303b36:	68e0      	ldr	r0, [r4, #12]
  303b38:	2800      	cmp	r0, #0
  303b3a:	d001      	beq.n	303b40 <_ZN4Data16VehicleStopChase4readEP11IStreamBase+0x8c>
  303b3c:	f77d fc6c 	bl	281418 <_ZdaPv>
  303b40:	68a0      	ldr	r0, [r4, #8]
  303b42:	490c      	ldr	r1, [pc, #48]	(303b74 <_ZN4Data16VehicleStopChase4readEP11IStreamBase+0xc0>)
  303b44:	4a0c      	ldr	r2, [pc, #48]	(303b78 <_ZN4Data16VehicleStopChase4readEP11IStreamBase+0xc4>)
  303b46:	2302      	movs	r3, #2
  303b48:	1869      	adds	r1, r5, r1
  303b4a:	3001      	adds	r0, #1
  303b4c:	f77d fce8 	bl	281520 <_Z11CustomAllocjPKcii>
  303b50:	68a2      	ldr	r2, [r4, #8]
  303b52:	1c01      	adds	r1, r0, #0
  303b54:	60e0      	str	r0, [r4, #12]
  303b56:	2300      	movs	r3, #0
  303b58:	1c30      	adds	r0, r6, #0
  303b5a:	f77d fe95 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  303b5e:	68e2      	ldr	r2, [r4, #12]
  303b60:	68a3      	ldr	r3, [r4, #8]
  303b62:	2100      	movs	r1, #0
  303b64:	b002      	add	sp, #8
  303b66:	54d1      	strb	r1, [r2, r3]
  303b68:	bc04      	pop	{r2}
  303b6a:	4690      	mov	r8, r2
  303b6c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  303b6e:	46c0      	nop			(mov r8, r8)
  303b70:	003700ae 	.word	0x003700ae
  303b74:	fff48c6c 	.word	0xfff48c6c
  303b78:	00000c1d 	.word	0x00000c1d
