/* _ZN17CharacterAnimator11resetMotionEPN6glitch5scene10ISceneNodeEi
 * CharacterAnimator::resetMotion(glitch::scene::ISceneNode*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63112
 * Address: 0x00334d19  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: CharacterAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63112
 * Status: analysis listing
 */

00334d18 <_ZN17CharacterAnimator11resetMotionEPN6glitch5scene10ISceneNodeEi>:
  334d18:	b570      	push	{r4, r5, r6, lr}
  334d1a:	1c15      	adds	r5, r2, #0
  334d1c:	1c04      	adds	r4, r0, #0
  334d1e:	f7ff ff69 	bl	334bf4 <_ZN17CharacterAnimator7animateEPN6glitch5scene10ISceneNodeE>
  334d22:	1c2b      	adds	r3, r5, #0
  334d24:	1c20      	adds	r0, r4, #0
  334d26:	2100      	movs	r1, #0
  334d28:	2201      	movs	r2, #1
  334d2a:	f7ff ff79 	bl	334c20 <_ZN17CharacterAnimator12updateMotionEbbi>
  334d2e:	bd70      	pop	{r4, r5, r6, pc}
