/* _ZN9Character16setNextAnimationEifbiiPFbPS_N16AnimationManager4ClipEE
 * Character::setNextAnimation(int, float, bool, int, int, bool (*)(Character*, AnimationManager::Clip))
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66454
 * Address: 0x0030f3ad  Size: 0x88
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66454
 * Status: analysis listing
 */

0030f3ac <_ZN9Character16setNextAnimationEifbiiPFbPS_N16AnimationManager4ClipEE>:
  30f3ac:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  30f3ae:	1c04      	adds	r4, r0, #0
  30f3b0:	1c08      	adds	r0, r1, #0
  30f3b2:	1c0d      	adds	r5, r1, #0
  30f3b4:	1c16      	adds	r6, r2, #0
  30f3b6:	1c1f      	adds	r7, r3, #0
  30f3b8:	f020 fcf4 	bl	32fda4 <_ZN16AnimationManager14isSubAnimationEi>
  30f3bc:	2800      	cmp	r0, #0
  30f3be:	d119      	bne.n	30f3f4 <_ZN9Character16setNextAnimationEifbiiPFbPS_N16AnimationManager4ClipEE+0x48>
  30f3c0:	23db      	movs	r3, #219
  30f3c2:	009b      	lsls	r3, r3, #2
  30f3c4:	50e5      	str	r5, [r4, r3]
  30f3c6:	23dd      	movs	r3, #221
  30f3c8:	009b      	lsls	r3, r3, #2
  30f3ca:	50e6      	str	r6, [r4, r3]
  30f3cc:	23d9      	movs	r3, #217
  30f3ce:	009b      	lsls	r3, r3, #2
  30f3d0:	9a06      	ldr	r2, [sp, #24]
  30f3d2:	54e7      	strb	r7, [r4, r3]
  30f3d4:	23da      	movs	r3, #218
  30f3d6:	009b      	lsls	r3, r3, #2
  30f3d8:	50e2      	str	r2, [r4, r3]
  30f3da:	4b14      	ldr	r3, [pc, #80]	(30f42c <_ZN9Character16setNextAnimationEifbiiPFbPS_N16AnimationManager4ClipEE+0x80>)
  30f3dc:	9a07      	ldr	r2, [sp, #28]
  30f3de:	54e0      	strb	r0, [r4, r3]
  30f3e0:	3301      	adds	r3, #1
  30f3e2:	54e0      	strb	r0, [r4, r3]
  30f3e4:	23dc      	movs	r3, #220
  30f3e6:	009b      	lsls	r3, r3, #2
  30f3e8:	50e2      	str	r2, [r4, r3]
  30f3ea:	9a08      	ldr	r2, [sp, #32]
  30f3ec:	23e0      	movs	r3, #224
  30f3ee:	009b      	lsls	r3, r3, #2
  30f3f0:	50e2      	str	r2, [r4, r3]
  30f3f2:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  30f3f4:	23e3      	movs	r3, #227
  30f3f6:	009b      	lsls	r3, r3, #2
  30f3f8:	50e5      	str	r5, [r4, r3]
  30f3fa:	23e5      	movs	r3, #229
  30f3fc:	009b      	lsls	r3, r3, #2
  30f3fe:	50e6      	str	r6, [r4, r3]
  30f400:	23e1      	movs	r3, #225
  30f402:	009b      	lsls	r3, r3, #2
  30f404:	9a06      	ldr	r2, [sp, #24]
  30f406:	54e7      	strb	r7, [r4, r3]
  30f408:	23e2      	movs	r3, #226
  30f40a:	009b      	lsls	r3, r3, #2
  30f40c:	50e2      	str	r2, [r4, r3]
  30f40e:	4a08      	ldr	r2, [pc, #32]	(30f430 <_ZN9Character16setNextAnimationEifbiiPFbPS_N16AnimationManager4ClipEE+0x84>)
  30f410:	2300      	movs	r3, #0
  30f412:	54a3      	strb	r3, [r4, r2]
  30f414:	3201      	adds	r2, #1
  30f416:	54a3      	strb	r3, [r4, r2]
  30f418:	9a07      	ldr	r2, [sp, #28]
  30f41a:	23e4      	movs	r3, #228
  30f41c:	009b      	lsls	r3, r3, #2
  30f41e:	50e2      	str	r2, [r4, r3]
  30f420:	9a08      	ldr	r2, [sp, #32]
  30f422:	23e8      	movs	r3, #232
  30f424:	009b      	lsls	r3, r3, #2
  30f426:	50e2      	str	r2, [r4, r3]
  30f428:	e7e3      	b.n	30f3f2 <_ZN9Character16setNextAnimationEifbiiPFbPS_N16AnimationManager4ClipEE+0x46>
  30f42a:	46c0      	nop			(mov r8, r8)
  30f42c:	00000365 	.word	0x00000365
  30f430:	00000385 	.word	0x00000385
