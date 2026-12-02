/* _ZN5Metro17updatePostPhysicsEv
 * Metro::updatePostPhysics()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59811
 * Address: 0x00323701  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Metro
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59811
 * Status: analysis listing
 */

00323700 <_ZN5Metro17updatePostPhysicsEv>:
  323700:	b5f0      	push	{r4, r5, r6, r7, lr}
  323702:	1c04      	adds	r4, r0, #0
  323704:	b085      	sub	sp, #20
  323706:	2100      	movs	r1, #0
  323708:	f77b ffe6 	bl	29f6d8 <_ZN11LevelObject6UpdateEi>
  32370c:	6ae5      	ldr	r5, [r4, #44]
  32370e:	2d00      	cmp	r5, #0
  323710:	d01b      	beq.n	32374a <_ZN5Metro17updatePostPhysicsEv+0x4a>
  323712:	68a8      	ldr	r0, [r5, #8]
  323714:	490e      	ldr	r1, [pc, #56]	(323750 <_ZN5Metro17updatePostPhysicsEv+0x50>)
  323716:	f75b ed3a 	blx	27f18c <_stack+0x1ff18c>
  32371a:	490d      	ldr	r1, [pc, #52]	(323750 <_ZN5Metro17updatePostPhysicsEv+0x50>)
  32371c:	1c07      	adds	r7, r0, #0
  32371e:	6868      	ldr	r0, [r5, #4]
  323720:	f75b ed34 	blx	27f18c <_stack+0x1ff18c>
  323724:	6de3      	ldr	r3, [r4, #92]
  323726:	9001      	str	r0, [sp, #4]
  323728:	6920      	ldr	r0, [r4, #16]
  32372a:	ae01      	add	r6, sp, #4
  32372c:	6077      	str	r7, [r6, #4]
  32372e:	60b3      	str	r3, [r6, #8]
  323730:	2800      	cmp	r0, #0
  323732:	d00a      	beq.n	32374a <_ZN5Metro17updatePostPhysicsEv+0x4a>
  323734:	6802      	ldr	r2, [r0, #0]
  323736:	23a4      	movs	r3, #164
  323738:	1c31      	adds	r1, r6, #0
  32373a:	58d3      	ldr	r3, [r2, r3]
  32373c:	4798      	blx	r3
  32373e:	6920      	ldr	r0, [r4, #16]
  323740:	23b8      	movs	r3, #184
  323742:	2100      	movs	r1, #0
  323744:	6802      	ldr	r2, [r0, #0]
  323746:	58d3      	ldr	r3, [r2, r3]
  323748:	4798      	blx	r3
  32374a:	b005      	add	sp, #20
  32374c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32374e:	46c0      	nop			(mov r8, r8)
  323750:	42c80000 	.word	0x42c80000
