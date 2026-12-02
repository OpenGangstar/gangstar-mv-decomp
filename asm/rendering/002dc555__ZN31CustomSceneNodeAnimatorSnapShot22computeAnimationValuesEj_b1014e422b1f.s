/* _ZN31CustomSceneNodeAnimatorSnapShot22computeAnimationValuesEj
 * CustomSceneNodeAnimatorSnapShot::computeAnimationValues(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50605
 * Address: 0x002dc555  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorSnapShot
 * Source file candidate: CustomSceneNodeAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50605
 * Status: analysis listing
 */

002dc554 <_ZN31CustomSceneNodeAnimatorSnapShot22computeAnimationValuesEj>:
  2dc554:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2dc556:	4657      	mov	r7, sl
  2dc558:	4646      	mov	r6, r8
  2dc55a:	b4c0      	push	{r6, r7}
  2dc55c:	6803      	ldr	r3, [r0, #0]
  2dc55e:	1c05      	adds	r5, r0, #0
  2dc560:	6f1b      	ldr	r3, [r3, #112]
  2dc562:	4798      	blx	r3
  2dc564:	6eaf      	ldr	r7, [r5, #104]
  2dc566:	4682      	mov	sl, r0
  2dc568:	2800      	cmp	r0, #0
  2dc56a:	dd17      	ble.n	2dc59c <_ZN31CustomSceneNodeAnimatorSnapShot22computeAnimationValuesEj+0x48>
  2dc56c:	2400      	movs	r4, #0
  2dc56e:	6aaa      	ldr	r2, [r5, #40]
  2dc570:	00a3      	lsls	r3, r4, #2
  2dc572:	58d2      	ldr	r2, [r2, r3]
  2dc574:	4690      	mov	r8, r2
  2dc576:	6eea      	ldr	r2, [r5, #108]
  2dc578:	58d3      	ldr	r3, [r2, r3]
  2dc57a:	2b00      	cmp	r3, #0
  2dc57c:	d00b      	beq.n	2dc596 <_ZN31CustomSceneNodeAnimatorSnapShot22computeAnimationValuesEj+0x42>
  2dc57e:	682b      	ldr	r3, [r5, #0]
  2dc580:	1c21      	adds	r1, r4, #0
  2dc582:	1c28      	adds	r0, r5, #0
  2dc584:	6f5b      	ldr	r3, [r3, #116]
  2dc586:	4798      	blx	r3
  2dc588:	1c06      	adds	r6, r0, #0
  2dc58a:	1c39      	adds	r1, r7, #0
  2dc58c:	4640      	mov	r0, r8
  2dc58e:	1c32      	adds	r2, r6, #0
  2dc590:	f7a2 eb8c 	blx	27ecac <_stack+0x1fecac>
  2dc594:	19bf      	adds	r7, r7, r6
  2dc596:	3401      	adds	r4, #1
  2dc598:	45a2      	cmp	sl, r4
  2dc59a:	dce8      	bgt.n	2dc56e <_ZN31CustomSceneNodeAnimatorSnapShot22computeAnimationValuesEj+0x1a>
  2dc59c:	bc0c      	pop	{r2, r3}
  2dc59e:	4690      	mov	r8, r2
  2dc5a0:	469a      	mov	sl, r3
  2dc5a2:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
