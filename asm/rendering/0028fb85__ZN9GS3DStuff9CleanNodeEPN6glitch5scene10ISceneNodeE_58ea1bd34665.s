/* _ZN9GS3DStuff9CleanNodeEPN6glitch5scene10ISceneNodeE
 * GS3DStuff::CleanNode(glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59178
 * Address: 0x0028fb85  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59178
 * Status: analysis listing
 */

0028fb84 <_ZN9GS3DStuff9CleanNodeEPN6glitch5scene10ISceneNodeE>:
  28fb84:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  28fb86:	4f17      	ldr	r7, [pc, #92]	(28fbe4 <_ZN9GS3DStuff9CleanNodeEPN6glitch5scene10ISceneNodeE+0x60>)
  28fb88:	447f      	add	r7, pc
  28fb8a:	1e06      	subs	r6, r0, #0
  28fb8c:	d023      	beq.n	28fbd6 <_ZN9GS3DStuff9CleanNodeEPN6glitch5scene10ISceneNodeE+0x52>
  28fb8e:	23f4      	movs	r3, #244
  28fb90:	1c35      	adds	r5, r6, #0
  28fb92:	58f4      	ldr	r4, [r6, r3]
  28fb94:	35f4      	adds	r5, #244
  28fb96:	e008      	b.n	28fbaa <_ZN9GS3DStuff9CleanNodeEPN6glitch5scene10ISceneNodeE+0x26>
  28fb98:	1c23      	adds	r3, r4, #0
  28fb9a:	1e5a      	subs	r2, r3, #1
  28fb9c:	4193      	sbcs	r3, r2
  28fb9e:	1f20      	subs	r0, r4, #4
  28fba0:	425b      	negs	r3, r3
  28fba2:	4018      	ands	r0, r3
  28fba4:	6824      	ldr	r4, [r4, #0]
  28fba6:	f7ff ffed 	bl	28fb84 <_ZN9GS3DStuff9CleanNodeEPN6glitch5scene10ISceneNodeE>
  28fbaa:	42a5      	cmp	r5, r4
  28fbac:	d1f4      	bne.n	28fb98 <_ZN9GS3DStuff9CleanNodeEPN6glitch5scene10ISceneNodeE+0x14>
  28fbae:	6833      	ldr	r3, [r6, #0]
  28fbb0:	1c30      	adds	r0, r6, #0
  28fbb2:	6a5b      	ldr	r3, [r3, #36]
  28fbb4:	4798      	blx	r3
  28fbb6:	490c      	ldr	r1, [pc, #48]	(28fbe8 <_ZN9GS3DStuff9CleanNodeEPN6glitch5scene10ISceneNodeE+0x64>)
  28fbb8:	1879      	adds	r1, r7, r1
  28fbba:	f7ef ea28 	blx	27f00c <_stack+0x1ff00c>
  28fbbe:	2800      	cmp	r0, #0
  28fbc0:	d009      	beq.n	28fbd6 <_ZN9GS3DStuff9CleanNodeEPN6glitch5scene10ISceneNodeE+0x52>
  28fbc2:	1c30      	adds	r0, r6, #0
  28fbc4:	f159 fd0e 	bl	3e95e4 <_ZNK6glitch5scene10ISceneNode11getChildrenEv>
  28fbc8:	6844      	ldr	r4, [r0, #4]
  28fbca:	1c30      	adds	r0, r6, #0
  28fbcc:	f159 fd0a 	bl	3e95e4 <_ZNK6glitch5scene10ISceneNode11getChildrenEv>
  28fbd0:	3004      	adds	r0, #4
  28fbd2:	4284      	cmp	r4, r0
  28fbd4:	d000      	beq.n	28fbd8 <_ZN9GS3DStuff9CleanNodeEPN6glitch5scene10ISceneNodeE+0x54>
  28fbd6:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  28fbd8:	6833      	ldr	r3, [r6, #0]
  28fbda:	1c30      	adds	r0, r6, #0
  28fbdc:	6e9b      	ldr	r3, [r3, #104]
  28fbde:	4798      	blx	r3
  28fbe0:	e7f9      	b.n	28fbd6 <_ZN9GS3DStuff9CleanNodeEPN6glitch5scene10ISceneNodeE+0x52>
  28fbe2:	46c0      	nop			(mov r8, r8)
  28fbe4:	003e3ffc 	.word	0x003e3ffc
  28fbe8:	fff447e8 	.word	0xfff447e8
