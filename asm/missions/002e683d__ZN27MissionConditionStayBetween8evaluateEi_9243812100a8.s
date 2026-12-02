/* _ZN27MissionConditionStayBetween8evaluateEi
 * MissionConditionStayBetween::evaluate(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70282
 * Address: 0x002e683d  Size: 0x1b0
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionStayBetween
 * Source file candidate: MissionConditionStayBetween.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70282
 * Status: analysis listing
 */

002e683c <_ZN27MissionConditionStayBetween8evaluateEi>:
  2e683c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e683e:	4657      	mov	r7, sl
  2e6840:	464e      	mov	r6, r9
  2e6842:	4645      	mov	r5, r8
  2e6844:	b4e0      	push	{r5, r6, r7}
  2e6846:	6882      	ldr	r2, [r0, #8]
  2e6848:	4d62      	ldr	r5, [pc, #392]	(2e69d4 <_ZN27MissionConditionStayBetween8evaluateEi+0x198>)
  2e684a:	1c04      	adds	r4, r0, #0
  2e684c:	6913      	ldr	r3, [r2, #16]
  2e684e:	447d      	add	r5, pc
  2e6850:	b086      	sub	sp, #24
  2e6852:	2001      	movs	r0, #1
  2e6854:	2b00      	cmp	r3, #0
  2e6856:	d009      	beq.n	2e686c <_ZN27MissionConditionStayBetween8evaluateEi+0x30>
  2e6858:	6811      	ldr	r1, [r2, #0]
  2e685a:	2388      	movs	r3, #136
  2e685c:	1c10      	adds	r0, r2, #0
  2e685e:	58cb      	ldr	r3, [r1, r3]
  2e6860:	4798      	blx	r3
  2e6862:	2800      	cmp	r0, #0
  2e6864:	d008      	beq.n	2e6878 <_ZN27MissionConditionStayBetween8evaluateEi+0x3c>
  2e6866:	4b5c      	ldr	r3, [pc, #368]	(2e69d8 <_ZN27MissionConditionStayBetween8evaluateEi+0x19c>)
  2e6868:	2000      	movs	r0, #0
  2e686a:	6163      	str	r3, [r4, #20]
  2e686c:	b006      	add	sp, #24
  2e686e:	bc1c      	pop	{r2, r3, r4}
  2e6870:	4690      	mov	r8, r2
  2e6872:	4699      	mov	r9, r3
  2e6874:	46a2      	mov	sl, r4
  2e6876:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e6878:	7e23      	ldrb	r3, [r4, #24]
  2e687a:	2b00      	cmp	r3, #0
  2e687c:	d1f3      	bne.n	2e6866 <_ZN27MissionConditionStayBetween8evaluateEi+0x2a>
  2e687e:	4a57      	ldr	r2, [pc, #348]	(2e69dc <_ZN27MissionConditionStayBetween8evaluateEi+0x1a0>)
  2e6880:	58ab      	ldr	r3, [r5, r2]
  2e6882:	4691      	mov	r9, r2
  2e6884:	681f      	ldr	r7, [r3, #0]
  2e6886:	1c3b      	adds	r3, r7, #0
  2e6888:	1e5a      	subs	r2, r3, #1
  2e688a:	4193      	sbcs	r3, r2
  2e688c:	425b      	negs	r3, r3
  2e688e:	1d3e      	adds	r6, r7, #4
  2e6890:	401e      	ands	r6, r3
  2e6892:	683b      	ldr	r3, [r7, #0]
  2e6894:	1c38      	adds	r0, r7, #0
  2e6896:	6c5b      	ldr	r3, [r3, #68]
  2e6898:	4798      	blx	r3
  2e689a:	2800      	cmp	r0, #0
  2e689c:	d004      	beq.n	2e68a8 <_ZN27MissionConditionStayBetween8evaluateEi+0x6c>
  2e689e:	683b      	ldr	r3, [r7, #0]
  2e68a0:	1c38      	adds	r0, r7, #0
  2e68a2:	6c5b      	ldr	r3, [r3, #68]
  2e68a4:	4798      	blx	r3
  2e68a6:	1c06      	adds	r6, r0, #0
  2e68a8:	6833      	ldr	r3, [r6, #0]
  2e68aa:	af03      	add	r7, sp, #12
  2e68ac:	1c38      	adds	r0, r7, #0
  2e68ae:	1c31      	adds	r1, r6, #0
  2e68b0:	6ddb      	ldr	r3, [r3, #92]
  2e68b2:	4798      	blx	r3
  2e68b4:	68a1      	ldr	r1, [r4, #8]
  2e68b6:	4668      	mov	r0, sp
  2e68b8:	466e      	mov	r6, sp
  2e68ba:	680b      	ldr	r3, [r1, #0]
  2e68bc:	6ddb      	ldr	r3, [r3, #92]
  2e68be:	4798      	blx	r3
  2e68c0:	9900      	ldr	r1, [sp, #0]
  2e68c2:	9803      	ldr	r0, [sp, #12]
  2e68c4:	f797 efee 	blx	27e8a4 <_stack+0x1fe8a4>
  2e68c8:	6871      	ldr	r1, [r6, #4]
  2e68ca:	4680      	mov	r8, r0
  2e68cc:	6878      	ldr	r0, [r7, #4]
  2e68ce:	f797 efea 	blx	27e8a4 <_stack+0x1fe8a4>
  2e68d2:	68b1      	ldr	r1, [r6, #8]
  2e68d4:	4682      	mov	sl, r0
  2e68d6:	68b8      	ldr	r0, [r7, #8]
  2e68d8:	f797 efe4 	blx	27e8a4 <_stack+0x1fe8a4>
  2e68dc:	4641      	mov	r1, r8
  2e68de:	1c06      	adds	r6, r0, #0
  2e68e0:	4640      	mov	r0, r8
  2e68e2:	f798 ec54 	blx	27f18c <_stack+0x1ff18c>
  2e68e6:	4651      	mov	r1, sl
  2e68e8:	1c07      	adds	r7, r0, #0
  2e68ea:	4650      	mov	r0, sl
  2e68ec:	f798 ec4e 	blx	27f18c <_stack+0x1ff18c>
  2e68f0:	1c01      	adds	r1, r0, #0
  2e68f2:	1c38      	adds	r0, r7, #0
  2e68f4:	f798 eb72 	blx	27efdc <_stack+0x1fefdc>
  2e68f8:	1c31      	adds	r1, r6, #0
  2e68fa:	1c07      	adds	r7, r0, #0
  2e68fc:	1c30      	adds	r0, r6, #0
  2e68fe:	f798 ec46 	blx	27f18c <_stack+0x1ff18c>
  2e6902:	1c01      	adds	r1, r0, #0
  2e6904:	1c38      	adds	r0, r7, #0
  2e6906:	f798 eb6a 	blx	27efdc <_stack+0x1fefdc>
  2e690a:	f798 e9e8 	blx	27ecdc <_stack+0x1fecdc>
  2e690e:	f797 ef10 	blx	27e730 <_stack+0x1fe730>
  2e6912:	f798 e948 	blx	27eba4 <_stack+0x1feba4>
  2e6916:	1c06      	adds	r6, r0, #0
  2e6918:	1c31      	adds	r1, r6, #0
  2e691a:	68e0      	ldr	r0, [r4, #12]
  2e691c:	f798 e960 	blx	27ebe0 <_stack+0x1febe0>
  2e6920:	2800      	cmp	r0, #0
  2e6922:	d140      	bne.n	2e69a6 <_ZN27MissionConditionStayBetween8evaluateEi+0x16a>
  2e6924:	6920      	ldr	r0, [r4, #16]
  2e6926:	1c31      	adds	r1, r6, #0
  2e6928:	f797 ef86 	blx	27e838 <_stack+0x1fe838>
  2e692c:	2800      	cmp	r0, #0
  2e692e:	d19a      	bne.n	2e6866 <_ZN27MissionConditionStayBetween8evaluateEi+0x2a>
  2e6930:	68a0      	ldr	r0, [r4, #8]
  2e6932:	f7b6 ff85 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2e6936:	2800      	cmp	r0, #0
  2e6938:	d039      	beq.n	2e69ae <_ZN27MissionConditionStayBetween8evaluateEi+0x172>
  2e693a:	68a2      	ldr	r2, [r4, #8]
  2e693c:	4b28      	ldr	r3, [pc, #160]	(2e69e0 <_ZN27MissionConditionStayBetween8evaluateEi+0x1a4>)
  2e693e:	58d3      	ldr	r3, [r2, r3]
  2e6940:	4698      	mov	r8, r3
  2e6942:	464b      	mov	r3, r9
  2e6944:	58ef      	ldr	r7, [r5, r3]
  2e6946:	6838      	ldr	r0, [r7, #0]
  2e6948:	1c02      	adds	r2, r0, #0
  2e694a:	1e51      	subs	r1, r2, #1
  2e694c:	418a      	sbcs	r2, r1
  2e694e:	1d03      	adds	r3, r0, #4
  2e6950:	4252      	negs	r2, r2
  2e6952:	4013      	ands	r3, r2
  2e6954:	4543      	cmp	r3, r8
  2e6956:	d100      	bne.n	2e695a <_ZN27MissionConditionStayBetween8evaluateEi+0x11e>
  2e6958:	e785      	b.n	2e6866 <_ZN27MissionConditionStayBetween8evaluateEi+0x2a>
  2e695a:	6803      	ldr	r3, [r0, #0]
  2e695c:	6c5b      	ldr	r3, [r3, #68]
  2e695e:	4798      	blx	r3
  2e6960:	2800      	cmp	r0, #0
  2e6962:	d006      	beq.n	2e6972 <_ZN27MissionConditionStayBetween8evaluateEi+0x136>
  2e6964:	6838      	ldr	r0, [r7, #0]
  2e6966:	6803      	ldr	r3, [r0, #0]
  2e6968:	6c5b      	ldr	r3, [r3, #68]
  2e696a:	4798      	blx	r3
  2e696c:	4540      	cmp	r0, r8
  2e696e:	d100      	bne.n	2e6972 <_ZN27MissionConditionStayBetween8evaluateEi+0x136>
  2e6970:	e779      	b.n	2e6866 <_ZN27MissionConditionStayBetween8evaluateEi+0x2a>
  2e6972:	4b1c      	ldr	r3, [pc, #112]	(2e69e4 <_ZN27MissionConditionStayBetween8evaluateEi+0x1a8>)
  2e6974:	6927      	ldr	r7, [r4, #16]
  2e6976:	1c30      	adds	r0, r6, #0
  2e6978:	58eb      	ldr	r3, [r5, r3]
  2e697a:	1c39      	adds	r1, r7, #0
  2e697c:	681a      	ldr	r2, [r3, #0]
  2e697e:	23b0      	movs	r3, #176
  2e6980:	58d3      	ldr	r3, [r2, r3]
  2e6982:	4698      	mov	r8, r3
  2e6984:	f797 ef8e 	blx	27e8a4 <_stack+0x1fe8a4>
  2e6988:	1c39      	adds	r1, r7, #0
  2e698a:	1c05      	adds	r5, r0, #0
  2e698c:	68e0      	ldr	r0, [r4, #12]
  2e698e:	f797 ef8a 	blx	27e8a4 <_stack+0x1fe8a4>
  2e6992:	1c01      	adds	r1, r0, #0
  2e6994:	1c28      	adds	r0, r5, #0
  2e6996:	f798 eb8e 	blx	27f0b4 <_stack+0x1ff0b4>
  2e699a:	1c01      	adds	r1, r0, #0
  2e699c:	4640      	mov	r0, r8
  2e699e:	f7d3 fa99 	bl	2b9ed4 <_ZN5Gauge13setPercentageEf>
  2e69a2:	2001      	movs	r0, #1
  2e69a4:	e762      	b.n	2e686c <_ZN27MissionConditionStayBetween8evaluateEi+0x30>
  2e69a6:	4b10      	ldr	r3, [pc, #64]	(2e69e8 <_ZN27MissionConditionStayBetween8evaluateEi+0x1ac>)
  2e69a8:	2000      	movs	r0, #0
  2e69aa:	6163      	str	r3, [r4, #20]
  2e69ac:	e75e      	b.n	2e686c <_ZN27MissionConditionStayBetween8evaluateEi+0x30>
  2e69ae:	68a0      	ldr	r0, [r4, #8]
  2e69b0:	f7b6 fee0 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2e69b4:	2800      	cmp	r0, #0
  2e69b6:	d009      	beq.n	2e69cc <_ZN27MissionConditionStayBetween8evaluateEi+0x190>
  2e69b8:	68a2      	ldr	r2, [r4, #8]
  2e69ba:	23a0      	movs	r3, #160
  2e69bc:	009b      	lsls	r3, r3, #2
  2e69be:	58d3      	ldr	r3, [r2, r3]
  2e69c0:	2b00      	cmp	r3, #0
  2e69c2:	d003      	beq.n	2e69cc <_ZN27MissionConditionStayBetween8evaluateEi+0x190>
  2e69c4:	4a06      	ldr	r2, [pc, #24]	(2e69e0 <_ZN27MissionConditionStayBetween8evaluateEi+0x1a4>)
  2e69c6:	589a      	ldr	r2, [r3, r2]
  2e69c8:	4690      	mov	r8, r2
  2e69ca:	e7ba      	b.n	2e6942 <_ZN27MissionConditionStayBetween8evaluateEi+0x106>
  2e69cc:	2200      	movs	r2, #0
  2e69ce:	4690      	mov	r8, r2
  2e69d0:	e7b7      	b.n	2e6942 <_ZN27MissionConditionStayBetween8evaluateEi+0x106>
  2e69d2:	46c0      	nop			(mov r8, r8)
  2e69d4:	0038d336 	.word	0x0038d336
  2e69d8:	0000305e 	.word	0x0000305e
  2e69dc:	00002844 	.word	0x00002844
  2e69e0:	0000064c 	.word	0x0000064c
  2e69e4:	000034a4 	.word	0x000034a4
  2e69e8:	0000305d 	.word	0x0000305d
