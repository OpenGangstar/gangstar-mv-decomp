/* _ZN12AllInOneInfo9ConstructER18AllInOneDefinition
 * AllInOneInfo::Construct(AllInOneDefinition&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69724
 * Address: 0x003149f1  Size: 0x168
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:AllInOneInfo; source-marker subsystem differs:characters
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69724
 * Status: analysis listing
 */

003149f0 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition>:
  3149f0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3149f2:	465f      	mov	r7, fp
  3149f4:	4656      	mov	r6, sl
  3149f6:	464d      	mov	r5, r9
  3149f8:	4644      	mov	r4, r8
  3149fa:	b4f0      	push	{r4, r5, r6, r7}
  3149fc:	4a50      	ldr	r2, [pc, #320]	(314b40 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x150>)
  3149fe:	b087      	sub	sp, #28
  314a00:	1c06      	adds	r6, r0, #0
  314a02:	a804      	add	r0, sp, #16
  314a04:	1c0c      	adds	r4, r1, #0
  314a06:	4692      	mov	sl, r2
  314a08:	f76c fd7e 	bl	281508 <_Z10GetMemStatR7MemStat>
  314a0c:	2300      	movs	r3, #0
  314a0e:	7033      	strb	r3, [r6, #0]
  314a10:	f76d fd04 	bl	28241c <_Z14GetVideoDriverv>
  314a14:	1c01      	adds	r1, r0, #0
  314a16:	1c20      	adds	r0, r4, #0
  314a18:	2201      	movs	r2, #1
  314a1a:	300c      	adds	r0, #12
  314a1c:	f160 ffb6 	bl	47598c <_ZNK6glitch7collada16CColladaDatabase14constructSceneEPNS_5video12IVideoDriverEb>
  314a20:	6070      	str	r0, [r6, #4]
  314a22:	6802      	ldr	r2, [r0, #0]
  314a24:	4d47      	ldr	r5, [pc, #284]	(314b44 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x154>)
  314a26:	44fa      	add	sl, pc
  314a28:	1c31      	adds	r1, r6, #0
  314a2a:	23c4      	movs	r3, #196
  314a2c:	58d3      	ldr	r3, [r2, r3]
  314a2e:	4455      	add	r5, sl
  314a30:	311c      	adds	r1, #28
  314a32:	4798      	blx	r3
  314a34:	1c29      	adds	r1, r5, #0
  314a36:	22a7      	movs	r2, #167
  314a38:	2301      	movs	r3, #1
  314a3a:	2038      	movs	r0, #56
  314a3c:	f76c fd70 	bl	281520 <_Z11CustomAllocjPKcii>
  314a40:	2100      	movs	r1, #0
  314a42:	1c04      	adds	r4, r0, #0
  314a44:	f020 ff02 	bl	33584c <_ZN17SceneAnimationSetC1Ei>
  314a48:	1c29      	adds	r1, r5, #0
  314a4a:	22a8      	movs	r2, #168
  314a4c:	2301      	movs	r3, #1
  314a4e:	6334      	str	r4, [r6, #48]
  314a50:	2058      	movs	r0, #88
  314a52:	f76c fd65 	bl	281520 <_Z11CustomAllocjPKcii>
  314a56:	1c04      	adds	r4, r0, #0
  314a58:	f01e f888 	bl	332b6c <_ZN20AnimatorTreeSelectorC1Ev>
  314a5c:	2301      	movs	r3, #1
  314a5e:	1c20      	adds	r0, r4, #0
  314a60:	6374      	str	r4, [r6, #52]
  314a62:	6871      	ldr	r1, [r6, #4]
  314a64:	6b32      	ldr	r2, [r6, #48]
  314a66:	9300      	str	r3, [sp, #0]
  314a68:	f01f fc5e 	bl	334328 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb>
  314a6c:	6870      	ldr	r0, [r6, #4]
  314a6e:	23f4      	movs	r3, #244
  314a70:	58c5      	ldr	r5, [r0, r3]
  314a72:	4b35      	ldr	r3, [pc, #212]	(314b48 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x158>)
  314a74:	4698      	mov	r8, r3
  314a76:	44d0      	add	r8, sl
  314a78:	e01d      	b.n	314ab6 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xc6>
  314a7a:	1c2b      	adds	r3, r5, #0
  314a7c:	1e5a      	subs	r2, r3, #1
  314a7e:	4193      	sbcs	r3, r2
  314a80:	425b      	negs	r3, r3
  314a82:	1f2c      	subs	r4, r5, #4
  314a84:	401c      	ands	r4, r3
  314a86:	6823      	ldr	r3, [r4, #0]
  314a88:	1c20      	adds	r0, r4, #0
  314a8a:	6a5b      	ldr	r3, [r3, #36]
  314a8c:	4798      	blx	r3
  314a8e:	4641      	mov	r1, r8
  314a90:	f76a eabc 	blx	27f00c <_stack+0x1ff00c>
  314a94:	2800      	cmp	r0, #0
  314a96:	d00c      	beq.n	314ab2 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xc2>
  314a98:	6823      	ldr	r3, [r4, #0]
  314a9a:	1c20      	adds	r0, r4, #0
  314a9c:	2100      	movs	r1, #0
  314a9e:	6c9b      	ldr	r3, [r3, #72]
  314aa0:	4798      	blx	r3
  314aa2:	68f7      	ldr	r7, [r6, #12]
  314aa4:	6933      	ldr	r3, [r6, #16]
  314aa6:	429f      	cmp	r7, r3
  314aa8:	d020      	beq.n	314aec <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xfc>
  314aaa:	603c      	str	r4, [r7, #0]
  314aac:	68f3      	ldr	r3, [r6, #12]
  314aae:	3304      	adds	r3, #4
  314ab0:	60f3      	str	r3, [r6, #12]
  314ab2:	682d      	ldr	r5, [r5, #0]
  314ab4:	6870      	ldr	r0, [r6, #4]
  314ab6:	1c03      	adds	r3, r0, #0
  314ab8:	33f4      	adds	r3, #244
  314aba:	42ab      	cmp	r3, r5
  314abc:	d1dd      	bne.n	314a7a <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x8a>
  314abe:	4923      	ldr	r1, [pc, #140]	(314b4c <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x15c>)
  314ac0:	4451      	add	r1, sl
  314ac2:	f0d5 fe17 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  314ac6:	6170      	str	r0, [r6, #20]
  314ac8:	2800      	cmp	r0, #0
  314aca:	d031      	beq.n	314b30 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x140>
  314acc:	4920      	ldr	r1, [pc, #128]	(314b50 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x160>)
  314ace:	6870      	ldr	r0, [r6, #4]
  314ad0:	4451      	add	r1, sl
  314ad2:	f0d5 fe0f 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  314ad6:	61b0      	str	r0, [r6, #24]
  314ad8:	a802      	add	r0, sp, #8
  314ada:	f76c fd15 	bl	281508 <_Z10GetMemStatR7MemStat>
  314ade:	b007      	add	sp, #28
  314ae0:	bc3c      	pop	{r2, r3, r4, r5}
  314ae2:	4690      	mov	r8, r2
  314ae4:	4699      	mov	r9, r3
  314ae6:	46a2      	mov	sl, r4
  314ae8:	46ab      	mov	fp, r5
  314aea:	bdf0      	pop	{r4, r5, r6, r7, pc}
  314aec:	68b3      	ldr	r3, [r6, #8]
  314aee:	2201      	movs	r2, #1
  314af0:	1afb      	subs	r3, r7, r3
  314af2:	109b      	asrs	r3, r3, #2
  314af4:	2b00      	cmp	r3, #0
  314af6:	d000      	beq.n	314afa <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x10a>
  314af8:	1c1a      	adds	r2, r3, #0
  314afa:	18d3      	adds	r3, r2, r3
  314afc:	009b      	lsls	r3, r3, #2
  314afe:	1c18      	adds	r0, r3, #0
  314b00:	469b      	mov	fp, r3
  314b02:	f76c fdd1 	bl	2816a8 <_Z11CustomAllocj>
  314b06:	68b1      	ldr	r1, [r6, #8]
  314b08:	4681      	mov	r9, r0
  314b0a:	1a7f      	subs	r7, r7, r1
  314b0c:	2f00      	cmp	r7, #0
  314b0e:	d003      	beq.n	314b18 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x128>
  314b10:	1c3a      	adds	r2, r7, #0
  314b12:	f769 ed12 	blx	27e538 <_stack+0x1fe538>
  314b16:	19c0      	adds	r0, r0, r7
  314b18:	1c07      	adds	r7, r0, #0
  314b1a:	c710      	stmia	r7!, {r4}
  314b1c:	68b0      	ldr	r0, [r6, #8]
  314b1e:	2100      	movs	r1, #0
  314b20:	f76c fc4a 	bl	2813b8 <_Z10CustomFreePvi>
  314b24:	464b      	mov	r3, r9
  314b26:	60b3      	str	r3, [r6, #8]
  314b28:	445b      	add	r3, fp
  314b2a:	60f7      	str	r7, [r6, #12]
  314b2c:	6133      	str	r3, [r6, #16]
  314b2e:	e7c0      	b.n	314ab2 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xc2>
  314b30:	4908      	ldr	r1, [pc, #32]	(314b54 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x164>)
  314b32:	6870      	ldr	r0, [r6, #4]
  314b34:	4451      	add	r1, sl
  314b36:	f0d5 fddd 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  314b3a:	6170      	str	r0, [r6, #20]
  314b3c:	e7c6      	b.n	314acc <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xdc>
  314b3e:	46c0      	nop			(mov r8, r8)
  314b40:	0035f15e 	.word	0x0035f15e
  314b44:	fff49878 	.word	0xfff49878
  314b48:	fff47810 	.word	0xfff47810
  314b4c:	fff4995c 	.word	0xfff4995c
  314b50:	fff498c4 	.word	0xfff498c4
  314b54:	fff498b8 	.word	0xfff498b8
