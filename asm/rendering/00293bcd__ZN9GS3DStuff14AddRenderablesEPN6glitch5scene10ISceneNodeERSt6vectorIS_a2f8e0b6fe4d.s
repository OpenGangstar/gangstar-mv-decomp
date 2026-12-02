/* _ZN9GS3DStuff14AddRenderablesEPN6glitch5scene10ISceneNodeERSt6vectorIS3_13GameAllocatorIS3_EENS1_17E_SCENE_NODE_TYPEE
 * GS3DStuff::AddRenderables(glitch::scene::ISceneNode*, std::vector<glitch::scene::ISceneNode*, GameAllocator<glitch::scene::ISceneNode*> >&, glitch::scene::E_SCENE_NODE_TYPE)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61029
 * Address: 0x00293bcd  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61029
 * Status: analysis listing
 */

00293bcc <_ZN9GS3DStuff14AddRenderablesEPN6glitch5scene10ISceneNodeERSt6vectorIS3_13GameAllocatorIS3_EENS1_17E_SCENE_NODE_TYPEE>:
  293bcc:	b570      	push	{r4, r5, r6, lr}
  293bce:	b082      	sub	sp, #8
  293bd0:	9001      	str	r0, [sp, #4]
  293bd2:	1c0e      	adds	r6, r1, #0
  293bd4:	1c15      	adds	r5, r2, #0
  293bd6:	2800      	cmp	r0, #0
  293bd8:	d01b      	beq.n	293c12 <_ZN9GS3DStuff14AddRenderablesEPN6glitch5scene10ISceneNodeERSt6vectorIS3_13GameAllocatorIS3_EENS1_17E_SCENE_NODE_TYPEE+0x46>
  293bda:	6802      	ldr	r2, [r0, #0]
  293bdc:	23bc      	movs	r3, #188
  293bde:	58d2      	ldr	r2, [r2, r3]
  293be0:	4790      	blx	r2
  293be2:	42a8      	cmp	r0, r5
  293be4:	d017      	beq.n	293c16 <_ZN9GS3DStuff14AddRenderablesEPN6glitch5scene10ISceneNodeERSt6vectorIS3_13GameAllocatorIS3_EENS1_17E_SCENE_NODE_TYPEE+0x4a>
  293be6:	4b1e      	ldr	r3, [pc, #120]	(293c60 <_ZN9GS3DStuff14AddRenderablesEPN6glitch5scene10ISceneNodeERSt6vectorIS3_13GameAllocatorIS3_EENS1_17E_SCENE_NODE_TYPEE+0x94>)
  293be8:	429d      	cmp	r5, r3
  293bea:	d020      	beq.n	293c2e <_ZN9GS3DStuff14AddRenderablesEPN6glitch5scene10ISceneNodeERSt6vectorIS3_13GameAllocatorIS3_EENS1_17E_SCENE_NODE_TYPEE+0x62>
  293bec:	9b01      	ldr	r3, [sp, #4]
  293bee:	22f4      	movs	r2, #244
  293bf0:	589c      	ldr	r4, [r3, r2]
  293bf2:	e00b      	b.n	293c0c <_ZN9GS3DStuff14AddRenderablesEPN6glitch5scene10ISceneNodeERSt6vectorIS3_13GameAllocatorIS3_EENS1_17E_SCENE_NODE_TYPEE+0x40>
  293bf4:	1c23      	adds	r3, r4, #0
  293bf6:	1e5a      	subs	r2, r3, #1
  293bf8:	4193      	sbcs	r3, r2
  293bfa:	425b      	negs	r3, r3
  293bfc:	1f20      	subs	r0, r4, #4
  293bfe:	4018      	ands	r0, r3
  293c00:	1c31      	adds	r1, r6, #0
  293c02:	1c2a      	adds	r2, r5, #0
  293c04:	f7ff ffe2 	bl	293bcc <_ZN9GS3DStuff14AddRenderablesEPN6glitch5scene10ISceneNodeERSt6vectorIS3_13GameAllocatorIS3_EENS1_17E_SCENE_NODE_TYPEE>
  293c08:	6824      	ldr	r4, [r4, #0]
  293c0a:	9b01      	ldr	r3, [sp, #4]
  293c0c:	33f4      	adds	r3, #244
  293c0e:	42a3      	cmp	r3, r4
  293c10:	d1f0      	bne.n	293bf4 <_ZN9GS3DStuff14AddRenderablesEPN6glitch5scene10ISceneNodeERSt6vectorIS3_13GameAllocatorIS3_EENS1_17E_SCENE_NODE_TYPEE+0x28>
  293c12:	b002      	add	sp, #8
  293c14:	bd70      	pop	{r4, r5, r6, pc}
  293c16:	6871      	ldr	r1, [r6, #4]
  293c18:	68b3      	ldr	r3, [r6, #8]
  293c1a:	4299      	cmp	r1, r3
  293c1c:	d016      	beq.n	293c4c <_ZN9GS3DStuff14AddRenderablesEPN6glitch5scene10ISceneNodeERSt6vectorIS3_13GameAllocatorIS3_EENS1_17E_SCENE_NODE_TYPEE+0x80>
  293c1e:	9b01      	ldr	r3, [sp, #4]
  293c20:	600b      	str	r3, [r1, #0]
  293c22:	6873      	ldr	r3, [r6, #4]
  293c24:	3304      	adds	r3, #4
  293c26:	6073      	str	r3, [r6, #4]
  293c28:	4b0d      	ldr	r3, [pc, #52]	(293c60 <_ZN9GS3DStuff14AddRenderablesEPN6glitch5scene10ISceneNodeERSt6vectorIS3_13GameAllocatorIS3_EENS1_17E_SCENE_NODE_TYPEE+0x94>)
  293c2a:	429d      	cmp	r5, r3
  293c2c:	d1de      	bne.n	293bec <_ZN9GS3DStuff14AddRenderablesEPN6glitch5scene10ISceneNodeERSt6vectorIS3_13GameAllocatorIS3_EENS1_17E_SCENE_NODE_TYPEE+0x20>
  293c2e:	9801      	ldr	r0, [sp, #4]
  293c30:	2101      	movs	r1, #1
  293c32:	6803      	ldr	r3, [r0, #0]
  293c34:	6c9b      	ldr	r3, [r3, #72]
  293c36:	4798      	blx	r3
  293c38:	6871      	ldr	r1, [r6, #4]
  293c3a:	68b3      	ldr	r3, [r6, #8]
  293c3c:	4299      	cmp	r1, r3
  293c3e:	d00a      	beq.n	293c56 <_ZN9GS3DStuff14AddRenderablesEPN6glitch5scene10ISceneNodeERSt6vectorIS3_13GameAllocatorIS3_EENS1_17E_SCENE_NODE_TYPEE+0x8a>
  293c40:	9b01      	ldr	r3, [sp, #4]
  293c42:	600b      	str	r3, [r1, #0]
  293c44:	6873      	ldr	r3, [r6, #4]
  293c46:	3304      	adds	r3, #4
  293c48:	6073      	str	r3, [r6, #4]
  293c4a:	e7cf      	b.n	293bec <_ZN9GS3DStuff14AddRenderablesEPN6glitch5scene10ISceneNodeERSt6vectorIS3_13GameAllocatorIS3_EENS1_17E_SCENE_NODE_TYPEE+0x20>
  293c4c:	1c30      	adds	r0, r6, #0
  293c4e:	aa01      	add	r2, sp, #4
  293c50:	f7ff ff90 	bl	293b74 <_ZNSt6vectorIPN6glitch5scene10ISceneNodeE13GameAllocatorIS3_EE18_M_insert_overflowEPS3_RKS3_RKSt11__true_typejb.clone.9>
  293c54:	e7c7      	b.n	293be6 <_ZN9GS3DStuff14AddRenderablesEPN6glitch5scene10ISceneNodeERSt6vectorIS3_13GameAllocatorIS3_EENS1_17E_SCENE_NODE_TYPEE+0x1a>
  293c56:	1c30      	adds	r0, r6, #0
  293c58:	aa01      	add	r2, sp, #4
  293c5a:	f7ff ff8b 	bl	293b74 <_ZNSt6vectorIPN6glitch5scene10ISceneNodeE13GameAllocatorIS3_EE18_M_insert_overflowEPS3_RKS3_RKSt11__true_typejb.clone.9>
  293c5e:	e7c5      	b.n	293bec <_ZN9GS3DStuff14AddRenderablesEPN6glitch5scene10ISceneNodeERSt6vectorIS3_13GameAllocatorIS3_EENS1_17E_SCENE_NODE_TYPEE+0x20>
  293c60:	5f796e61 	.word	0x5f796e61
