/* _ZN9Character16startParticlesFXEPN6glitch5scene10ISceneNodeEbb
 * Character::startParticlesFX(glitch::scene::ISceneNode*, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48913
 * Address: 0x0030e521  Size: 0x80
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48913
 * Status: analysis listing
 */

0030e520 <_ZN9Character16startParticlesFXEPN6glitch5scene10ISceneNodeEbb>:
  30e520:	b5f0      	push	{r4, r5, r6, r7, lr}
  30e522:	4647      	mov	r7, r8
  30e524:	b480      	push	{r7}
  30e526:	4d1c      	ldr	r5, [pc, #112]	(30e598 <_ZN9Character16startParticlesFXEPN6glitch5scene10ISceneNodeEbb+0x78>)
  30e528:	1c06      	adds	r6, r0, #0
  30e52a:	1c0f      	adds	r7, r1, #0
  30e52c:	447d      	add	r5, pc
  30e52e:	4690      	mov	r8, r2
  30e530:	2800      	cmp	r0, #0
  30e532:	d01c      	beq.n	30e56e <_ZN9Character16startParticlesFXEPN6glitch5scene10ISceneNodeEbb+0x4e>
  30e534:	f0da ffde 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  30e538:	6803      	ldr	r3, [r0, #0]
  30e53a:	6898      	ldr	r0, [r3, #8]
  30e53c:	6803      	ldr	r3, [r0, #0]
  30e53e:	6c5b      	ldr	r3, [r3, #68]
  30e540:	4798      	blx	r3
  30e542:	1e04      	subs	r4, r0, #0
  30e544:	d013      	beq.n	30e56e <_ZN9Character16startParticlesFXEPN6glitch5scene10ISceneNodeEbb+0x4e>
  30e546:	2f00      	cmp	r7, #0
  30e548:	d114      	bne.n	30e574 <_ZN9Character16startParticlesFXEPN6glitch5scene10ISceneNodeEbb+0x54>
  30e54a:	6823      	ldr	r3, [r4, #0]
  30e54c:	4642      	mov	r2, r8
  30e54e:	68db      	ldr	r3, [r3, #12]
  30e550:	2a00      	cmp	r2, #0
  30e552:	d01d      	beq.n	30e590 <_ZN9Character16startParticlesFXEPN6glitch5scene10ISceneNodeEbb+0x70>
  30e554:	6961      	ldr	r1, [r4, #20]
  30e556:	1c20      	adds	r0, r4, #0
  30e558:	4798      	blx	r3
  30e55a:	6823      	ldr	r3, [r4, #0]
  30e55c:	21fe      	movs	r1, #254
  30e55e:	1c20      	adds	r0, r4, #0
  30e560:	6c9b      	ldr	r3, [r3, #72]
  30e562:	0589      	lsls	r1, r1, #22
  30e564:	4798      	blx	r3
  30e566:	4b0d      	ldr	r3, [pc, #52]	(30e59c <_ZN9Character16startParticlesFXEPN6glitch5scene10ISceneNodeEbb+0x7c>)
  30e568:	60e6      	str	r6, [r4, #12]
  30e56a:	58eb      	ldr	r3, [r5, r3]
  30e56c:	60a3      	str	r3, [r4, #8]
  30e56e:	bc04      	pop	{r2}
  30e570:	4690      	mov	r8, r2
  30e572:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30e574:	6823      	ldr	r3, [r4, #0]
  30e576:	4642      	mov	r2, r8
  30e578:	68db      	ldr	r3, [r3, #12]
  30e57a:	2a00      	cmp	r2, #0
  30e57c:	d00a      	beq.n	30e594 <_ZN9Character16startParticlesFXEPN6glitch5scene10ISceneNodeEbb+0x74>
  30e57e:	6921      	ldr	r1, [r4, #16]
  30e580:	1c20      	adds	r0, r4, #0
  30e582:	4798      	blx	r3
  30e584:	6823      	ldr	r3, [r4, #0]
  30e586:	1c20      	adds	r0, r4, #0
  30e588:	2100      	movs	r1, #0
  30e58a:	6c9b      	ldr	r3, [r3, #72]
  30e58c:	4798      	blx	r3
  30e58e:	e7ee      	b.n	30e56e <_ZN9Character16startParticlesFXEPN6glitch5scene10ISceneNodeEbb+0x4e>
  30e590:	6921      	ldr	r1, [r4, #16]
  30e592:	e7e0      	b.n	30e556 <_ZN9Character16startParticlesFXEPN6glitch5scene10ISceneNodeEbb+0x36>
  30e594:	6961      	ldr	r1, [r4, #20]
  30e596:	e7f3      	b.n	30e580 <_ZN9Character16startParticlesFXEPN6glitch5scene10ISceneNodeEbb+0x60>
  30e598:	00365658 	.word	0x00365658
  30e59c:	00002264 	.word	0x00002264
