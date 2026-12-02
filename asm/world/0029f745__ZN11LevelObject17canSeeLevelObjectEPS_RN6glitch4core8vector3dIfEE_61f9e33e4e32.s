/* _ZN11LevelObject17canSeeLevelObjectEPS_RN6glitch4core8vector3dIfEE
 * LevelObject::canSeeLevelObject(LevelObject*, glitch::core::vector3d<float>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52523
 * Address: 0x0029f745  Size: 0x84
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52523
 * Status: analysis listing
 */

0029f744 <_ZN11LevelObject17canSeeLevelObjectEPS_RN6glitch4core8vector3dIfEE>:
  29f744:	b5f0      	push	{r4, r5, r6, r7, lr}
  29f746:	6802      	ldr	r2, [r0, #0]
  29f748:	b087      	sub	sp, #28
  29f74a:	1c03      	adds	r3, r0, #0
  29f74c:	ad03      	add	r5, sp, #12
  29f74e:	6dd2      	ldr	r2, [r2, #92]
  29f750:	1c0e      	adds	r6, r1, #0
  29f752:	1c28      	adds	r0, r5, #0
  29f754:	1c19      	adds	r1, r3, #0
  29f756:	4790      	blx	r2
  29f758:	6833      	ldr	r3, [r6, #0]
  29f75a:	1c31      	adds	r1, r6, #0
  29f75c:	4668      	mov	r0, sp
  29f75e:	6ddb      	ldr	r3, [r3, #92]
  29f760:	4798      	blx	r3
  29f762:	9900      	ldr	r1, [sp, #0]
  29f764:	9803      	ldr	r0, [sp, #12]
  29f766:	f7df e89e 	blx	27e8a4 <_stack+0x1fe8a4>
  29f76a:	466c      	mov	r4, sp
  29f76c:	1c06      	adds	r6, r0, #0
  29f76e:	6861      	ldr	r1, [r4, #4]
  29f770:	6868      	ldr	r0, [r5, #4]
  29f772:	f7df e898 	blx	27e8a4 <_stack+0x1fe8a4>
  29f776:	68a1      	ldr	r1, [r4, #8]
  29f778:	1c07      	adds	r7, r0, #0
  29f77a:	68a8      	ldr	r0, [r5, #8]
  29f77c:	f7df e892 	blx	27e8a4 <_stack+0x1fe8a4>
  29f780:	1c31      	adds	r1, r6, #0
  29f782:	1c04      	adds	r4, r0, #0
  29f784:	1c30      	adds	r0, r6, #0
  29f786:	f7df ed02 	blx	27f18c <_stack+0x1ff18c>
  29f78a:	1c39      	adds	r1, r7, #0
  29f78c:	1c06      	adds	r6, r0, #0
  29f78e:	1c38      	adds	r0, r7, #0
  29f790:	f7df ecfc 	blx	27f18c <_stack+0x1ff18c>
  29f794:	1c01      	adds	r1, r0, #0
  29f796:	1c30      	adds	r0, r6, #0
  29f798:	f7df ec20 	blx	27efdc <_stack+0x1fefdc>
  29f79c:	1c21      	adds	r1, r4, #0
  29f79e:	1c06      	adds	r6, r0, #0
  29f7a0:	1c20      	adds	r0, r4, #0
  29f7a2:	f7df ecf4 	blx	27f18c <_stack+0x1ff18c>
  29f7a6:	1c01      	adds	r1, r0, #0
  29f7a8:	1c30      	adds	r0, r6, #0
  29f7aa:	f7df ec18 	blx	27efdc <_stack+0x1fefdc>
  29f7ae:	4905      	ldr	r1, [pc, #20]	(29f7c4 <_ZN11LevelObject17canSeeLevelObjectEPS_RN6glitch4core8vector3dIfEE+0x80>)
  29f7b0:	2500      	movs	r5, #0
  29f7b2:	f7df ea16 	blx	27ebe0 <_stack+0x1febe0>
  29f7b6:	2800      	cmp	r0, #0
  29f7b8:	d000      	beq.n	29f7bc <_ZN11LevelObject17canSeeLevelObjectEPS_RN6glitch4core8vector3dIfEE+0x78>
  29f7ba:	2501      	movs	r5, #1
  29f7bc:	062d      	lsls	r5, r5, #24
  29f7be:	b007      	add	sp, #28
  29f7c0:	0e28      	lsrs	r0, r5, #24
  29f7c2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29f7c4:	4bbebc20 	.word	0x4bbebc20
