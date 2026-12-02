/* _ZN11LevelObject13grabSceneNodeEiPPPv
 * LevelObject::grabSceneNode(int, void***)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50381
 * Address: 0x002a1ad9  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50381
 * Status: analysis listing
 */

002a1ad8 <_ZN11LevelObject13grabSceneNodeEiPPPv>:
  2a1ad8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a1ada:	4647      	mov	r7, r8
  2a1adc:	b480      	push	{r7}
  2a1ade:	4b1a      	ldr	r3, [pc, #104]	(2a1b48 <_ZN11LevelObject13grabSceneNodeEiPPPv+0x70>)
  2a1ae0:	1c17      	adds	r7, r2, #0
  2a1ae2:	4a1a      	ldr	r2, [pc, #104]	(2a1b4c <_ZN11LevelObject13grabSceneNodeEiPPPv+0x74>)
  2a1ae4:	447b      	add	r3, pc
  2a1ae6:	2624      	movs	r6, #36
  2a1ae8:	589d      	ldr	r5, [r3, r2]
  2a1aea:	5d83      	ldrb	r3, [r0, r6]
  2a1aec:	b086      	sub	sp, #24
  2a1aee:	1c04      	adds	r4, r0, #0
  2a1af0:	5ceb      	ldrb	r3, [r5, r3]
  2a1af2:	4688      	mov	r8, r1
  2a1af4:	2bff      	cmp	r3, #255
  2a1af6:	d024      	beq.n	2a1b42 <_ZN11LevelObject13grabSceneNodeEiPPPv+0x6a>
  2a1af8:	6900      	ldr	r0, [r0, #16]
  2a1afa:	2800      	cmp	r0, #0
  2a1afc:	d003      	beq.n	2a1b06 <_ZN11LevelObject13grabSceneNodeEiPPPv+0x2e>
  2a1afe:	b006      	add	sp, #24
  2a1b00:	bc04      	pop	{r2}
  2a1b02:	4690      	mov	r8, r2
  2a1b04:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a1b06:	f011 ff0f 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  2a1b0a:	5da3      	ldrb	r3, [r4, r6]
  2a1b0c:	1c22      	adds	r2, r4, #0
  2a1b0e:	5ce9      	ldrb	r1, [r5, r3]
  2a1b10:	4643      	mov	r3, r8
  2a1b12:	9700      	str	r7, [sp, #0]
  2a1b14:	f012 fa24 	bl	2b3f60 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv>
  2a1b18:	6120      	str	r0, [r4, #16]
  2a1b1a:	6802      	ldr	r2, [r0, #0]
  2a1b1c:	23a4      	movs	r3, #164
  2a1b1e:	a903      	add	r1, sp, #12
  2a1b20:	58d3      	ldr	r3, [r2, r3]
  2a1b22:	2200      	movs	r2, #0
  2a1b24:	604a      	str	r2, [r1, #4]
  2a1b26:	608a      	str	r2, [r1, #8]
  2a1b28:	9203      	str	r2, [sp, #12]
  2a1b2a:	4798      	blx	r3
  2a1b2c:	6920      	ldr	r0, [r4, #16]
  2a1b2e:	23b8      	movs	r3, #184
  2a1b30:	2100      	movs	r1, #0
  2a1b32:	6802      	ldr	r2, [r0, #0]
  2a1b34:	58d3      	ldr	r3, [r2, r3]
  2a1b36:	4798      	blx	r3
  2a1b38:	6920      	ldr	r0, [r4, #16]
  2a1b3a:	2101      	movs	r1, #1
  2a1b3c:	6803      	ldr	r3, [r0, #0]
  2a1b3e:	6c9b      	ldr	r3, [r3, #72]
  2a1b40:	4798      	blx	r3
  2a1b42:	6920      	ldr	r0, [r4, #16]
  2a1b44:	e7db      	b.n	2a1afe <_ZN11LevelObject13grabSceneNodeEiPPPv+0x26>
  2a1b46:	46c0      	nop			(mov r8, r8)
  2a1b48:	003d20a0 	.word	0x003d20a0
  2a1b4c:	00001e74 	.word	0x00001e74
