/* _ZN9Character4showEb
 * Character::show(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64111
 * Address: 0x00310715  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64111
 * Status: analysis listing
 */

00310714 <_ZN9Character4showEb>:
  310714:	b570      	push	{r4, r5, r6, lr}
  310716:	4d18      	ldr	r5, [pc, #96]	(310778 <_ZN9Character4showEb+0x64>)
  310718:	1c04      	adds	r4, r0, #0
  31071a:	447d      	add	r5, pc
  31071c:	2900      	cmp	r1, #0
  31071e:	d01a      	beq.n	310756 <_ZN9Character4showEb+0x42>
  310720:	4b16      	ldr	r3, [pc, #88]	(31077c <_ZN9Character4showEb+0x68>)
  310722:	2200      	movs	r2, #0
  310724:	54c2      	strb	r2, [r0, r3]
  310726:	8882      	ldrh	r2, [r0, #4]
  310728:	2302      	movs	r3, #2
  31072a:	4313      	orrs	r3, r2
  31072c:	8083      	strh	r3, [r0, #4]
  31072e:	6900      	ldr	r0, [r0, #16]
  310730:	2800      	cmp	r0, #0
  310732:	d00a      	beq.n	31074a <_ZN9Character4showEb+0x36>
  310734:	6803      	ldr	r3, [r0, #0]
  310736:	2101      	movs	r1, #1
  310738:	6c9b      	ldr	r3, [r3, #72]
  31073a:	4798      	blx	r3
  31073c:	23bc      	movs	r3, #188
  31073e:	009b      	lsls	r3, r3, #2
  310740:	58e0      	ldr	r0, [r4, r3]
  310742:	2101      	movs	r1, #1
  310744:	6803      	ldr	r3, [r0, #0]
  310746:	6c9b      	ldr	r3, [r3, #72]
  310748:	4798      	blx	r3
  31074a:	1c20      	adds	r0, r4, #0
  31074c:	f7fb fe80 	bl	30c450 <_ZNK9Character8isPlayerEv>
  310750:	2800      	cmp	r0, #0
  310752:	d004      	beq.n	31075e <_ZN9Character4showEb+0x4a>
  310754:	bd70      	pop	{r4, r5, r6, pc}
  310756:	4b09      	ldr	r3, [pc, #36]	(31077c <_ZN9Character4showEb+0x68>)
  310758:	2201      	movs	r2, #1
  31075a:	54c2      	strb	r2, [r0, r3]
  31075c:	e7fa      	b.n	310754 <_ZN9Character4showEb+0x40>
  31075e:	6a20      	ldr	r0, [r4, #32]
  310760:	1c21      	adds	r1, r4, #0
  310762:	6803      	ldr	r3, [r0, #0]
  310764:	68db      	ldr	r3, [r3, #12]
  310766:	4798      	blx	r3
  310768:	4b05      	ldr	r3, [pc, #20]	(310780 <_ZN9Character4showEb+0x6c>)
  31076a:	1c21      	adds	r1, r4, #0
  31076c:	2200      	movs	r2, #0
  31076e:	58eb      	ldr	r3, [r5, r3]
  310770:	6818      	ldr	r0, [r3, #0]
  310772:	f78d f98d 	bl	29da90 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  310776:	e7ed      	b.n	310754 <_ZN9Character4showEb+0x40>
  310778:	0036346a 	.word	0x0036346a
  31077c:	000004ac 	.word	0x000004ac
  310780:	000021ac 	.word	0x000021ac
