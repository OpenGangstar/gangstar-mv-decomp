/* _Z16setupRenderLayerPN6glitch5scene10ISceneNodeEi
 * setupRenderLayer(glitch::scene::ISceneNode*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68265
 * Address: 0x00339a81  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:setupRenderLayer; source-marker subsystem differs:vehicles
 * Source file candidate: Car.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68265
 * Status: analysis listing
 */

00339a80 <_Z16setupRenderLayerPN6glitch5scene10ISceneNodeEi>:
  339a80:	b570      	push	{r4, r5, r6, lr}
  339a82:	6802      	ldr	r2, [r0, #0]
  339a84:	23d4      	movs	r3, #212
  339a86:	1c05      	adds	r5, r0, #0
  339a88:	58d3      	ldr	r3, [r2, r3]
  339a8a:	1c0e      	adds	r6, r1, #0
  339a8c:	4798      	blx	r3
  339a8e:	23f4      	movs	r3, #244
  339a90:	58ec      	ldr	r4, [r5, r3]
  339a92:	35f4      	adds	r5, #244
  339a94:	e009      	b.n	339aaa <_Z16setupRenderLayerPN6glitch5scene10ISceneNodeEi+0x2a>
  339a96:	1c23      	adds	r3, r4, #0
  339a98:	1e5a      	subs	r2, r3, #1
  339a9a:	4193      	sbcs	r3, r2
  339a9c:	1f20      	subs	r0, r4, #4
  339a9e:	425b      	negs	r3, r3
  339aa0:	4018      	ands	r0, r3
  339aa2:	1c31      	adds	r1, r6, #0
  339aa4:	f7ff ffec 	bl	339a80 <_Z16setupRenderLayerPN6glitch5scene10ISceneNodeEi>
  339aa8:	6824      	ldr	r4, [r4, #0]
  339aaa:	42a5      	cmp	r5, r4
  339aac:	d1f3      	bne.n	339a96 <_Z16setupRenderLayerPN6glitch5scene10ISceneNodeEi+0x16>
  339aae:	bd70      	pop	{r4, r5, r6, pc}
