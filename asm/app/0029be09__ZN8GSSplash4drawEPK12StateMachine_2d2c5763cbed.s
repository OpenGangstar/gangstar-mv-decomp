/* _ZN8GSSplash4drawEPK12StateMachine
 * GSSplash::draw(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54272
 * Address: 0x0029be09  Size: 0x18c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSSplash
 * Source file candidate: GSSplash.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54272
 * Status: analysis listing
 */

0029be08 <_ZN8GSSplash4drawEPK12StateMachine>:
  29be08:	b530      	push	{r4, r5, lr}
  29be0a:	b083      	sub	sp, #12
  29be0c:	f7e6 fafc 	bl	282408 <_ZN11Application11GetInstanceEv>
  29be10:	4d57      	ldr	r5, [pc, #348]	(29bf70 <_ZN8GSSplash4drawEPK12StateMachine+0x168>)
  29be12:	4c58      	ldr	r4, [pc, #352]	(29bf74 <_ZN8GSSplash4drawEPK12StateMachine+0x16c>)
  29be14:	5943      	ldr	r3, [r0, r5]
  29be16:	447c      	add	r4, pc
  29be18:	6918      	ldr	r0, [r3, #16]
  29be1a:	6803      	ldr	r3, [r0, #0]
  29be1c:	695b      	ldr	r3, [r3, #20]
  29be1e:	4798      	blx	r3
  29be20:	4b55      	ldr	r3, [pc, #340]	(29bf78 <_ZN8GSSplash4drawEPK12StateMachine+0x170>)
  29be22:	2100      	movs	r1, #0
  29be24:	2200      	movs	r2, #0
  29be26:	58e3      	ldr	r3, [r4, r3]
  29be28:	6818      	ldr	r0, [r3, #0]
  29be2a:	2300      	movs	r3, #0
  29be2c:	9300      	str	r3, [sp, #0]
  29be2e:	f0c8 fcc9 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  29be32:	4b52      	ldr	r3, [pc, #328]	(29bf7c <_ZN8GSSplash4drawEPK12StateMachine+0x174>)
  29be34:	58e3      	ldr	r3, [r4, r3]
  29be36:	781b      	ldrb	r3, [r3, #0]
  29be38:	2b00      	cmp	r3, #0
  29be3a:	d116      	bne.n	29be6a <_ZN8GSSplash4drawEPK12StateMachine+0x62>
  29be3c:	f7e6 fae4 	bl	282408 <_ZN11Application11GetInstanceEv>
  29be40:	4b4b      	ldr	r3, [pc, #300]	(29bf70 <_ZN8GSSplash4drawEPK12StateMachine+0x168>)
  29be42:	4d4f      	ldr	r5, [pc, #316]	(29bf80 <_ZN8GSSplash4drawEPK12StateMachine+0x178>)
  29be44:	58c3      	ldr	r3, [r0, r3]
  29be46:	6918      	ldr	r0, [r3, #16]
  29be48:	6803      	ldr	r3, [r0, #0]
  29be4a:	699b      	ldr	r3, [r3, #24]
  29be4c:	4798      	blx	r3
  29be4e:	f7e6 fadb 	bl	282408 <_ZN11Application11GetInstanceEv>
  29be52:	5943      	ldr	r3, [r0, r5]
  29be54:	685b      	ldr	r3, [r3, #4]
  29be56:	2b06      	cmp	r3, #6
  29be58:	d01d      	beq.n	29be96 <_ZN8GSSplash4drawEPK12StateMachine+0x8e>
  29be5a:	f7e6 fad5 	bl	282408 <_ZN11Application11GetInstanceEv>
  29be5e:	5943      	ldr	r3, [r0, r5]
  29be60:	685b      	ldr	r3, [r3, #4]
  29be62:	2b05      	cmp	r3, #5
  29be64:	d021      	beq.n	29beaa <_ZN8GSSplash4drawEPK12StateMachine+0xa2>
  29be66:	b003      	add	sp, #12
  29be68:	bd30      	pop	{r4, r5, pc}
  29be6a:	f7e6 facd 	bl	282408 <_ZN11Application11GetInstanceEv>
  29be6e:	5943      	ldr	r3, [r0, r5]
  29be70:	6a18      	ldr	r0, [r3, #32]
  29be72:	6803      	ldr	r3, [r0, #0]
  29be74:	68db      	ldr	r3, [r3, #12]
  29be76:	4798      	blx	r3
  29be78:	0583      	lsls	r3, r0, #22
  29be7a:	d5df      	bpl.n	29be3c <_ZN8GSSplash4drawEPK12StateMachine+0x34>
  29be7c:	f7e6 fac4 	bl	282408 <_ZN11Application11GetInstanceEv>
  29be80:	4b3f      	ldr	r3, [pc, #252]	(29bf80 <_ZN8GSSplash4drawEPK12StateMachine+0x178>)
  29be82:	58c3      	ldr	r3, [r0, r3]
  29be84:	685b      	ldr	r3, [r3, #4]
  29be86:	2b07      	cmp	r3, #7
  29be88:	d8d8      	bhi.n	29be3c <_ZN8GSSplash4drawEPK12StateMachine+0x34>
  29be8a:	4a3e      	ldr	r2, [pc, #248]	(29bf84 <_ZN8GSSplash4drawEPK12StateMachine+0x17c>)
  29be8c:	009b      	lsls	r3, r3, #2
  29be8e:	18a2      	adds	r2, r4, r2
  29be90:	58d3      	ldr	r3, [r2, r3]
  29be92:	189a      	adds	r2, r3, r2
  29be94:	4697      	mov	pc, r2
  29be96:	f0ba f821 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29be9a:	f0b8 fd69 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29be9e:	493a      	ldr	r1, [pc, #232]	(29bf88 <_ZN8GSSplash4drawEPK12StateMachine+0x180>)
  29bea0:	2201      	movs	r2, #1
  29bea2:	1861      	adds	r1, r4, r1
  29bea4:	f115 fd46 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29bea8:	e7dd      	b.n	29be66 <_ZN8GSSplash4drawEPK12StateMachine+0x5e>
  29beaa:	f0ba f817 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29beae:	f0b8 fd5f 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29beb2:	4936      	ldr	r1, [pc, #216]	(29bf8c <_ZN8GSSplash4drawEPK12StateMachine+0x184>)
  29beb4:	2201      	movs	r2, #1
  29beb6:	1861      	adds	r1, r4, r1
  29beb8:	f115 fd3c 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29bebc:	e7d3      	b.n	29be66 <_ZN8GSSplash4drawEPK12StateMachine+0x5e>
  29bebe:	4b34      	ldr	r3, [pc, #208]	(29bf90 <_ZN8GSSplash4drawEPK12StateMachine+0x188>)
  29bec0:	2106      	movs	r1, #6
  29bec2:	2296      	movs	r2, #150
  29bec4:	58e3      	ldr	r3, [r4, r3]
  29bec6:	6818      	ldr	r0, [r3, #0]
  29bec8:	2300      	movs	r3, #0
  29beca:	9300      	str	r3, [sp, #0]
  29becc:	23f0      	movs	r3, #240
  29bece:	f0c8 fc79 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  29bed2:	e7b3      	b.n	29be3c <_ZN8GSSplash4drawEPK12StateMachine+0x34>
  29bed4:	4b2e      	ldr	r3, [pc, #184]	(29bf90 <_ZN8GSSplash4drawEPK12StateMachine+0x188>)
  29bed6:	2105      	movs	r1, #5
  29bed8:	2296      	movs	r2, #150
  29beda:	58e3      	ldr	r3, [r4, r3]
  29bedc:	6818      	ldr	r0, [r3, #0]
  29bede:	2300      	movs	r3, #0
  29bee0:	9300      	str	r3, [sp, #0]
  29bee2:	23f0      	movs	r3, #240
  29bee4:	f0c8 fc6e 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  29bee8:	e7a8      	b.n	29be3c <_ZN8GSSplash4drawEPK12StateMachine+0x34>
  29beea:	4b29      	ldr	r3, [pc, #164]	(29bf90 <_ZN8GSSplash4drawEPK12StateMachine+0x188>)
  29beec:	2104      	movs	r1, #4
  29beee:	2296      	movs	r2, #150
  29bef0:	58e3      	ldr	r3, [r4, r3]
  29bef2:	6818      	ldr	r0, [r3, #0]
  29bef4:	2300      	movs	r3, #0
  29bef6:	9300      	str	r3, [sp, #0]
  29bef8:	23f0      	movs	r3, #240
  29befa:	f0c8 fc63 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  29befe:	e79d      	b.n	29be3c <_ZN8GSSplash4drawEPK12StateMachine+0x34>
  29bf00:	4b23      	ldr	r3, [pc, #140]	(29bf90 <_ZN8GSSplash4drawEPK12StateMachine+0x188>)
  29bf02:	2103      	movs	r1, #3
  29bf04:	2296      	movs	r2, #150
  29bf06:	58e3      	ldr	r3, [r4, r3]
  29bf08:	6818      	ldr	r0, [r3, #0]
  29bf0a:	2300      	movs	r3, #0
  29bf0c:	9300      	str	r3, [sp, #0]
  29bf0e:	23f0      	movs	r3, #240
  29bf10:	f0c8 fc58 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  29bf14:	e792      	b.n	29be3c <_ZN8GSSplash4drawEPK12StateMachine+0x34>
  29bf16:	4b1e      	ldr	r3, [pc, #120]	(29bf90 <_ZN8GSSplash4drawEPK12StateMachine+0x188>)
  29bf18:	2102      	movs	r1, #2
  29bf1a:	2296      	movs	r2, #150
  29bf1c:	58e3      	ldr	r3, [r4, r3]
  29bf1e:	6818      	ldr	r0, [r3, #0]
  29bf20:	2300      	movs	r3, #0
  29bf22:	9300      	str	r3, [sp, #0]
  29bf24:	23f0      	movs	r3, #240
  29bf26:	f0c8 fc4d 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  29bf2a:	e787      	b.n	29be3c <_ZN8GSSplash4drawEPK12StateMachine+0x34>
  29bf2c:	4b18      	ldr	r3, [pc, #96]	(29bf90 <_ZN8GSSplash4drawEPK12StateMachine+0x188>)
  29bf2e:	2101      	movs	r1, #1
  29bf30:	2296      	movs	r2, #150
  29bf32:	58e3      	ldr	r3, [r4, r3]
  29bf34:	6818      	ldr	r0, [r3, #0]
  29bf36:	2300      	movs	r3, #0
  29bf38:	9300      	str	r3, [sp, #0]
  29bf3a:	23f0      	movs	r3, #240
  29bf3c:	f0c8 fc42 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  29bf40:	e77c      	b.n	29be3c <_ZN8GSSplash4drawEPK12StateMachine+0x34>
  29bf42:	4b13      	ldr	r3, [pc, #76]	(29bf90 <_ZN8GSSplash4drawEPK12StateMachine+0x188>)
  29bf44:	2100      	movs	r1, #0
  29bf46:	2296      	movs	r2, #150
  29bf48:	58e3      	ldr	r3, [r4, r3]
  29bf4a:	6818      	ldr	r0, [r3, #0]
  29bf4c:	2300      	movs	r3, #0
  29bf4e:	9300      	str	r3, [sp, #0]
  29bf50:	23f0      	movs	r3, #240
  29bf52:	f0c8 fc37 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  29bf56:	e771      	b.n	29be3c <_ZN8GSSplash4drawEPK12StateMachine+0x34>
  29bf58:	4b0d      	ldr	r3, [pc, #52]	(29bf90 <_ZN8GSSplash4drawEPK12StateMachine+0x188>)
  29bf5a:	2107      	movs	r1, #7
  29bf5c:	2296      	movs	r2, #150
  29bf5e:	58e3      	ldr	r3, [r4, r3]
  29bf60:	6818      	ldr	r0, [r3, #0]
  29bf62:	2300      	movs	r3, #0
  29bf64:	9300      	str	r3, [sp, #0]
  29bf66:	23f0      	movs	r3, #240
  29bf68:	f0c8 fc2c 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  29bf6c:	e766      	b.n	29be3c <_ZN8GSSplash4drawEPK12StateMachine+0x34>
  29bf6e:	46c0      	nop			(mov r8, r8)
  29bf70:	000179bc 	.word	0x000179bc
  29bf74:	003d7d6e 	.word	0x003d7d6e
  29bf78:	000019ac 	.word	0x000019ac
  29bf7c:	00001728 	.word	0x00001728
  29bf80:	000179e0 	.word	0x000179e0
  29bf84:	fff453c4 	.word	0xfff453c4
  29bf88:	fff451e8 	.word	0xfff451e8
  29bf8c:	fff451fc 	.word	0xfff451fc
  29bf90:	00000f60 	.word	0x00000f60
