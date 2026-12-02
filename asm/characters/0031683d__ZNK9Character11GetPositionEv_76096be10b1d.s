/* _ZNK9Character11GetPositionEv
 * Character::GetPosition() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70689
 * Address: 0x0031683d  Size: 0x76
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70689
 * Status: analysis listing
 */

0031683c <_ZNK9Character11GetPositionEv>:
  31683c:	b5f0      	push	{r4, r5, r6, r7, lr}
  31683e:	4647      	mov	r7, r8
  316840:	b480      	push	{r7}
  316842:	1c04      	adds	r4, r0, #0
  316844:	b08a      	sub	sp, #40
  316846:	1c08      	adds	r0, r1, #0
  316848:	1c0d      	adds	r5, r1, #0
  31684a:	f777 ff81 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  31684e:	2800      	cmp	r0, #0
  316850:	d127      	bne.n	3168a2 <_ZNK9Character11GetPositionEv+0x66>
  316852:	23ca      	movs	r3, #202
  316854:	009b      	lsls	r3, r3, #2
  316856:	58eb      	ldr	r3, [r5, r3]
  316858:	2b08      	cmp	r3, #8
  31685a:	d011      	beq.n	316880 <_ZNK9Character11GetPositionEv+0x44>
  31685c:	ae01      	add	r6, sp, #4
  31685e:	1c30      	adds	r0, r6, #0
  316860:	1c29      	adds	r1, r5, #0
  316862:	f789 f955 	bl	29fb10 <_ZNK11LevelObject11GetPositionEv>
  316866:	6872      	ldr	r2, [r6, #4]
  316868:	9f01      	ldr	r7, [sp, #4]
  31686a:	68b3      	ldr	r3, [r6, #8]
  31686c:	4690      	mov	r8, r2
  31686e:	4642      	mov	r2, r8
  316870:	6027      	str	r7, [r4, #0]
  316872:	6062      	str	r2, [r4, #4]
  316874:	60a3      	str	r3, [r4, #8]
  316876:	b00a      	add	sp, #40
  316878:	1c20      	adds	r0, r4, #0
  31687a:	bc04      	pop	{r2}
  31687c:	4690      	mov	r8, r2
  31687e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  316880:	23ba      	movs	r3, #186
  316882:	009b      	lsls	r3, r3, #2
  316884:	ae07      	add	r6, sp, #28
  316886:	58e9      	ldr	r1, [r5, r3]
  316888:	1c30      	adds	r0, r6, #0
  31688a:	f0d2 fe89 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  31688e:	6876      	ldr	r6, [r6, #4]
  316890:	1c29      	adds	r1, r5, #0
  316892:	9f07      	ldr	r7, [sp, #28]
  316894:	46b0      	mov	r8, r6
  316896:	ae04      	add	r6, sp, #16
  316898:	1c30      	adds	r0, r6, #0
  31689a:	f789 f939 	bl	29fb10 <_ZNK11LevelObject11GetPositionEv>
  31689e:	68b3      	ldr	r3, [r6, #8]
  3168a0:	e7e5      	b.n	31686e <_ZNK9Character11GetPositionEv+0x32>
  3168a2:	23ab      	movs	r3, #171
  3168a4:	00db      	lsls	r3, r3, #3
  3168a6:	58e9      	ldr	r1, [r5, r3]
  3168a8:	1c20      	adds	r0, r4, #0
  3168aa:	680b      	ldr	r3, [r1, #0]
  3168ac:	6ddb      	ldr	r3, [r3, #92]
  3168ae:	4798      	blx	r3
  3168b0:	e7e1      	b.n	316876 <_ZNK9Character11GetPositionEv+0x3a>
