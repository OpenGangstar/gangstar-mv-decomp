/* _ZN9Character10fireUpdateEv
 * Character::fireUpdate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66333
 * Address: 0x0030d705  Size: 0xa0
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66333
 * Status: analysis listing
 */

0030d704 <_ZN9Character10fireUpdateEv>:
  30d704:	b5f0      	push	{r4, r5, r6, r7, lr}
  30d706:	4647      	mov	r7, r8
  30d708:	b480      	push	{r7}
  30d70a:	4b21      	ldr	r3, [pc, #132]	(30d790 <_ZN9Character10fireUpdateEv+0x8c>)
  30d70c:	b084      	sub	sp, #16
  30d70e:	1c04      	adds	r4, r0, #0
  30d710:	5cc3      	ldrb	r3, [r0, r3]
  30d712:	2b00      	cmp	r3, #0
  30d714:	d032      	beq.n	30d77c <_ZN9Character10fireUpdateEv+0x78>
  30d716:	4e1f      	ldr	r6, [pc, #124]	(30d794 <_ZN9Character10fireUpdateEv+0x90>)
  30d718:	5985      	ldr	r5, [r0, r6]
  30d71a:	2d00      	cmp	r5, #0
  30d71c:	d011      	beq.n	30d742 <_ZN9Character10fireUpdateEv+0x3e>
  30d71e:	682a      	ldr	r2, [r5, #0]
  30d720:	23a4      	movs	r3, #164
  30d722:	af01      	add	r7, sp, #4
  30d724:	58d3      	ldr	r3, [r2, r3]
  30d726:	1c21      	adds	r1, r4, #0
  30d728:	4698      	mov	r8, r3
  30d72a:	6803      	ldr	r3, [r0, #0]
  30d72c:	1c38      	adds	r0, r7, #0
  30d72e:	6ddb      	ldr	r3, [r3, #92]
  30d730:	4798      	blx	r3
  30d732:	1c28      	adds	r0, r5, #0
  30d734:	1c39      	adds	r1, r7, #0
  30d736:	47c0      	blx	r8
  30d738:	59a0      	ldr	r0, [r4, r6]
  30d73a:	2101      	movs	r1, #1
  30d73c:	6803      	ldr	r3, [r0, #0]
  30d73e:	6c9b      	ldr	r3, [r3, #72]
  30d740:	4798      	blx	r3
  30d742:	6822      	ldr	r2, [r4, #0]
  30d744:	23b8      	movs	r3, #184
  30d746:	2100      	movs	r1, #0
  30d748:	58d5      	ldr	r5, [r2, r3]
  30d74a:	1c20      	adds	r0, r4, #0
  30d74c:	2204      	movs	r2, #4
  30d74e:	2300      	movs	r3, #0
  30d750:	47a8      	blx	r5
  30d752:	f774 fe59 	bl	282408 <_ZN11Application11GetInstanceEv>
  30d756:	4b10      	ldr	r3, [pc, #64]	(30d798 <_ZN9Character10fireUpdateEv+0x94>)
  30d758:	58c3      	ldr	r3, [r0, r3]
  30d75a:	6a18      	ldr	r0, [r3, #32]
  30d75c:	6803      	ldr	r3, [r0, #0]
  30d75e:	691b      	ldr	r3, [r3, #16]
  30d760:	4798      	blx	r3
  30d762:	4b0e      	ldr	r3, [pc, #56]	(30d79c <_ZN9Character10fireUpdateEv+0x98>)
  30d764:	58e3      	ldr	r3, [r4, r3]
  30d766:	1ac0      	subs	r0, r0, r3
  30d768:	4b0d      	ldr	r3, [pc, #52]	(30d7a0 <_ZN9Character10fireUpdateEv+0x9c>)
  30d76a:	4298      	cmp	r0, r3
  30d76c:	d902      	bls.n	30d774 <_ZN9Character10fireUpdateEv+0x70>
  30d76e:	4b08      	ldr	r3, [pc, #32]	(30d790 <_ZN9Character10fireUpdateEv+0x8c>)
  30d770:	2200      	movs	r2, #0
  30d772:	54e2      	strb	r2, [r4, r3]
  30d774:	b004      	add	sp, #16
  30d776:	bc04      	pop	{r2}
  30d778:	4690      	mov	r8, r2
  30d77a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30d77c:	4b05      	ldr	r3, [pc, #20]	(30d794 <_ZN9Character10fireUpdateEv+0x90>)
  30d77e:	58c0      	ldr	r0, [r0, r3]
  30d780:	2800      	cmp	r0, #0
  30d782:	d0f7      	beq.n	30d774 <_ZN9Character10fireUpdateEv+0x70>
  30d784:	6803      	ldr	r3, [r0, #0]
  30d786:	2100      	movs	r1, #0
  30d788:	6c9b      	ldr	r3, [r3, #72]
  30d78a:	4798      	blx	r3
  30d78c:	e7f2      	b.n	30d774 <_ZN9Character10fireUpdateEv+0x70>
  30d78e:	46c0      	nop			(mov r8, r8)
  30d790:	000006e4 	.word	0x000006e4
  30d794:	000004c4 	.word	0x000004c4
  30d798:	000179bc 	.word	0x000179bc
  30d79c:	000006ec 	.word	0x000006ec
  30d7a0:	00001388 	.word	0x00001388
