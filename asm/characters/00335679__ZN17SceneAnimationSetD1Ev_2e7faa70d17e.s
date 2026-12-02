/* _ZN17SceneAnimationSetD1Ev
 * SceneAnimationSet::~SceneAnimationSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62607
 * Address: 0x00335679  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneAnimationSet
 * Source file candidate: SceneAnimationSet.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62607
 * Status: analysis listing
 */

00335678 <_ZN17SceneAnimationSetD1Ev>:
  335678:	b570      	push	{r4, r5, r6, lr}
  33567a:	4b0c      	ldr	r3, [pc, #48]	(3356ac <_ZN17SceneAnimationSetD1Ev+0x34>)
  33567c:	4a0c      	ldr	r2, [pc, #48]	(3356b0 <_ZN17SceneAnimationSetD1Ev+0x38>)
  33567e:	1c06      	adds	r6, r0, #0
  335680:	447b      	add	r3, pc
  335682:	589a      	ldr	r2, [r3, r2]
  335684:	3208      	adds	r2, #8
  335686:	6002      	str	r2, [r0, #0]
  335688:	6840      	ldr	r0, [r0, #4]
  33568a:	2800      	cmp	r0, #0
  33568c:	d001      	beq.n	335692 <_ZN17SceneAnimationSetD1Ev+0x1a>
  33568e:	f74c fd2d 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  335692:	1c34      	adds	r4, r6, #0
  335694:	342c      	adds	r4, #44
  335696:	1f35      	subs	r5, r6, #4
  335698:	6820      	ldr	r0, [r4, #0]
  33569a:	2800      	cmp	r0, #0
  33569c:	d001      	beq.n	3356a2 <_ZN17SceneAnimationSetD1Ev+0x2a>
  33569e:	f74b fed9 	bl	281454 <_Z10GlitchFreePv>
  3356a2:	3c0c      	subs	r4, #12
  3356a4:	42ac      	cmp	r4, r5
  3356a6:	d1f7      	bne.n	335698 <_ZN17SceneAnimationSetD1Ev+0x20>
  3356a8:	1c30      	adds	r0, r6, #0
  3356aa:	bd70      	pop	{r4, r5, r6, pc}
  3356ac:	0033e504 	.word	0x0033e504
  3356b0:	00001570 	.word	0x00001570
