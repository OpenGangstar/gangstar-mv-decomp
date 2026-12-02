/* _ZL16setupRenderLayerPN6glitch5scene10ISceneNodeEi.clone.1
 * _ZL16setupRenderLayerPN6glitch5scene10ISceneNodeEi.clone.1
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14028
 * Address: 0x00344099  Size: 0x2e
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:setupRenderLayer; source-marker subsystem differs:vehicles
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: (13956, 'Moto.cpp')
 * Alias local source evidence: [(13956, 'Moto.cpp')]
 * Alias symbol indices: 14028
 * Status: analysis listing
 */

00344098 <_ZL16setupRenderLayerPN6glitch5scene10ISceneNodeEi.clone.1>:
  344098:	b570      	push	{r4, r5, r6, lr}
  34409a:	6802      	ldr	r2, [r0, #0]
  34409c:	23d4      	movs	r3, #212
  34409e:	2197      	movs	r1, #151
  3440a0:	58d3      	ldr	r3, [r2, r3]
  3440a2:	1c05      	adds	r5, r0, #0
  3440a4:	4798      	blx	r3
  3440a6:	23f4      	movs	r3, #244
  3440a8:	58ec      	ldr	r4, [r5, r3]
  3440aa:	35f4      	adds	r5, #244
  3440ac:	e008      	b.n	3440c0 <_ZL16setupRenderLayerPN6glitch5scene10ISceneNodeEi.clone.1+0x28>
  3440ae:	1c23      	adds	r3, r4, #0
  3440b0:	1e5a      	subs	r2, r3, #1
  3440b2:	4193      	sbcs	r3, r2
  3440b4:	1f20      	subs	r0, r4, #4
  3440b6:	425b      	negs	r3, r3
  3440b8:	4018      	ands	r0, r3
  3440ba:	f7ff ffed 	bl	344098 <_ZL16setupRenderLayerPN6glitch5scene10ISceneNodeEi.clone.1>
  3440be:	6824      	ldr	r4, [r4, #0]
  3440c0:	42ac      	cmp	r4, r5
  3440c2:	d1f4      	bne.n	3440ae <_ZL16setupRenderLayerPN6glitch5scene10ISceneNodeEi.clone.1+0x16>
  3440c4:	bd70      	pop	{r4, r5, r6, pc}
