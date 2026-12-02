/* _ZN17CharacterAnimator16setAnimationClipERKN16AnimationManager4ClipEi
 * CharacterAnimator::setAnimationClip(AnimationManager::Clip const&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46114
 * Address: 0x00335595  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: CharacterAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46114
 * Status: analysis listing
 */

00335594 <_ZN17CharacterAnimator16setAnimationClipERKN16AnimationManager4ClipEi>:
  335594:	b570      	push	{r4, r5, r6, lr}
  335596:	23b4      	movs	r3, #180
  335598:	009b      	lsls	r3, r3, #2
  33559a:	58c3      	ldr	r3, [r0, r3]
  33559c:	1c04      	adds	r4, r0, #0
  33559e:	1c0d      	adds	r5, r1, #0
  3355a0:	2b00      	cmp	r3, #0
  3355a2:	d027      	beq.n	3355f4 <_ZN17CharacterAnimator16setAnimationClipERKN16AnimationManager4ClipEi+0x60>
  3355a4:	688b      	ldr	r3, [r1, #8]
  3355a6:	3301      	adds	r3, #1
  3355a8:	d024      	beq.n	3355f4 <_ZN17CharacterAnimator16setAnimationClipERKN16AnimationManager4ClipEi+0x60>
  3355aa:	1c10      	adds	r0, r2, #0
  3355ac:	f749 ebf0 	blx	27ed90 <_stack+0x1fed90>
  3355b0:	23e0      	movs	r3, #224
  3355b2:	009b      	lsls	r3, r3, #2
  3355b4:	58e1      	ldr	r1, [r4, r3]
  3355b6:	f749 ed7e 	blx	27f0b4 <_stack+0x1ff0b4>
  3355ba:	f749 e9ec 	blx	27e994 <_stack+0x1fe994>
  3355be:	1c06      	adds	r6, r0, #0
  3355c0:	69a8      	ldr	r0, [r5, #24]
  3355c2:	f7fa fbef 	bl	32fda4 <_ZN16AnimationManager14isSubAnimationEi>
  3355c6:	2800      	cmp	r0, #0
  3355c8:	d007      	beq.n	3355da <_ZN17CharacterAnimator16setAnimationClipERKN16AnimationManager4ClipEi+0x46>
  3355ca:	1c29      	adds	r1, r5, #0
  3355cc:	1c20      	adds	r0, r4, #0
  3355ce:	1c32      	adds	r2, r6, #0
  3355d0:	f7ff fec8 	bl	335364 <_ZN17CharacterAnimator15setSubAnimationERKN16AnimationManager4ClipEi>
  3355d4:	1c05      	adds	r5, r0, #0
  3355d6:	1c28      	adds	r0, r5, #0
  3355d8:	bd70      	pop	{r4, r5, r6, pc}
  3355da:	1c29      	adds	r1, r5, #0
  3355dc:	1c20      	adds	r0, r4, #0
  3355de:	1c32      	adds	r2, r6, #0
  3355e0:	f7ff ff64 	bl	3354ac <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi>
  3355e4:	1e05      	subs	r5, r0, #0
  3355e6:	d0f6      	beq.n	3355d6 <_ZN17CharacterAnimator16setAnimationClipERKN16AnimationManager4ClipEi+0x42>
  3355e8:	23ae      	movs	r3, #174
  3355ea:	009b      	lsls	r3, r3, #2
  3355ec:	58e0      	ldr	r0, [r4, r3]
  3355ee:	f7d9 fbe9 	bl	30edc4 <_ZN9Character18updateSubAnimationEv>
  3355f2:	e7f0      	b.n	3355d6 <_ZN17CharacterAnimator16setAnimationClipERKN16AnimationManager4ClipEi+0x42>
  3355f4:	2500      	movs	r5, #0
  3355f6:	e7ee      	b.n	3355d6 <_ZN17CharacterAnimator16setAnimationClipERKN16AnimationManager4ClipEi+0x42>
