/* _ZN13ScriptManager22updateRandomAnimationsEv
 * ScriptManager::updateRandomAnimations()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72442
 * Address: 0x003073c5  Size: 0x72
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72442
 * Status: analysis listing
 */

003073c4 <_ZN13ScriptManager22updateRandomAnimationsEv>:
  3073c4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  3073c6:	4657      	mov	r7, sl
  3073c8:	4646      	mov	r6, r8
  3073ca:	b4c0      	push	{r6, r7}
  3073cc:	4682      	mov	sl, r0
  3073ce:	f797 ff3d 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  3073d2:	23cc      	movs	r3, #204
  3073d4:	009b      	lsls	r3, r3, #2
  3073d6:	1c1c      	adds	r4, r3, #0
  3073d8:	2301      	movs	r3, #1
  3073da:	1c07      	adds	r7, r0, #0
  3073dc:	4454      	add	r4, sl
  3073de:	2500      	movs	r5, #0
  3073e0:	4698      	mov	r8, r3
  3073e2:	e003      	b.n	3073ec <_ZN13ScriptManager22updateRandomAnimationsEv+0x28>
  3073e4:	3501      	adds	r5, #1
  3073e6:	3410      	adds	r4, #16
  3073e8:	2d08      	cmp	r5, #8
  3073ea:	d020      	beq.n	30742e <_ZN13ScriptManager22updateRandomAnimationsEv+0x6a>
  3073ec:	6826      	ldr	r6, [r4, #0]
  3073ee:	2e00      	cmp	r6, #0
  3073f0:	d0f8      	beq.n	3073e4 <_ZN13ScriptManager22updateRandomAnimationsEv+0x20>
  3073f2:	362c      	adds	r6, #44
  3073f4:	1c31      	adds	r1, r6, #0
  3073f6:	68e2      	ldr	r2, [r4, #12]
  3073f8:	1c38      	adds	r0, r7, #0
  3073fa:	f028 fd01 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  3073fe:	f028 fcd1 	bl	32fda4 <_ZN16AnimationManager14isSubAnimationEi>
  307402:	4641      	mov	r1, r8
  307404:	4041      	eors	r1, r0
  307406:	0609      	lsls	r1, r1, #24
  307408:	0e09      	lsrs	r1, r1, #24
  30740a:	1c30      	adds	r0, r6, #0
  30740c:	f02d fbe8 	bl	334be0 <_ZNK17CharacterAnimator16isAnimationEndedEb>
  307410:	2800      	cmp	r0, #0
  307412:	d0e7      	beq.n	3073e4 <_ZN13ScriptManager22updateRandomAnimationsEv+0x20>
  307414:	1c29      	adds	r1, r5, #0
  307416:	3133      	adds	r1, #51
  307418:	0109      	lsls	r1, r1, #4
  30741a:	2201      	movs	r2, #1
  30741c:	4451      	add	r1, sl
  30741e:	4650      	mov	r0, sl
  307420:	4252      	negs	r2, r2
  307422:	3501      	adds	r5, #1
  307424:	f7ff ff80 	bl	307328 <_ZN13ScriptManager18setRandomAnimationER20RandomAnimationEntryi>
  307428:	3410      	adds	r4, #16
  30742a:	2d08      	cmp	r5, #8
  30742c:	d1de      	bne.n	3073ec <_ZN13ScriptManager22updateRandomAnimationsEv+0x28>
  30742e:	bc0c      	pop	{r2, r3}
  307430:	4690      	mov	r8, r2
  307432:	469a      	mov	sl, r3
  307434:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
