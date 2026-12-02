/* _ZN14ScriptCommands6Dialog6updateEi
 * ScriptCommands::Dialog::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69665
 * Address: 0x002fca39  Size: 0x178
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69665
 * Status: analysis listing
 */

002fca38 <_ZN14ScriptCommands6Dialog6updateEi>:
  2fca38:	b5f0      	push	{r4, r5, r6, r7, lr}
  2fca3a:	4657      	mov	r7, sl
  2fca3c:	464e      	mov	r6, r9
  2fca3e:	4645      	mov	r5, r8
  2fca40:	b4e0      	push	{r5, r6, r7}
  2fca42:	6843      	ldr	r3, [r0, #4]
  2fca44:	1c04      	adds	r4, r0, #0
  2fca46:	1c0f      	adds	r7, r1, #0
  2fca48:	695b      	ldr	r3, [r3, #20]
  2fca4a:	4d56      	ldr	r5, [pc, #344]	(2fcba4 <_ZN14ScriptCommands6Dialog6updateEi+0x16c>)
  2fca4c:	4698      	mov	r8, r3
  2fca4e:	f785 fcdb 	bl	282408 <_ZN11Application11GetInstanceEv>
  2fca52:	f7a2 fbfb 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  2fca56:	f00c f997 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fca5a:	1c06      	adds	r6, r0, #0
  2fca5c:	f059 fa3e 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2fca60:	6c23      	ldr	r3, [r4, #64]
  2fca62:	447d      	add	r5, pc
  2fca64:	4682      	mov	sl, r0
  2fca66:	1bdb      	subs	r3, r3, r7
  2fca68:	6423      	str	r3, [r4, #64]
  2fca6a:	6b63      	ldr	r3, [r4, #52]
  2fca6c:	1bdb      	subs	r3, r3, r7
  2fca6e:	6363      	str	r3, [r4, #52]
  2fca70:	6ba3      	ldr	r3, [r4, #56]
  2fca72:	1bdf      	subs	r7, r3, r7
  2fca74:	63a7      	str	r7, [r4, #56]
  2fca76:	7e33      	ldrb	r3, [r6, #24]
  2fca78:	2b00      	cmp	r3, #0
  2fca7a:	d000      	beq.n	2fca7e <_ZN14ScriptCommands6Dialog6updateEi+0x46>
  2fca7c:	e07a      	b.n	2fcb74 <_ZN14ScriptCommands6Dialog6updateEi+0x13c>
  2fca7e:	6a23      	ldr	r3, [r4, #32]
  2fca80:	2b00      	cmp	r3, #0
  2fca82:	da00      	bge.n	2fca86 <_ZN14ScriptCommands6Dialog6updateEi+0x4e>
  2fca84:	e073      	b.n	2fcb6e <_ZN14ScriptCommands6Dialog6updateEi+0x136>
  2fca86:	f7a2 fbe1 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  2fca8a:	4641      	mov	r1, r8
  2fca8c:	312c      	adds	r1, #44
  2fca8e:	6a22      	ldr	r2, [r4, #32]
  2fca90:	f033 f9b6 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  2fca94:	4642      	mov	r2, r8
  2fca96:	6a63      	ldr	r3, [r4, #36]
  2fca98:	2a00      	cmp	r2, #0
  2fca9a:	d023      	beq.n	2fcae4 <_ZN14ScriptCommands6Dialog6updateEi+0xac>
  2fca9c:	425a      	negs	r2, r3
  2fca9e:	4153      	adcs	r3, r2
  2fcaa0:	2800      	cmp	r0, #0
  2fcaa2:	da00      	bge.n	2fcaa6 <_ZN14ScriptCommands6Dialog6updateEi+0x6e>
  2fcaa4:	e074      	b.n	2fcb90 <_ZN14ScriptCommands6Dialog6updateEi+0x158>
  2fcaa6:	2b00      	cmp	r3, #0
  2fcaa8:	d01c      	beq.n	2fcae4 <_ZN14ScriptCommands6Dialog6updateEi+0xac>
  2fcaaa:	f033 f97b 	bl	32fda4 <_ZN16AnimationManager14isSubAnimationEi>
  2fcaae:	2301      	movs	r3, #1
  2fcab0:	4043      	eors	r3, r0
  2fcab2:	4647      	mov	r7, r8
  2fcab4:	061b      	lsls	r3, r3, #24
  2fcab6:	0e1b      	lsrs	r3, r3, #24
  2fcab8:	372c      	adds	r7, #44
  2fcaba:	1c1a      	adds	r2, r3, #0
  2fcabc:	6a21      	ldr	r1, [r4, #32]
  2fcabe:	1c38      	adds	r0, r7, #0
  2fcac0:	4699      	mov	r9, r3
  2fcac2:	f038 fdc1 	bl	335648 <_ZNK17CharacterAnimator18isCurrentAnimationEib>
  2fcac6:	4649      	mov	r1, r9
  2fcac8:	4680      	mov	r8, r0
  2fcaca:	1c38      	adds	r0, r7, #0
  2fcacc:	f038 f888 	bl	334be0 <_ZNK17CharacterAnimator16isAnimationEndedEb>
  2fcad0:	4643      	mov	r3, r8
  2fcad2:	1e5a      	subs	r2, r3, #1
  2fcad4:	4193      	sbcs	r3, r2
  2fcad6:	425b      	negs	r3, r3
  2fcad8:	4018      	ands	r0, r3
  2fcada:	6260      	str	r0, [r4, #36]
  2fcadc:	2345      	movs	r3, #69
  2fcade:	5ce3      	ldrb	r3, [r4, r3]
  2fcae0:	2b00      	cmp	r3, #0
  2fcae2:	d05b      	beq.n	2fcb9c <_ZN14ScriptCommands6Dialog6updateEi+0x164>
  2fcae4:	4b30      	ldr	r3, [pc, #192]	(2fcba8 <_ZN14ScriptCommands6Dialog6updateEi+0x170>)
  2fcae6:	58eb      	ldr	r3, [r5, r3]
  2fcae8:	781b      	ldrb	r3, [r3, #0]
  2fcaea:	2b00      	cmp	r3, #0
  2fcaec:	d10d      	bne.n	2fcb0a <_ZN14ScriptCommands6Dialog6updateEi+0xd2>
  2fcaee:	4b2f      	ldr	r3, [pc, #188]	(2fcbac <_ZN14ScriptCommands6Dialog6updateEi+0x174>)
  2fcaf0:	58eb      	ldr	r3, [r5, r3]
  2fcaf2:	681b      	ldr	r3, [r3, #0]
  2fcaf4:	3301      	adds	r3, #1
  2fcaf6:	d008      	beq.n	2fcb0a <_ZN14ScriptCommands6Dialog6updateEi+0xd2>
  2fcaf8:	7e33      	ldrb	r3, [r6, #24]
  2fcafa:	2000      	movs	r0, #0
  2fcafc:	2b00      	cmp	r3, #0
  2fcafe:	d10a      	bne.n	2fcb16 <_ZN14ScriptCommands6Dialog6updateEi+0xde>
  2fcb00:	bc1c      	pop	{r2, r3, r4}
  2fcb02:	4690      	mov	r8, r2
  2fcb04:	4699      	mov	r9, r3
  2fcb06:	46a2      	mov	sl, r4
  2fcb08:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2fcb0a:	6ba3      	ldr	r3, [r4, #56]
  2fcb0c:	2b00      	cmp	r3, #0
  2fcb0e:	dcf3      	bgt.n	2fcaf8 <_ZN14ScriptCommands6Dialog6updateEi+0xc0>
  2fcb10:	6b63      	ldr	r3, [r4, #52]
  2fcb12:	2b00      	cmp	r3, #0
  2fcb14:	dcf0      	bgt.n	2fcaf8 <_ZN14ScriptCommands6Dialog6updateEi+0xc0>
  2fcb16:	1c30      	adds	r0, r6, #0
  2fcb18:	2100      	movs	r1, #0
  2fcb1a:	2501      	movs	r5, #1
  2fcb1c:	f00a f938 	bl	306d90 <_ZN13ScriptManager15setAnimBarsDownEN15ECinematics_hud5EAnimE>
  2fcb20:	426d      	negs	r5, r5
  2fcb22:	1c30      	adds	r0, r6, #0
  2fcb24:	2101      	movs	r1, #1
  2fcb26:	f00a f935 	bl	306d94 <_ZN13ScriptManager13setAnimBarsUpEN15ECinematics_hud5EAnimE>
  2fcb2a:	2102      	movs	r1, #2
  2fcb2c:	1c2a      	adds	r2, r5, #0
  2fcb2e:	2300      	movs	r3, #0
  2fcb30:	6365      	str	r5, [r4, #52]
  2fcb32:	4650      	mov	r0, sl
  2fcb34:	f058 fb9e 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2fcb38:	4650      	mov	r0, sl
  2fcb3a:	f058 f945 	bl	354dc8 <_ZN11MenuManager15hideDialogArrowEv>
  2fcb3e:	f059 f9cd 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2fcb42:	2114      	movs	r1, #20
  2fcb44:	1c2a      	adds	r2, r5, #0
  2fcb46:	2300      	movs	r3, #0
  2fcb48:	f058 fb94 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2fcb4c:	f059 f9c6 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2fcb50:	2300      	movs	r3, #0
  2fcb52:	2115      	movs	r1, #21
  2fcb54:	1c2a      	adds	r2, r5, #0
  2fcb56:	f058 fb8d 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2fcb5a:	2345      	movs	r3, #69
  2fcb5c:	5ce3      	ldrb	r3, [r4, r3]
  2fcb5e:	2001      	movs	r0, #1
  2fcb60:	2b00      	cmp	r3, #0
  2fcb62:	d1cd      	bne.n	2fcb00 <_ZN14ScriptCommands6Dialog6updateEi+0xc8>
  2fcb64:	1c20      	adds	r0, r4, #0
  2fcb66:	f7fd fc85 	bl	2fa474 <_ZN14ScriptCommands6Dialog18setListenAnimationEv>
  2fcb6a:	2001      	movs	r0, #1
  2fcb6c:	e7c8      	b.n	2fcb00 <_ZN14ScriptCommands6Dialog6updateEi+0xc8>
  2fcb6e:	2001      	movs	r0, #1
  2fcb70:	4240      	negs	r0, r0
  2fcb72:	e78f      	b.n	2fca94 <_ZN14ScriptCommands6Dialog6updateEi+0x5c>
  2fcb74:	1c30      	adds	r0, r6, #0
  2fcb76:	f00a f923 	bl	306dc0 <_ZNK13ScriptManager13canSkipDialogEv>
  2fcb7a:	2800      	cmp	r0, #0
  2fcb7c:	d100      	bne.n	2fcb80 <_ZN14ScriptCommands6Dialog6updateEi+0x148>
  2fcb7e:	e77e      	b.n	2fca7e <_ZN14ScriptCommands6Dialog6updateEi+0x46>
  2fcb80:	1c20      	adds	r0, r4, #0
  2fcb82:	f7ff ff17 	bl	2fc9b4 <_ZN14ScriptCommands6Dialog3endEv>
  2fcb86:	1c30      	adds	r0, r6, #0
  2fcb88:	2100      	movs	r1, #0
  2fcb8a:	f00a f91d 	bl	306dc8 <_ZN13ScriptManager16setCanSkipDialogEb>
  2fcb8e:	e776      	b.n	2fca7e <_ZN14ScriptCommands6Dialog6updateEi+0x46>
  2fcb90:	2b00      	cmp	r3, #0
  2fcb92:	d0a7      	beq.n	2fcae4 <_ZN14ScriptCommands6Dialog6updateEi+0xac>
  2fcb94:	2345      	movs	r3, #69
  2fcb96:	5ce3      	ldrb	r3, [r4, r3]
  2fcb98:	2b00      	cmp	r3, #0
  2fcb9a:	d1a3      	bne.n	2fcae4 <_ZN14ScriptCommands6Dialog6updateEi+0xac>
  2fcb9c:	1c20      	adds	r0, r4, #0
  2fcb9e:	f7fd fc69 	bl	2fa474 <_ZN14ScriptCommands6Dialog18setListenAnimationEv>
  2fcba2:	e79f      	b.n	2fcae4 <_ZN14ScriptCommands6Dialog6updateEi+0xac>
  2fcba4:	00377122 	.word	0x00377122
  2fcba8:	0000272c 	.word	0x0000272c
  2fcbac:	000013d4 	.word	0x000013d4
