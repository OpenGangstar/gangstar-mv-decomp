/* _ZN19CCustomSceneManager8setOceanEPN6glitch5scene10ISceneNodeE
 * CCustomSceneManager::setOcean(glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63559
 * Address: 0x002d7bb9  Size: 0xb4
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomSceneManager
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63559
 * Status: analysis listing
 */

002d7bb8 <_ZN19CCustomSceneManager8setOceanEPN6glitch5scene10ISceneNodeE>:
  2d7bb8:	b570      	push	{r4, r5, r6, lr}
  2d7bba:	23a3      	movs	r3, #163
  2d7bbc:	009b      	lsls	r3, r3, #2
  2d7bbe:	4c27      	ldr	r4, [pc, #156]	(2d7c5c <_ZN19CCustomSceneManager8setOceanEPN6glitch5scene10ISceneNodeE+0xa4>)
  2d7bc0:	58c3      	ldr	r3, [r0, r3]
  2d7bc2:	b082      	sub	sp, #8
  2d7bc4:	447c      	add	r4, pc
  2d7bc6:	1c0d      	adds	r5, r1, #0
  2d7bc8:	2b00      	cmp	r3, #0
  2d7bca:	d03d      	beq.n	2d7c48 <_ZN19CCustomSceneManager8setOceanEPN6glitch5scene10ISceneNodeE+0x90>
  2d7bcc:	6858      	ldr	r0, [r3, #4]
  2d7bce:	4e24      	ldr	r6, [pc, #144]	(2d7c60 <_ZN19CCustomSceneManager8setOceanEPN6glitch5scene10ISceneNodeE+0xa8>)
  2d7bd0:	6803      	ldr	r3, [r0, #0]
  2d7bd2:	19a6      	adds	r6, r4, r6
  2d7bd4:	6ddb      	ldr	r3, [r3, #92]
  2d7bd6:	4798      	blx	r3
  2d7bd8:	1c28      	adds	r0, r5, #0
  2d7bda:	1c31      	adds	r1, r6, #0
  2d7bdc:	f112 fd8a 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  2d7be0:	2800      	cmp	r0, #0
  2d7be2:	d031      	beq.n	2d7c48 <_ZN19CCustomSceneManager8setOceanEPN6glitch5scene10ISceneNodeE+0x90>
  2d7be4:	1c28      	adds	r0, r5, #0
  2d7be6:	1c31      	adds	r1, r6, #0
  2d7be8:	f112 fd84 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  2d7bec:	6802      	ldr	r2, [r0, #0]
  2d7bee:	1c05      	adds	r5, r0, #0
  2d7bf0:	2384      	movs	r3, #132
  2d7bf2:	58d3      	ldr	r3, [r2, r3]
  2d7bf4:	1c29      	adds	r1, r5, #0
  2d7bf6:	2200      	movs	r2, #0
  2d7bf8:	a801      	add	r0, sp, #4
  2d7bfa:	4798      	blx	r3
  2d7bfc:	9801      	ldr	r0, [sp, #4]
  2d7bfe:	f15b fd4f 	bl	4336a0 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  2d7c02:	9b01      	ldr	r3, [sp, #4]
  2d7c04:	0042      	lsls	r2, r0, #1
  2d7c06:	1810      	adds	r0, r2, r0
  2d7c08:	685b      	ldr	r3, [r3, #4]
  2d7c0a:	0080      	lsls	r0, r0, #2
  2d7c0c:	4915      	ldr	r1, [pc, #84]	(2d7c64 <_ZN19CCustomSceneManager8setOceanEPN6glitch5scene10ISceneNodeE+0xac>)
  2d7c0e:	699b      	ldr	r3, [r3, #24]
  2d7c10:	1818      	adds	r0, r3, r0
  2d7c12:	6883      	ldr	r3, [r0, #8]
  2d7c14:	685a      	ldr	r2, [r3, #4]
  2d7c16:	4011      	ands	r1, r2
  2d7c18:	6059      	str	r1, [r3, #4]
  2d7c1a:	01d1      	lsls	r1, r2, #7
  2d7c1c:	d502      	bpl.n	2d7c24 <_ZN19CCustomSceneManager8setOceanEPN6glitch5scene10ISceneNodeE+0x6c>
  2d7c1e:	2101      	movs	r1, #1
  2d7c20:	2230      	movs	r2, #48
  2d7c22:	5499      	strb	r1, [r3, r2]
  2d7c24:	682a      	ldr	r2, [r5, #0]
  2d7c26:	23d4      	movs	r3, #212
  2d7c28:	1c28      	adds	r0, r5, #0
  2d7c2a:	58d3      	ldr	r3, [r2, r3]
  2d7c2c:	218c      	movs	r1, #140
  2d7c2e:	4798      	blx	r3
  2d7c30:	4b0d      	ldr	r3, [pc, #52]	(2d7c68 <_ZN19CCustomSceneManager8setOceanEPN6glitch5scene10ISceneNodeE+0xb0>)
  2d7c32:	2200      	movs	r2, #0
  2d7c34:	58e3      	ldr	r3, [r4, r3]
  2d7c36:	9c01      	ldr	r4, [sp, #4]
  2d7c38:	701a      	strb	r2, [r3, #0]
  2d7c3a:	2c00      	cmp	r4, #0
  2d7c3c:	d004      	beq.n	2d7c48 <_ZN19CCustomSceneManager8setOceanEPN6glitch5scene10ISceneNodeE+0x90>
  2d7c3e:	6823      	ldr	r3, [r4, #0]
  2d7c40:	3b01      	subs	r3, #1
  2d7c42:	6023      	str	r3, [r4, #0]
  2d7c44:	2b00      	cmp	r3, #0
  2d7c46:	d001      	beq.n	2d7c4c <_ZN19CCustomSceneManager8setOceanEPN6glitch5scene10ISceneNodeE+0x94>
  2d7c48:	b002      	add	sp, #8
  2d7c4a:	bd70      	pop	{r4, r5, r6, pc}
  2d7c4c:	1c20      	adds	r0, r4, #0
  2d7c4e:	f15f faed 	bl	43722c <_ZN6glitch5video9CMaterialD1Ev>
  2d7c52:	1c20      	adds	r0, r4, #0
  2d7c54:	f7a9 fbe6 	bl	281424 <_ZdlPv>
  2d7c58:	e7f6      	b.n	2d7c48 <_ZN19CCustomSceneManager8setOceanEPN6glitch5scene10ISceneNodeE+0x90>
  2d7c5a:	46c0      	nop			(mov r8, r8)
  2d7c5c:	0039bfc0 	.word	0x0039bfc0
  2d7c60:	fff44a70 	.word	0xfff44a70
  2d7c64:	feffffff 	.word	0xfeffffff
  2d7c68:	000010bc 	.word	0x000010bc
