/* _ZN17CharacterAnimator7animateEPN6glitch5scene10ISceneNodeE
 * CharacterAnimator::animate(glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55406
 * Address: 0x00334bf5  Size: 0x2a
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: CharacterAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55406
 * Status: analysis listing
 */

00334bf4 <_ZN17CharacterAnimator7animateEPN6glitch5scene10ISceneNodeE>:
  334bf4:	b570      	push	{r4, r5, r6, lr}
  334bf6:	23b5      	movs	r3, #181
  334bf8:	009b      	lsls	r3, r3, #2
  334bfa:	58c3      	ldr	r3, [r0, r3]
  334bfc:	1c04      	adds	r4, r0, #0
  334bfe:	1c0d      	adds	r5, r1, #0
  334c00:	69da      	ldr	r2, [r3, #28]
  334c02:	0092      	lsls	r2, r2, #2
  334c04:	189b      	adds	r3, r3, r2
  334c06:	6858      	ldr	r0, [r3, #4]
  334c08:	6803      	ldr	r3, [r0, #0]
  334c0a:	689b      	ldr	r3, [r3, #8]
  334c0c:	4798      	blx	r3
  334c0e:	6801      	ldr	r1, [r0, #0]
  334c10:	23de      	movs	r3, #222
  334c12:	009b      	lsls	r3, r3, #2
  334c14:	58e2      	ldr	r2, [r4, r3]
  334c16:	690b      	ldr	r3, [r1, #16]
  334c18:	1c29      	adds	r1, r5, #0
  334c1a:	4798      	blx	r3
  334c1c:	bd70      	pop	{r4, r5, r6, pc}
