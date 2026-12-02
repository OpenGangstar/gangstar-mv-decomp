/* _ZN4Data34SystemPreventSpawnInFrontOfVehicle4readEP11IStreamBase
 * Data::SystemPreventSpawnInFrontOfVehicle::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72010
 * Address: 0x00306a9d  Size: 0xd0
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::SystemPreventSpawnInFrontOfVehicle
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72010
 * Status: analysis listing
 */

00306a9c <_ZN4Data34SystemPreventSpawnInFrontOfVehicle4readEP11IStreamBase>:
  306a9c:	b5f0      	push	{r4, r5, r6, r7, lr}
  306a9e:	4647      	mov	r7, r8
  306aa0:	b480      	push	{r7}
  306aa2:	1d03      	adds	r3, r0, #4
  306aa4:	b082      	sub	sp, #8
  306aa6:	1c04      	adds	r4, r0, #0
  306aa8:	1c0d      	adds	r5, r1, #0
  306aaa:	1c08      	adds	r0, r1, #0
  306aac:	1c19      	adds	r1, r3, #0
  306aae:	4698      	mov	r8, r3
  306ab0:	f7c2 fad6 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  306ab4:	2301      	movs	r3, #1
  306ab6:	9301      	str	r3, [sp, #4]
  306ab8:	af01      	add	r7, sp, #4
  306aba:	4e29      	ldr	r6, [pc, #164]	(306b60 <_ZN4Data34SystemPreventSpawnInFrontOfVehicle4readEP11IStreamBase+0xc4>)
  306abc:	783b      	ldrb	r3, [r7, #0]
  306abe:	447e      	add	r6, pc
  306ac0:	2b00      	cmp	r3, #0
  306ac2:	d10f      	bne.n	306ae4 <_ZN4Data34SystemPreventSpawnInFrontOfVehicle4readEP11IStreamBase+0x48>
  306ac4:	4643      	mov	r3, r8
  306ac6:	1de2      	adds	r2, r4, #7
  306ac8:	7810      	ldrb	r0, [r2, #0]
  306aca:	7819      	ldrb	r1, [r3, #0]
  306acc:	4041      	eors	r1, r0
  306ace:	7019      	strb	r1, [r3, #0]
  306ad0:	7810      	ldrb	r0, [r2, #0]
  306ad2:	4041      	eors	r1, r0
  306ad4:	7011      	strb	r1, [r2, #0]
  306ad6:	7818      	ldrb	r0, [r3, #0]
  306ad8:	3a01      	subs	r2, #1
  306ada:	4041      	eors	r1, r0
  306adc:	7019      	strb	r1, [r3, #0]
  306ade:	3301      	adds	r3, #1
  306ae0:	4293      	cmp	r3, r2
  306ae2:	d3f1      	bcc.n	306ac8 <_ZN4Data34SystemPreventSpawnInFrontOfVehicle4readEP11IStreamBase+0x2c>
  306ae4:	1c21      	adds	r1, r4, #0
  306ae6:	3108      	adds	r1, #8
  306ae8:	1c28      	adds	r0, r5, #0
  306aea:	f7e4 fbc9 	bl	2eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>
  306aee:	230c      	movs	r3, #12
  306af0:	191b      	adds	r3, r3, r4
  306af2:	1c19      	adds	r1, r3, #0
  306af4:	1c28      	adds	r0, r5, #0
  306af6:	4698      	mov	r8, r3
  306af8:	f7c2 faba 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  306afc:	2301      	movs	r3, #1
  306afe:	9301      	str	r3, [sp, #4]
  306b00:	783b      	ldrb	r3, [r7, #0]
  306b02:	2b00      	cmp	r3, #0
  306b04:	d110      	bne.n	306b28 <_ZN4Data34SystemPreventSpawnInFrontOfVehicle4readEP11IStreamBase+0x8c>
  306b06:	1c22      	adds	r2, r4, #0
  306b08:	4643      	mov	r3, r8
  306b0a:	320f      	adds	r2, #15
  306b0c:	7810      	ldrb	r0, [r2, #0]
  306b0e:	7819      	ldrb	r1, [r3, #0]
  306b10:	4041      	eors	r1, r0
  306b12:	7019      	strb	r1, [r3, #0]
  306b14:	7810      	ldrb	r0, [r2, #0]
  306b16:	4041      	eors	r1, r0
  306b18:	7011      	strb	r1, [r2, #0]
  306b1a:	7818      	ldrb	r0, [r3, #0]
  306b1c:	3a01      	subs	r2, #1
  306b1e:	4041      	eors	r1, r0
  306b20:	7019      	strb	r1, [r3, #0]
  306b22:	3301      	adds	r3, #1
  306b24:	4293      	cmp	r3, r2
  306b26:	d3f1      	bcc.n	306b0c <_ZN4Data34SystemPreventSpawnInFrontOfVehicle4readEP11IStreamBase+0x70>
  306b28:	6920      	ldr	r0, [r4, #16]
  306b2a:	2800      	cmp	r0, #0
  306b2c:	d001      	beq.n	306b32 <_ZN4Data34SystemPreventSpawnInFrontOfVehicle4readEP11IStreamBase+0x96>
  306b2e:	f77a fc73 	bl	281418 <_ZdaPv>
  306b32:	68e0      	ldr	r0, [r4, #12]
  306b34:	490b      	ldr	r1, [pc, #44]	(306b64 <_ZN4Data34SystemPreventSpawnInFrontOfVehicle4readEP11IStreamBase+0xc8>)
  306b36:	4a0c      	ldr	r2, [pc, #48]	(306b68 <_ZN4Data34SystemPreventSpawnInFrontOfVehicle4readEP11IStreamBase+0xcc>)
  306b38:	2302      	movs	r3, #2
  306b3a:	1871      	adds	r1, r6, r1
  306b3c:	3001      	adds	r0, #1
  306b3e:	f77a fcef 	bl	281520 <_Z11CustomAllocjPKcii>
  306b42:	68e2      	ldr	r2, [r4, #12]
  306b44:	1c01      	adds	r1, r0, #0
  306b46:	6120      	str	r0, [r4, #16]
  306b48:	2300      	movs	r3, #0
  306b4a:	1c28      	adds	r0, r5, #0
  306b4c:	f77a fe9c 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  306b50:	6922      	ldr	r2, [r4, #16]
  306b52:	68e3      	ldr	r3, [r4, #12]
  306b54:	2100      	movs	r1, #0
  306b56:	b002      	add	sp, #8
  306b58:	54d1      	strb	r1, [r2, r3]
  306b5a:	bc04      	pop	{r2}
  306b5c:	4690      	mov	r8, r2
  306b5e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  306b60:	0036d0c6 	.word	0x0036d0c6
  306b64:	fff48c6c 	.word	0xfff48c6c
  306b68:	00000ac3 	.word	0x00000ac3
