/* _ZN17SceneAnimationSetD2Ev
 * SceneAnimationSet::~SceneAnimationSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66976
 * Address: 0x003356b5  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneAnimationSet
 * Source file candidate: SceneAnimationSet.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66976
 * Status: analysis listing
 */

003356b4 <_ZN17SceneAnimationSetD2Ev>:
  3356b4:	b570      	push	{r4, r5, r6, lr}
  3356b6:	4b0c      	ldr	r3, [pc, #48]	(3356e8 <_ZN17SceneAnimationSetD2Ev+0x34>)
  3356b8:	4a0c      	ldr	r2, [pc, #48]	(3356ec <_ZN17SceneAnimationSetD2Ev+0x38>)
  3356ba:	1c06      	adds	r6, r0, #0
  3356bc:	447b      	add	r3, pc
  3356be:	589a      	ldr	r2, [r3, r2]
  3356c0:	3208      	adds	r2, #8
  3356c2:	6002      	str	r2, [r0, #0]
  3356c4:	6840      	ldr	r0, [r0, #4]
  3356c6:	2800      	cmp	r0, #0
  3356c8:	d001      	beq.n	3356ce <_ZN17SceneAnimationSetD2Ev+0x1a>
  3356ca:	f74c fd0f 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  3356ce:	1c34      	adds	r4, r6, #0
  3356d0:	342c      	adds	r4, #44
  3356d2:	1f35      	subs	r5, r6, #4
  3356d4:	6820      	ldr	r0, [r4, #0]
  3356d6:	2800      	cmp	r0, #0
  3356d8:	d001      	beq.n	3356de <_ZN17SceneAnimationSetD2Ev+0x2a>
  3356da:	f74b febb 	bl	281454 <_Z10GlitchFreePv>
  3356de:	3c0c      	subs	r4, #12
  3356e0:	42ac      	cmp	r4, r5
  3356e2:	d1f7      	bne.n	3356d4 <_ZN17SceneAnimationSetD2Ev+0x20>
  3356e4:	1c30      	adds	r0, r6, #0
  3356e6:	bd70      	pop	{r4, r5, r6, pc}
  3356e8:	0033e4c8 	.word	0x0033e4c8
  3356ec:	00001570 	.word	0x00001570
