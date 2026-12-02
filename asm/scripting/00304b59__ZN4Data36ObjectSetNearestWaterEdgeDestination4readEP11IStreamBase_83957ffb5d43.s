/* _ZN4Data36ObjectSetNearestWaterEdgeDestination4readEP11IStreamBase
 * Data::ObjectSetNearestWaterEdgeDestination::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48179
 * Address: 0x00304b59  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectSetNearestWaterEdgeDestination
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48179
 * Status: analysis listing
 */

00304b58 <_ZN4Data36ObjectSetNearestWaterEdgeDestination4readEP11IStreamBase>:
  304b58:	b5f0      	push	{r4, r5, r6, r7, lr}
  304b5a:	4647      	mov	r7, r8
  304b5c:	b480      	push	{r7}
  304b5e:	1d03      	adds	r3, r0, #4
  304b60:	b082      	sub	sp, #8
  304b62:	1c04      	adds	r4, r0, #0
  304b64:	1c0e      	adds	r6, r1, #0
  304b66:	1c08      	adds	r0, r1, #0
  304b68:	1c19      	adds	r1, r3, #0
  304b6a:	4698      	mov	r8, r3
  304b6c:	f7c4 fa78 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  304b70:	2301      	movs	r3, #1
  304b72:	9301      	str	r3, [sp, #4]
  304b74:	af01      	add	r7, sp, #4
  304b76:	4d27      	ldr	r5, [pc, #156]	(304c14 <_ZN4Data36ObjectSetNearestWaterEdgeDestination4readEP11IStreamBase+0xbc>)
  304b78:	783b      	ldrb	r3, [r7, #0]
  304b7a:	447d      	add	r5, pc
  304b7c:	2b00      	cmp	r3, #0
  304b7e:	d10f      	bne.n	304ba0 <_ZN4Data36ObjectSetNearestWaterEdgeDestination4readEP11IStreamBase+0x48>
  304b80:	4643      	mov	r3, r8
  304b82:	1de2      	adds	r2, r4, #7
  304b84:	7810      	ldrb	r0, [r2, #0]
  304b86:	7819      	ldrb	r1, [r3, #0]
  304b88:	4041      	eors	r1, r0
  304b8a:	7019      	strb	r1, [r3, #0]
  304b8c:	7810      	ldrb	r0, [r2, #0]
  304b8e:	4041      	eors	r1, r0
  304b90:	7011      	strb	r1, [r2, #0]
  304b92:	7818      	ldrb	r0, [r3, #0]
  304b94:	3a01      	subs	r2, #1
  304b96:	4041      	eors	r1, r0
  304b98:	7019      	strb	r1, [r3, #0]
  304b9a:	3301      	adds	r3, #1
  304b9c:	4293      	cmp	r3, r2
  304b9e:	d3f1      	bcc.n	304b84 <_ZN4Data36ObjectSetNearestWaterEdgeDestination4readEP11IStreamBase+0x2c>
  304ba0:	2308      	movs	r3, #8
  304ba2:	191b      	adds	r3, r3, r4
  304ba4:	1c19      	adds	r1, r3, #0
  304ba6:	1c30      	adds	r0, r6, #0
  304ba8:	4698      	mov	r8, r3
  304baa:	f7c4 fa61 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  304bae:	2301      	movs	r3, #1
  304bb0:	9301      	str	r3, [sp, #4]
  304bb2:	783b      	ldrb	r3, [r7, #0]
  304bb4:	2b00      	cmp	r3, #0
  304bb6:	d110      	bne.n	304bda <_ZN4Data36ObjectSetNearestWaterEdgeDestination4readEP11IStreamBase+0x82>
  304bb8:	1c22      	adds	r2, r4, #0
  304bba:	4643      	mov	r3, r8
  304bbc:	320b      	adds	r2, #11
  304bbe:	7810      	ldrb	r0, [r2, #0]
  304bc0:	7819      	ldrb	r1, [r3, #0]
  304bc2:	4041      	eors	r1, r0
  304bc4:	7019      	strb	r1, [r3, #0]
  304bc6:	7810      	ldrb	r0, [r2, #0]
  304bc8:	4041      	eors	r1, r0
  304bca:	7011      	strb	r1, [r2, #0]
  304bcc:	7818      	ldrb	r0, [r3, #0]
  304bce:	3a01      	subs	r2, #1
  304bd0:	4041      	eors	r1, r0
  304bd2:	7019      	strb	r1, [r3, #0]
  304bd4:	3301      	adds	r3, #1
  304bd6:	4293      	cmp	r3, r2
  304bd8:	d3f1      	bcc.n	304bbe <_ZN4Data36ObjectSetNearestWaterEdgeDestination4readEP11IStreamBase+0x66>
  304bda:	68e0      	ldr	r0, [r4, #12]
  304bdc:	2800      	cmp	r0, #0
  304bde:	d001      	beq.n	304be4 <_ZN4Data36ObjectSetNearestWaterEdgeDestination4readEP11IStreamBase+0x8c>
  304be0:	f77c fc1a 	bl	281418 <_ZdaPv>
  304be4:	68a0      	ldr	r0, [r4, #8]
  304be6:	490c      	ldr	r1, [pc, #48]	(304c18 <_ZN4Data36ObjectSetNearestWaterEdgeDestination4readEP11IStreamBase+0xc0>)
  304be8:	4a0c      	ldr	r2, [pc, #48]	(304c1c <_ZN4Data36ObjectSetNearestWaterEdgeDestination4readEP11IStreamBase+0xc4>)
  304bea:	2302      	movs	r3, #2
  304bec:	1869      	adds	r1, r5, r1
  304bee:	3001      	adds	r0, #1
  304bf0:	f77c fc96 	bl	281520 <_Z11CustomAllocjPKcii>
  304bf4:	68a2      	ldr	r2, [r4, #8]
  304bf6:	1c01      	adds	r1, r0, #0
  304bf8:	60e0      	str	r0, [r4, #12]
  304bfa:	2300      	movs	r3, #0
  304bfc:	1c30      	adds	r0, r6, #0
  304bfe:	f77c fe43 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  304c02:	68e2      	ldr	r2, [r4, #12]
  304c04:	68a3      	ldr	r3, [r4, #8]
  304c06:	2100      	movs	r1, #0
  304c08:	b002      	add	sp, #8
  304c0a:	54d1      	strb	r1, [r2, r3]
  304c0c:	bc04      	pop	{r2}
  304c0e:	4690      	mov	r8, r2
  304c10:	bdf0      	pop	{r4, r5, r6, r7, pc}
  304c12:	46c0      	nop			(mov r8, r8)
  304c14:	0036f00a 	.word	0x0036f00a
  304c18:	fff48c6c 	.word	0xfff48c6c
  304c1c:	000007e2 	.word	0x000007e2
