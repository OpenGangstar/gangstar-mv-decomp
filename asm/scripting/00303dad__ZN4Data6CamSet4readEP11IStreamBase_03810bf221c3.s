/* _ZN4Data6CamSet4readEP11IStreamBase
 * Data::CamSet::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57028
 * Address: 0x00303dad  Size: 0x170
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::CamSet
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57028
 * Status: analysis listing
 */

00303dac <_ZN4Data6CamSet4readEP11IStreamBase>:
  303dac:	b5f0      	push	{r4, r5, r6, r7, lr}
  303dae:	4657      	mov	r7, sl
  303db0:	4646      	mov	r6, r8
  303db2:	b4c0      	push	{r6, r7}
  303db4:	1d03      	adds	r3, r0, #4
  303db6:	b083      	sub	sp, #12
  303db8:	1c04      	adds	r4, r0, #0
  303dba:	1c0d      	adds	r5, r1, #0
  303dbc:	1c08      	adds	r0, r1, #0
  303dbe:	1c19      	adds	r1, r3, #0
  303dc0:	4698      	mov	r8, r3
  303dc2:	f7c5 f94d 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  303dc6:	2301      	movs	r3, #1
  303dc8:	9301      	str	r3, [sp, #4]
  303dca:	af01      	add	r7, sp, #4
  303dcc:	4e4f      	ldr	r6, [pc, #316]	(303f0c <_ZN4Data6CamSet4readEP11IStreamBase+0x160>)
  303dce:	783b      	ldrb	r3, [r7, #0]
  303dd0:	447e      	add	r6, pc
  303dd2:	2b00      	cmp	r3, #0
  303dd4:	d10f      	bne.n	303df6 <_ZN4Data6CamSet4readEP11IStreamBase+0x4a>
  303dd6:	4643      	mov	r3, r8
  303dd8:	1de2      	adds	r2, r4, #7
  303dda:	7810      	ldrb	r0, [r2, #0]
  303ddc:	7819      	ldrb	r1, [r3, #0]
  303dde:	4041      	eors	r1, r0
  303de0:	7019      	strb	r1, [r3, #0]
  303de2:	7810      	ldrb	r0, [r2, #0]
  303de4:	4041      	eors	r1, r0
  303de6:	7011      	strb	r1, [r2, #0]
  303de8:	7818      	ldrb	r0, [r3, #0]
  303dea:	3a01      	subs	r2, #1
  303dec:	4041      	eors	r1, r0
  303dee:	7019      	strb	r1, [r3, #0]
  303df0:	3301      	adds	r3, #1
  303df2:	4293      	cmp	r3, r2
  303df4:	d3f1      	bcc.n	303dda <_ZN4Data6CamSet4readEP11IStreamBase+0x2e>
  303df6:	2308      	movs	r3, #8
  303df8:	191b      	adds	r3, r3, r4
  303dfa:	1c19      	adds	r1, r3, #0
  303dfc:	1c28      	adds	r0, r5, #0
  303dfe:	4698      	mov	r8, r3
  303e00:	f7c5 f936 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  303e04:	2301      	movs	r3, #1
  303e06:	9301      	str	r3, [sp, #4]
  303e08:	783b      	ldrb	r3, [r7, #0]
  303e0a:	2b00      	cmp	r3, #0
  303e0c:	d110      	bne.n	303e30 <_ZN4Data6CamSet4readEP11IStreamBase+0x84>
  303e0e:	1c22      	adds	r2, r4, #0
  303e10:	4643      	mov	r3, r8
  303e12:	320b      	adds	r2, #11
  303e14:	7810      	ldrb	r0, [r2, #0]
  303e16:	7819      	ldrb	r1, [r3, #0]
  303e18:	4041      	eors	r1, r0
  303e1a:	7019      	strb	r1, [r3, #0]
  303e1c:	7810      	ldrb	r0, [r2, #0]
  303e1e:	4041      	eors	r1, r0
  303e20:	7011      	strb	r1, [r2, #0]
  303e22:	7818      	ldrb	r0, [r3, #0]
  303e24:	3a01      	subs	r2, #1
  303e26:	4041      	eors	r1, r0
  303e28:	7019      	strb	r1, [r3, #0]
  303e2a:	3301      	adds	r3, #1
  303e2c:	4293      	cmp	r3, r2
  303e2e:	d3f1      	bcc.n	303e14 <_ZN4Data6CamSet4readEP11IStreamBase+0x68>
  303e30:	68e0      	ldr	r0, [r4, #12]
  303e32:	2800      	cmp	r0, #0
  303e34:	d001      	beq.n	303e3a <_ZN4Data6CamSet4readEP11IStreamBase+0x8e>
  303e36:	f77d faef 	bl	281418 <_ZdaPv>
  303e3a:	4b35      	ldr	r3, [pc, #212]	(303f10 <_ZN4Data6CamSet4readEP11IStreamBase+0x164>)
  303e3c:	68a0      	ldr	r0, [r4, #8]
  303e3e:	4a35      	ldr	r2, [pc, #212]	(303f14 <_ZN4Data6CamSet4readEP11IStreamBase+0x168>)
  303e40:	18f1      	adds	r1, r6, r3
  303e42:	3001      	adds	r0, #1
  303e44:	4698      	mov	r8, r3
  303e46:	2302      	movs	r3, #2
  303e48:	f77d fb6a 	bl	281520 <_Z11CustomAllocjPKcii>
  303e4c:	68a2      	ldr	r2, [r4, #8]
  303e4e:	1c01      	adds	r1, r0, #0
  303e50:	60e0      	str	r0, [r4, #12]
  303e52:	2300      	movs	r3, #0
  303e54:	1c28      	adds	r0, r5, #0
  303e56:	f77d fd17 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  303e5a:	68a3      	ldr	r3, [r4, #8]
  303e5c:	68e2      	ldr	r2, [r4, #12]
  303e5e:	2100      	movs	r1, #0
  303e60:	1c28      	adds	r0, r5, #0
  303e62:	54d1      	strb	r1, [r2, r3]
  303e64:	2310      	movs	r3, #16
  303e66:	191b      	adds	r3, r3, r4
  303e68:	1c19      	adds	r1, r3, #0
  303e6a:	469a      	mov	sl, r3
  303e6c:	f7c5 f900 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  303e70:	2301      	movs	r3, #1
  303e72:	9301      	str	r3, [sp, #4]
  303e74:	783b      	ldrb	r3, [r7, #0]
  303e76:	2b00      	cmp	r3, #0
  303e78:	d110      	bne.n	303e9c <_ZN4Data6CamSet4readEP11IStreamBase+0xf0>
  303e7a:	1c22      	adds	r2, r4, #0
  303e7c:	4653      	mov	r3, sl
  303e7e:	3213      	adds	r2, #19
  303e80:	7810      	ldrb	r0, [r2, #0]
  303e82:	7819      	ldrb	r1, [r3, #0]
  303e84:	4041      	eors	r1, r0
  303e86:	7019      	strb	r1, [r3, #0]
  303e88:	7810      	ldrb	r0, [r2, #0]
  303e8a:	4041      	eors	r1, r0
  303e8c:	7011      	strb	r1, [r2, #0]
  303e8e:	7818      	ldrb	r0, [r3, #0]
  303e90:	3a01      	subs	r2, #1
  303e92:	4041      	eors	r1, r0
  303e94:	7019      	strb	r1, [r3, #0]
  303e96:	3301      	adds	r3, #1
  303e98:	4293      	cmp	r3, r2
  303e9a:	d3f1      	bcc.n	303e80 <_ZN4Data6CamSet4readEP11IStreamBase+0xd4>
  303e9c:	6960      	ldr	r0, [r4, #20]
  303e9e:	2800      	cmp	r0, #0
  303ea0:	d001      	beq.n	303ea6 <_ZN4Data6CamSet4readEP11IStreamBase+0xfa>
  303ea2:	f77d fab9 	bl	281418 <_ZdaPv>
  303ea6:	6920      	ldr	r0, [r4, #16]
  303ea8:	4643      	mov	r3, r8
  303eaa:	18f1      	adds	r1, r6, r3
  303eac:	4a1a      	ldr	r2, [pc, #104]	(303f18 <_ZN4Data6CamSet4readEP11IStreamBase+0x16c>)
  303eae:	2302      	movs	r3, #2
  303eb0:	3001      	adds	r0, #1
  303eb2:	f77d fb35 	bl	281520 <_Z11CustomAllocjPKcii>
  303eb6:	6922      	ldr	r2, [r4, #16]
  303eb8:	1c01      	adds	r1, r0, #0
  303eba:	6160      	str	r0, [r4, #20]
  303ebc:	2300      	movs	r3, #0
  303ebe:	1c28      	adds	r0, r5, #0
  303ec0:	f77d fce2 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  303ec4:	6923      	ldr	r3, [r4, #16]
  303ec6:	6962      	ldr	r2, [r4, #20]
  303ec8:	1c26      	adds	r6, r4, #0
  303eca:	2100      	movs	r1, #0
  303ecc:	3618      	adds	r6, #24
  303ece:	54d1      	strb	r1, [r2, r3]
  303ed0:	1c28      	adds	r0, r5, #0
  303ed2:	1c31      	adds	r1, r6, #0
  303ed4:	f7c5 f8c4 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  303ed8:	2301      	movs	r3, #1
  303eda:	9301      	str	r3, [sp, #4]
  303edc:	783b      	ldrb	r3, [r7, #0]
  303ede:	2b00      	cmp	r3, #0
  303ee0:	d10e      	bne.n	303f00 <_ZN4Data6CamSet4readEP11IStreamBase+0x154>
  303ee2:	341b      	adds	r4, #27
  303ee4:	7822      	ldrb	r2, [r4, #0]
  303ee6:	7833      	ldrb	r3, [r6, #0]
  303ee8:	4053      	eors	r3, r2
  303eea:	7033      	strb	r3, [r6, #0]
  303eec:	7822      	ldrb	r2, [r4, #0]
  303eee:	4053      	eors	r3, r2
  303ef0:	7023      	strb	r3, [r4, #0]
  303ef2:	7832      	ldrb	r2, [r6, #0]
  303ef4:	3c01      	subs	r4, #1
  303ef6:	4053      	eors	r3, r2
  303ef8:	7033      	strb	r3, [r6, #0]
  303efa:	3601      	adds	r6, #1
  303efc:	42a6      	cmp	r6, r4
  303efe:	d3f1      	bcc.n	303ee4 <_ZN4Data6CamSet4readEP11IStreamBase+0x138>
  303f00:	b003      	add	sp, #12
  303f02:	bc0c      	pop	{r2, r3}
  303f04:	4690      	mov	r8, r2
  303f06:	469a      	mov	sl, r3
  303f08:	bdf0      	pop	{r4, r5, r6, r7, pc}
  303f0a:	46c0      	nop			(mov r8, r8)
  303f0c:	0036fdb4 	.word	0x0036fdb4
  303f10:	fff48c6c 	.word	0xfff48c6c
  303f14:	00000605 	.word	0x00000605
  303f18:	0000060f 	.word	0x0000060f
