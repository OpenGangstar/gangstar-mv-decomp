/* _ZN9Character28updateCoverMovementDirectionEf
 * Character::updateCoverMovementDirection(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53366
 * Address: 0x0030e5a1  Size: 0x154
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53366
 * Status: analysis listing
 */

0030e5a0 <_ZN9Character28updateCoverMovementDirectionEf>:
  30e5a0:	b5f0      	push	{r4, r5, r6, r7, lr}
  30e5a2:	465f      	mov	r7, fp
  30e5a4:	4656      	mov	r6, sl
  30e5a6:	464d      	mov	r5, r9
  30e5a8:	4644      	mov	r4, r8
  30e5aa:	b4f0      	push	{r4, r5, r6, r7}
  30e5ac:	4d4c      	ldr	r5, [pc, #304]	(30e6e0 <_ZN9Character28updateCoverMovementDirectionEf+0x140>)
  30e5ae:	2283      	movs	r2, #131
  30e5b0:	00d2      	lsls	r2, r2, #3
  30e5b2:	5d43      	ldrb	r3, [r0, r5]
  30e5b4:	1812      	adds	r2, r2, r0
  30e5b6:	b08d      	sub	sp, #52
  30e5b8:	1c04      	adds	r4, r0, #0
  30e5ba:	4688      	mov	r8, r1
  30e5bc:	4692      	mov	sl, r2
  30e5be:	2b00      	cmp	r3, #0
  30e5c0:	d14c      	bne.n	30e65c <_ZN9Character28updateCoverMovementDirectionEf+0xbc>
  30e5c2:	27fe      	movs	r7, #254
  30e5c4:	2500      	movs	r5, #0
  30e5c6:	ae02      	add	r6, sp, #8
  30e5c8:	05bf      	lsls	r7, r7, #22
  30e5ca:	60f7      	str	r7, [r6, #12]
  30e5cc:	6075      	str	r5, [r6, #4]
  30e5ce:	60b5      	str	r5, [r6, #8]
  30e5d0:	4640      	mov	r0, r8
  30e5d2:	4944      	ldr	r1, [pc, #272]	(30e6e4 <_ZN9Character28updateCoverMovementDirectionEf+0x144>)
  30e5d4:	9502      	str	r5, [sp, #8]
  30e5d6:	f770 e966 	blx	27e8a4 <_stack+0x1fe8a4>
  30e5da:	2380      	movs	r3, #128
  30e5dc:	061b      	lsls	r3, r3, #24
  30e5de:	aa09      	add	r2, sp, #36
  30e5e0:	18c1      	adds	r1, r0, r3
  30e5e2:	6097      	str	r7, [r2, #8]
  30e5e4:	6055      	str	r5, [r2, #4]
  30e5e6:	af06      	add	r7, sp, #24
  30e5e8:	1c30      	adds	r0, r6, #0
  30e5ea:	9509      	str	r5, [sp, #36]
  30e5ec:	f796 fd4a 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  30e5f0:	1c38      	adds	r0, r7, #0
  30e5f2:	1c31      	adds	r1, r6, #0
  30e5f4:	4652      	mov	r2, sl
  30e5f6:	f77f ffa5 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  30e5fa:	4b3b      	ldr	r3, [pc, #236]	(30e6e8 <_ZN9Character28updateCoverMovementDirectionEf+0x148>)
  30e5fc:	687a      	ldr	r2, [r7, #4]
  30e5fe:	68bf      	ldr	r7, [r7, #8]
  30e600:	58e0      	ldr	r0, [r4, r3]
  30e602:	2380      	movs	r3, #128
  30e604:	061b      	lsls	r3, r3, #24
  30e606:	18c0      	adds	r0, r0, r3
  30e608:	2380      	movs	r3, #128
  30e60a:	00db      	lsls	r3, r3, #3
  30e60c:	9906      	ldr	r1, [sp, #24]
  30e60e:	4692      	mov	sl, r2
  30e610:	46b9      	mov	r9, r7
  30e612:	58e7      	ldr	r7, [r4, r3]
  30e614:	f770 edba 	blx	27f18c <_stack+0x1ff18c>
  30e618:	4651      	mov	r1, sl
  30e61a:	4680      	mov	r8, r0
  30e61c:	1c38      	adds	r0, r7, #0
  30e61e:	f770 edb6 	blx	27f18c <_stack+0x1ff18c>
  30e622:	1c01      	adds	r1, r0, #0
  30e624:	4640      	mov	r0, r8
  30e626:	f770 ecda 	blx	27efdc <_stack+0x1fefdc>
  30e62a:	1c29      	adds	r1, r5, #0
  30e62c:	1c07      	adds	r7, r0, #0
  30e62e:	4648      	mov	r0, r9
  30e630:	f770 edac 	blx	27f18c <_stack+0x1ff18c>
  30e634:	1c01      	adds	r1, r0, #0
  30e636:	1c38      	adds	r0, r7, #0
  30e638:	f770 ecd0 	blx	27efdc <_stack+0x1fefdc>
  30e63c:	1c29      	adds	r1, r5, #0
  30e63e:	2600      	movs	r6, #0
  30e640:	f770 e8fa 	blx	27e838 <_stack+0x1fe838>
  30e644:	2800      	cmp	r0, #0
  30e646:	d000      	beq.n	30e64a <_ZN9Character28updateCoverMovementDirectionEf+0xaa>
  30e648:	2601      	movs	r6, #1
  30e64a:	4b28      	ldr	r3, [pc, #160]	(30e6ec <_ZN9Character28updateCoverMovementDirectionEf+0x14c>)
  30e64c:	b00d      	add	sp, #52
  30e64e:	54e6      	strb	r6, [r4, r3]
  30e650:	bc3c      	pop	{r2, r3, r4, r5}
  30e652:	4690      	mov	r8, r2
  30e654:	4699      	mov	r9, r3
  30e656:	46a2      	mov	sl, r4
  30e658:	46ab      	mov	fp, r5
  30e65a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30e65c:	22fd      	movs	r2, #253
  30e65e:	0092      	lsls	r2, r2, #2
  30e660:	5882      	ldr	r2, [r0, r2]
  30e662:	2380      	movs	r3, #128
  30e664:	00db      	lsls	r3, r3, #3
  30e666:	50c2      	str	r2, [r0, r3]
  30e668:	23fe      	movs	r3, #254
  30e66a:	009b      	lsls	r3, r3, #2
  30e66c:	58c2      	ldr	r2, [r0, r3]
  30e66e:	4b1e      	ldr	r3, [pc, #120]	(30e6e8 <_ZN9Character28updateCoverMovementDirectionEf+0x148>)
  30e670:	50c2      	str	r2, [r0, r3]
  30e672:	22ff      	movs	r2, #255
  30e674:	0092      	lsls	r2, r2, #2
  30e676:	5882      	ldr	r2, [r0, r2]
  30e678:	2381      	movs	r3, #129
  30e67a:	00db      	lsls	r3, r3, #3
  30e67c:	50c2      	str	r2, [r0, r3]
  30e67e:	f042 fbf5 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  30e682:	6800      	ldr	r0, [r0, #0]
  30e684:	2384      	movs	r3, #132
  30e686:	005b      	lsls	r3, r3, #1
  30e688:	6802      	ldr	r2, [r0, #0]
  30e68a:	58d3      	ldr	r3, [r2, r3]
  30e68c:	4798      	blx	r3
  30e68e:	1c06      	adds	r6, r0, #0
  30e690:	f042 fbec 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  30e694:	6800      	ldr	r0, [r0, #0]
  30e696:	23a0      	movs	r3, #160
  30e698:	6802      	ldr	r2, [r0, #0]
  30e69a:	58d3      	ldr	r3, [r2, r3]
  30e69c:	4798      	blx	r3
  30e69e:	1c07      	adds	r7, r0, #0
  30e6a0:	6879      	ldr	r1, [r7, #4]
  30e6a2:	6870      	ldr	r0, [r6, #4]
  30e6a4:	f770 e8fe 	blx	27e8a4 <_stack+0x1fe8a4>
  30e6a8:	68b9      	ldr	r1, [r7, #8]
  30e6aa:	4683      	mov	fp, r0
  30e6ac:	68b0      	ldr	r0, [r6, #8]
  30e6ae:	f770 e8fa 	blx	27e8a4 <_stack+0x1fe8a4>
  30e6b2:	2383      	movs	r3, #131
  30e6b4:	9001      	str	r0, [sp, #4]
  30e6b6:	00da      	lsls	r2, r3, #3
  30e6b8:	6830      	ldr	r0, [r6, #0]
  30e6ba:	6839      	ldr	r1, [r7, #0]
  30e6bc:	4691      	mov	r9, r2
  30e6be:	f770 e8f2 	blx	27e8a4 <_stack+0x1fe8a4>
  30e6c2:	464b      	mov	r3, r9
  30e6c4:	50e0      	str	r0, [r4, r3]
  30e6c6:	4b0a      	ldr	r3, [pc, #40]	(30e6f0 <_ZN9Character28updateCoverMovementDirectionEf+0x150>)
  30e6c8:	465a      	mov	r2, fp
  30e6ca:	4650      	mov	r0, sl
  30e6cc:	50e2      	str	r2, [r4, r3]
  30e6ce:	9a01      	ldr	r2, [sp, #4]
  30e6d0:	2384      	movs	r3, #132
  30e6d2:	00db      	lsls	r3, r3, #3
  30e6d4:	50e2      	str	r2, [r4, r3]
  30e6d6:	f781 fbcf 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  30e6da:	2300      	movs	r3, #0
  30e6dc:	5563      	strb	r3, [r4, r5]
  30e6de:	e770      	b.n	30e5c2 <_ZN9Character28updateCoverMovementDirectionEf+0x22>
  30e6e0:	000003d7 	.word	0x000003d7
  30e6e4:	40490fdb 	.word	0x40490fdb
  30e6e8:	00000404 	.word	0x00000404
  30e6ec:	000003d6 	.word	0x000003d6
  30e6f0:	0000041c 	.word	0x0000041c
