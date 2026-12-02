/* _ZN16PhysicAttributes18GetSceneNodeFromIDEPN6glitch5scene10ISceneNodeEi
 * PhysicAttributes::GetSceneNodeFromID(glitch::scene::ISceneNode*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55195
 * Address: 0x002a3649  Size: 0x4e
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55195
 * Status: analysis listing
 */

002a3648 <_ZN16PhysicAttributes18GetSceneNodeFromIDEPN6glitch5scene10ISceneNodeEi>:
  2a3648:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a364a:	4647      	mov	r7, r8
  2a364c:	b480      	push	{r7}
  2a364e:	23f4      	movs	r3, #244
  2a3650:	58cc      	ldr	r4, [r1, r3]
  2a3652:	680b      	ldr	r3, [r1, #0]
  2a3654:	4680      	mov	r8, r0
  2a3656:	1c08      	adds	r0, r1, #0
  2a3658:	6cdb      	ldr	r3, [r3, #76]
  2a365a:	1c0d      	adds	r5, r1, #0
  2a365c:	1c16      	adds	r6, r2, #0
  2a365e:	4798      	blx	r3
  2a3660:	1c2f      	adds	r7, r5, #0
  2a3662:	37f4      	adds	r7, #244
  2a3664:	42b0      	cmp	r0, r6
  2a3666:	d110      	bne.n	2a368a <_ZN16PhysicAttributes18GetSceneNodeFromIDEPN6glitch5scene10ISceneNodeEi+0x42>
  2a3668:	1c28      	adds	r0, r5, #0
  2a366a:	bc04      	pop	{r2}
  2a366c:	4690      	mov	r8, r2
  2a366e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a3670:	1c23      	adds	r3, r4, #0
  2a3672:	1e5a      	subs	r2, r3, #1
  2a3674:	4193      	sbcs	r3, r2
  2a3676:	1f21      	subs	r1, r4, #4
  2a3678:	425b      	negs	r3, r3
  2a367a:	4019      	ands	r1, r3
  2a367c:	4640      	mov	r0, r8
  2a367e:	1c32      	adds	r2, r6, #0
  2a3680:	f7ff ffe2 	bl	2a3648 <_ZN16PhysicAttributes18GetSceneNodeFromIDEPN6glitch5scene10ISceneNodeEi>
  2a3684:	2800      	cmp	r0, #0
  2a3686:	d104      	bne.n	2a3692 <_ZN16PhysicAttributes18GetSceneNodeFromIDEPN6glitch5scene10ISceneNodeEi+0x4a>
  2a3688:	6824      	ldr	r4, [r4, #0]
  2a368a:	42a7      	cmp	r7, r4
  2a368c:	d1f0      	bne.n	2a3670 <_ZN16PhysicAttributes18GetSceneNodeFromIDEPN6glitch5scene10ISceneNodeEi+0x28>
  2a368e:	2500      	movs	r5, #0
  2a3690:	e7ea      	b.n	2a3668 <_ZN16PhysicAttributes18GetSceneNodeFromIDEPN6glitch5scene10ISceneNodeEi+0x20>
  2a3692:	1c05      	adds	r5, r0, #0
  2a3694:	e7e8      	b.n	2a3668 <_ZN16PhysicAttributes18GetSceneNodeFromIDEPN6glitch5scene10ISceneNodeEi+0x20>
