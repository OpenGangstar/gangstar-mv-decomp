/* _ZN9GSLoading4drawEPK12StateMachine
 * GSLoading::draw(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68309
 * Address: 0x0029ae59  Size: 0x17c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSLoading
 * Source file candidate: GSLoading.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68309
 * Status: analysis listing
 */

0029ae58 <_ZN9GSLoading4drawEPK12StateMachine>:
  29ae58:	b530      	push	{r4, r5, lr}
  29ae5a:	4c53      	ldr	r4, [pc, #332]	(29afa8 <_ZN9GSLoading4drawEPK12StateMachine+0x150>)
  29ae5c:	4b53      	ldr	r3, [pc, #332]	(29afac <_ZN9GSLoading4drawEPK12StateMachine+0x154>)
  29ae5e:	b083      	sub	sp, #12
  29ae60:	447c      	add	r4, pc
  29ae62:	58e2      	ldr	r2, [r4, r3]
  29ae64:	4b52      	ldr	r3, [pc, #328]	(29afb0 <_ZN9GSLoading4drawEPK12StateMachine+0x158>)
  29ae66:	6812      	ldr	r2, [r2, #0]
  29ae68:	58e3      	ldr	r3, [r4, r3]
  29ae6a:	681b      	ldr	r3, [r3, #0]
  29ae6c:	429a      	cmp	r2, r3
  29ae6e:	da01      	bge.n	29ae74 <_ZN9GSLoading4drawEPK12StateMachine+0x1c>
  29ae70:	b003      	add	sp, #12
  29ae72:	bd30      	pop	{r4, r5, pc}
  29ae74:	f7e7 fac8 	bl	282408 <_ZN11Application11GetInstanceEv>
  29ae78:	4b4e      	ldr	r3, [pc, #312]	(29afb4 <_ZN9GSLoading4drawEPK12StateMachine+0x15c>)
  29ae7a:	58c3      	ldr	r3, [r0, r3]
  29ae7c:	6918      	ldr	r0, [r3, #16]
  29ae7e:	6803      	ldr	r3, [r0, #0]
  29ae80:	695b      	ldr	r3, [r3, #20]
  29ae82:	4798      	blx	r3
  29ae84:	4b4c      	ldr	r3, [pc, #304]	(29afb8 <_ZN9GSLoading4drawEPK12StateMachine+0x160>)
  29ae86:	2100      	movs	r1, #0
  29ae88:	2200      	movs	r2, #0
  29ae8a:	58e3      	ldr	r3, [r4, r3]
  29ae8c:	6818      	ldr	r0, [r3, #0]
  29ae8e:	2300      	movs	r3, #0
  29ae90:	9300      	str	r3, [sp, #0]
  29ae92:	f0c9 fc97 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  29ae96:	4b49      	ldr	r3, [pc, #292]	(29afbc <_ZN9GSLoading4drawEPK12StateMachine+0x164>)
  29ae98:	58e3      	ldr	r3, [r4, r3]
  29ae9a:	781b      	ldrb	r3, [r3, #0]
  29ae9c:	2b00      	cmp	r3, #0
  29ae9e:	d11e      	bne.n	29aede <_ZN9GSLoading4drawEPK12StateMachine+0x86>
  29aea0:	f7e7 fab2 	bl	282408 <_ZN11Application11GetInstanceEv>
  29aea4:	4b43      	ldr	r3, [pc, #268]	(29afb4 <_ZN9GSLoading4drawEPK12StateMachine+0x15c>)
  29aea6:	4d46      	ldr	r5, [pc, #280]	(29afc0 <_ZN9GSLoading4drawEPK12StateMachine+0x168>)
  29aea8:	58c3      	ldr	r3, [r0, r3]
  29aeaa:	6918      	ldr	r0, [r3, #16]
  29aeac:	6803      	ldr	r3, [r0, #0]
  29aeae:	699b      	ldr	r3, [r3, #24]
  29aeb0:	4798      	blx	r3
  29aeb2:	f7e7 faa9 	bl	282408 <_ZN11Application11GetInstanceEv>
  29aeb6:	5943      	ldr	r3, [r0, r5]
  29aeb8:	685b      	ldr	r3, [r3, #4]
  29aeba:	2b06      	cmp	r3, #6
  29aebc:	d01c      	beq.n	29aef8 <_ZN9GSLoading4drawEPK12StateMachine+0xa0>
  29aebe:	f7e7 faa3 	bl	282408 <_ZN11Application11GetInstanceEv>
  29aec2:	5943      	ldr	r3, [r0, r5]
  29aec4:	685b      	ldr	r3, [r3, #4]
  29aec6:	2b05      	cmp	r3, #5
  29aec8:	d1d2      	bne.n	29ae70 <_ZN9GSLoading4drawEPK12StateMachine+0x18>
  29aeca:	f0bb f807 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29aece:	f0b9 fd4f 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29aed2:	493c      	ldr	r1, [pc, #240]	(29afc4 <_ZN9GSLoading4drawEPK12StateMachine+0x16c>)
  29aed4:	2201      	movs	r2, #1
  29aed6:	1861      	adds	r1, r4, r1
  29aed8:	f116 fd2c 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29aedc:	e7c8      	b.n	29ae70 <_ZN9GSLoading4drawEPK12StateMachine+0x18>
  29aede:	f7e7 fa93 	bl	282408 <_ZN11Application11GetInstanceEv>
  29aee2:	4b37      	ldr	r3, [pc, #220]	(29afc0 <_ZN9GSLoading4drawEPK12StateMachine+0x168>)
  29aee4:	58c3      	ldr	r3, [r0, r3]
  29aee6:	685b      	ldr	r3, [r3, #4]
  29aee8:	2b07      	cmp	r3, #7
  29aeea:	d8d9      	bhi.n	29aea0 <_ZN9GSLoading4drawEPK12StateMachine+0x48>
  29aeec:	4a36      	ldr	r2, [pc, #216]	(29afc8 <_ZN9GSLoading4drawEPK12StateMachine+0x170>)
  29aeee:	009b      	lsls	r3, r3, #2
  29aef0:	18a2      	adds	r2, r4, r2
  29aef2:	58d3      	ldr	r3, [r2, r3]
  29aef4:	189a      	adds	r2, r3, r2
  29aef6:	4697      	mov	pc, r2
  29aef8:	f0ba fff0 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29aefc:	f0b9 fd38 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29af00:	4932      	ldr	r1, [pc, #200]	(29afcc <_ZN9GSLoading4drawEPK12StateMachine+0x174>)
  29af02:	2201      	movs	r2, #1
  29af04:	1861      	adds	r1, r4, r1
  29af06:	f116 fd15 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29af0a:	e7b1      	b.n	29ae70 <_ZN9GSLoading4drawEPK12StateMachine+0x18>
  29af0c:	4b30      	ldr	r3, [pc, #192]	(29afd0 <_ZN9GSLoading4drawEPK12StateMachine+0x178>)
  29af0e:	2108      	movs	r1, #8
  29af10:	220a      	movs	r2, #10
  29af12:	58e3      	ldr	r3, [r4, r3]
  29af14:	6818      	ldr	r0, [r3, #0]
  29af16:	2300      	movs	r3, #0
  29af18:	9300      	str	r3, [sp, #0]
  29af1a:	230a      	movs	r3, #10
  29af1c:	f0c9 fc52 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  29af20:	e7be      	b.n	29aea0 <_ZN9GSLoading4drawEPK12StateMachine+0x48>
  29af22:	4b2b      	ldr	r3, [pc, #172]	(29afd0 <_ZN9GSLoading4drawEPK12StateMachine+0x178>)
  29af24:	210c      	movs	r1, #12
  29af26:	220a      	movs	r2, #10
  29af28:	58e3      	ldr	r3, [r4, r3]
  29af2a:	6818      	ldr	r0, [r3, #0]
  29af2c:	2300      	movs	r3, #0
  29af2e:	9300      	str	r3, [sp, #0]
  29af30:	230a      	movs	r3, #10
  29af32:	f0c9 fc47 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  29af36:	e7b3      	b.n	29aea0 <_ZN9GSLoading4drawEPK12StateMachine+0x48>
  29af38:	4b25      	ldr	r3, [pc, #148]	(29afd0 <_ZN9GSLoading4drawEPK12StateMachine+0x178>)
  29af3a:	210b      	movs	r1, #11
  29af3c:	220a      	movs	r2, #10
  29af3e:	58e3      	ldr	r3, [r4, r3]
  29af40:	6818      	ldr	r0, [r3, #0]
  29af42:	2300      	movs	r3, #0
  29af44:	9300      	str	r3, [sp, #0]
  29af46:	230a      	movs	r3, #10
  29af48:	f0c9 fc3c 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  29af4c:	e7a8      	b.n	29aea0 <_ZN9GSLoading4drawEPK12StateMachine+0x48>
  29af4e:	4b20      	ldr	r3, [pc, #128]	(29afd0 <_ZN9GSLoading4drawEPK12StateMachine+0x178>)
  29af50:	210a      	movs	r1, #10
  29af52:	220a      	movs	r2, #10
  29af54:	58e3      	ldr	r3, [r4, r3]
  29af56:	6818      	ldr	r0, [r3, #0]
  29af58:	2300      	movs	r3, #0
  29af5a:	9300      	str	r3, [sp, #0]
  29af5c:	230a      	movs	r3, #10
  29af5e:	f0c9 fc31 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  29af62:	e79d      	b.n	29aea0 <_ZN9GSLoading4drawEPK12StateMachine+0x48>
  29af64:	4b1a      	ldr	r3, [pc, #104]	(29afd0 <_ZN9GSLoading4drawEPK12StateMachine+0x178>)
  29af66:	2109      	movs	r1, #9
  29af68:	220a      	movs	r2, #10
  29af6a:	58e3      	ldr	r3, [r4, r3]
  29af6c:	6818      	ldr	r0, [r3, #0]
  29af6e:	2300      	movs	r3, #0
  29af70:	9300      	str	r3, [sp, #0]
  29af72:	230a      	movs	r3, #10
  29af74:	f0c9 fc26 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  29af78:	e792      	b.n	29aea0 <_ZN9GSLoading4drawEPK12StateMachine+0x48>
  29af7a:	4b15      	ldr	r3, [pc, #84]	(29afd0 <_ZN9GSLoading4drawEPK12StateMachine+0x178>)
  29af7c:	210d      	movs	r1, #13
  29af7e:	220a      	movs	r2, #10
  29af80:	58e3      	ldr	r3, [r4, r3]
  29af82:	6818      	ldr	r0, [r3, #0]
  29af84:	2300      	movs	r3, #0
  29af86:	9300      	str	r3, [sp, #0]
  29af88:	230a      	movs	r3, #10
  29af8a:	f0c9 fc1b 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  29af8e:	e787      	b.n	29aea0 <_ZN9GSLoading4drawEPK12StateMachine+0x48>
  29af90:	4b0f      	ldr	r3, [pc, #60]	(29afd0 <_ZN9GSLoading4drawEPK12StateMachine+0x178>)
  29af92:	210e      	movs	r1, #14
  29af94:	220a      	movs	r2, #10
  29af96:	58e3      	ldr	r3, [r4, r3]
  29af98:	6818      	ldr	r0, [r3, #0]
  29af9a:	2300      	movs	r3, #0
  29af9c:	9300      	str	r3, [sp, #0]
  29af9e:	230a      	movs	r3, #10
  29afa0:	f0c9 fc10 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  29afa4:	e77c      	b.n	29aea0 <_ZN9GSLoading4drawEPK12StateMachine+0x48>
  29afa6:	46c0      	nop			(mov r8, r8)
  29afa8:	003d8d24 	.word	0x003d8d24
  29afac:	00001f14 	.word	0x00001f14
  29afb0:	0000155c 	.word	0x0000155c
  29afb4:	000179bc 	.word	0x000179bc
  29afb8:	000019ac 	.word	0x000019ac
  29afbc:	00001728 	.word	0x00001728
  29afc0:	000179e0 	.word	0x000179e0
  29afc4:	fff451fc 	.word	0xfff451fc
  29afc8:	fff451c8 	.word	0xfff451c8
  29afcc:	fff451e8 	.word	0xfff451e8
  29afd0:	00000f60 	.word	0x00000f60
