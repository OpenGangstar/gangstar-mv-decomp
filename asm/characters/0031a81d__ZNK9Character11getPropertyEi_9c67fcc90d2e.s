/* _ZNK9Character11getPropertyEi
 * Character::getProperty(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67866
 * Address: 0x0031a81d  Size: 0x18f8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67866
 * Status: analysis listing
 */

0031a81c <_ZNK9Character11getPropertyEi>:
  31a81c:	b5f0      	push	{r4, r5, r6, r7, lr}
  31a81e:	4657      	mov	r7, sl
  31a820:	464e      	mov	r6, r9
  31a822:	4645      	mov	r5, r8
  31a824:	b4e0      	push	{r5, r6, r7}
  31a826:	4ddc      	ldr	r5, [pc, #880]	(31ab98 <_ZNK9Character11getPropertyEi+0x37c>)
  31a828:	b0fc      	sub	sp, #496
  31a82a:	1c04      	adds	r4, r0, #0
  31a82c:	447d      	add	r5, pc
  31a82e:	29ab      	cmp	r1, #171
  31a830:	d844      	bhi.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31a832:	4bda      	ldr	r3, [pc, #872]	(31ab9c <_ZNK9Character11getPropertyEi+0x380>)
  31a834:	0089      	lsls	r1, r1, #2
  31a836:	18eb      	adds	r3, r5, r3
  31a838:	585a      	ldr	r2, [r3, r1]
  31a83a:	18d3      	adds	r3, r2, r3
  31a83c:	469f      	mov	pc, r3
  31a83e:	259e      	movs	r5, #158
  31a840:	00ed      	lsls	r5, r5, #3
  31a842:	5940      	ldr	r0, [r0, r5]
  31a844:	2800      	cmp	r0, #0
  31a846:	d101      	bne.n	31a84c <_ZNK9Character11getPropertyEi+0x30>
  31a848:	f001 fac0 	bl	31bdcc <_ZNK9Character11getPropertyEi+0x15b0>
  31a84c:	f782 fff8 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  31a850:	2800      	cmp	r0, #0
  31a852:	d101      	bne.n	31a858 <_ZNK9Character11getPropertyEi+0x3c>
  31a854:	f001 faba 	bl	31bdcc <_ZNK9Character11getPropertyEi+0x15b0>
  31a858:	5964      	ldr	r4, [r4, r5]
  31a85a:	21fa      	movs	r1, #250
  31a85c:	0049      	lsls	r1, r1, #1
  31a85e:	1c20      	adds	r0, r4, #0
  31a860:	f7f2 ff2a 	bl	30d6b8 <_ZN9Character11hasAttackedEj>
  31a864:	2800      	cmp	r0, #0
  31a866:	d101      	bne.n	31a86c <_ZNK9Character11getPropertyEi+0x50>
  31a868:	f001 fab0 	bl	31bdcc <_ZNK9Character11getPropertyEi+0x15b0>
  31a86c:	4dcc      	ldr	r5, [pc, #816]	(31aba0 <_ZNK9Character11getPropertyEi+0x384>)
  31a86e:	5960      	ldr	r0, [r4, r5]
  31a870:	2800      	cmp	r0, #0
  31a872:	d101      	bne.n	31a878 <_ZNK9Character11getPropertyEi+0x5c>
  31a874:	f001 faaa 	bl	31bdcc <_ZNK9Character11getPropertyEi+0x15b0>
  31a878:	f782 ffe2 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  31a87c:	2800      	cmp	r0, #0
  31a87e:	d001      	beq.n	31a884 <_ZNK9Character11getPropertyEi+0x68>
  31a880:	f001 fc32 	bl	31c0e8 <_ZNK9Character11getPropertyEi+0x18cc>
  31a884:	5960      	ldr	r0, [r4, r5]
  31a886:	f782 ff75 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  31a88a:	2800      	cmp	r0, #0
  31a88c:	d101      	bne.n	31a892 <_ZNK9Character11getPropertyEi+0x76>
  31a88e:	f001 fa9d 	bl	31bdcc <_ZNK9Character11getPropertyEi+0x15b0>
  31a892:	5962      	ldr	r2, [r4, r5]
  31a894:	23a0      	movs	r3, #160
  31a896:	009b      	lsls	r3, r3, #2
  31a898:	58d5      	ldr	r5, [r2, r3]
  31a89a:	2d00      	cmp	r5, #0
  31a89c:	d101      	bne.n	31a8a2 <_ZNK9Character11getPropertyEi+0x86>
  31a89e:	f001 fa95 	bl	31bdcc <_ZNK9Character11getPropertyEi+0x15b0>
  31a8a2:	f7a8 ff2b 	bl	2c36fc <_ZN15FactionsManager11getInstanceEv>
  31a8a6:	23b3      	movs	r3, #179
  31a8a8:	00db      	lsls	r3, r3, #3
  31a8aa:	58e1      	ldr	r1, [r4, r3]
  31a8ac:	58ea      	ldr	r2, [r5, r3]
  31a8ae:	f007 fa6b 	bl	321d88 <_ZN15FactionsManager10isFriendlyEii>
  31a8b2:	2301      	movs	r3, #1
  31a8b4:	1c06      	adds	r6, r0, #0
  31a8b6:	405e      	eors	r6, r3
  31a8b8:	0636      	lsls	r6, r6, #24
  31a8ba:	0e36      	lsrs	r6, r6, #24
  31a8bc:	b07c      	add	sp, #496
  31a8be:	1c30      	adds	r0, r6, #0
  31a8c0:	bc1c      	pop	{r2, r3, r4}
  31a8c2:	4690      	mov	r8, r2
  31a8c4:	4699      	mov	r9, r3
  31a8c6:	46a2      	mov	sl, r4
  31a8c8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  31a8ca:	6803      	ldr	r3, [r0, #0]
  31a8cc:	216e      	movs	r1, #110
  31a8ce:	6b5b      	ldr	r3, [r3, #52]
  31a8d0:	4798      	blx	r3
  31a8d2:	2800      	cmp	r0, #0
  31a8d4:	d001      	beq.n	31a8da <_ZNK9Character11getPropertyEi+0xbe>
  31a8d6:	f001 f985 	bl	31bbe4 <_ZNK9Character11getPropertyEi+0x13c8>
  31a8da:	2601      	movs	r6, #1
  31a8dc:	e7ee      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31a8de:	6803      	ldr	r3, [r0, #0]
  31a8e0:	216b      	movs	r1, #107
  31a8e2:	6b5b      	ldr	r3, [r3, #52]
  31a8e4:	4798      	blx	r3
  31a8e6:	2800      	cmp	r0, #0
  31a8e8:	d101      	bne.n	31a8ee <_ZNK9Character11getPropertyEi+0xd2>
  31a8ea:	f001 f997 	bl	31bc1c <_ZNK9Character11getPropertyEi+0x1400>
  31a8ee:	2601      	movs	r6, #1
  31a8f0:	e7e4      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31a8f2:	6803      	ldr	r3, [r0, #0]
  31a8f4:	2130      	movs	r1, #48
  31a8f6:	2601      	movs	r6, #1
  31a8f8:	6b5b      	ldr	r3, [r3, #52]
  31a8fa:	4798      	blx	r3
  31a8fc:	2800      	cmp	r0, #0
  31a8fe:	d1dd      	bne.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31a900:	6823      	ldr	r3, [r4, #0]
  31a902:	1c20      	adds	r0, r4, #0
  31a904:	21aa      	movs	r1, #170
  31a906:	6b5b      	ldr	r3, [r3, #52]
  31a908:	4798      	blx	r3
  31a90a:	1c06      	adds	r6, r0, #0
  31a90c:	1e73      	subs	r3, r6, #1
  31a90e:	419e      	sbcs	r6, r3
  31a910:	e7d4      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31a912:	4ba4      	ldr	r3, [pc, #656]	(31aba4 <_ZNK9Character11getPropertyEi+0x388>)
  31a914:	2600      	movs	r6, #0
  31a916:	5cc3      	ldrb	r3, [r0, r3]
  31a918:	2b00      	cmp	r3, #0
  31a91a:	d0cf      	beq.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31a91c:	f7ee fa34 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  31a920:	f7ec fa1a 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  31a924:	2601      	movs	r6, #1
  31a926:	2800      	cmp	r0, #0
  31a928:	d0c8      	beq.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31a92a:	4b9f      	ldr	r3, [pc, #636]	(31aba8 <_ZNK9Character11getPropertyEi+0x38c>)
  31a92c:	5ce6      	ldrb	r6, [r4, r3]
  31a92e:	e7c5      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31a930:	4b9b      	ldr	r3, [pc, #620]	(31aba0 <_ZNK9Character11getPropertyEi+0x384>)
  31a932:	58c6      	ldr	r6, [r0, r3]
  31a934:	1e73      	subs	r3, r6, #1
  31a936:	419e      	sbcs	r6, r3
  31a938:	e7c0      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31a93a:	4b9c      	ldr	r3, [pc, #624]	(31abac <_ZNK9Character11getPropertyEi+0x390>)
  31a93c:	2100      	movs	r1, #0
  31a93e:	2600      	movs	r6, #0
  31a940:	58c0      	ldr	r0, [r0, r3]
  31a942:	f763 ef7a 	blx	27e838 <_stack+0x1fe838>
  31a946:	2800      	cmp	r0, #0
  31a948:	d0b8      	beq.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31a94a:	6823      	ldr	r3, [r4, #0]
  31a94c:	ae28      	add	r6, sp, #160
  31a94e:	ad25      	add	r5, sp, #148
  31a950:	6ddb      	ldr	r3, [r3, #92]
  31a952:	1c30      	adds	r0, r6, #0
  31a954:	1c21      	adds	r1, r4, #0
  31a956:	4798      	blx	r3
  31a958:	1c28      	adds	r0, r5, #0
  31a95a:	1c21      	adds	r1, r4, #0
  31a95c:	f7f3 f8a6 	bl	30daac <_ZNK9Character18getGuardZoneCenterEv>
  31a960:	9925      	ldr	r1, [sp, #148]
  31a962:	9828      	ldr	r0, [sp, #160]
  31a964:	f763 ef9e 	blx	27e8a4 <_stack+0x1fe8a4>
  31a968:	6869      	ldr	r1, [r5, #4]
  31a96a:	1c04      	adds	r4, r0, #0
  31a96c:	6870      	ldr	r0, [r6, #4]
  31a96e:	f763 ef9a 	blx	27e8a4 <_stack+0x1fe8a4>
  31a972:	68a9      	ldr	r1, [r5, #8]
  31a974:	1c07      	adds	r7, r0, #0
  31a976:	68b0      	ldr	r0, [r6, #8]
  31a978:	f763 ef94 	blx	27e8a4 <_stack+0x1fe8a4>
  31a97c:	1c21      	adds	r1, r4, #0
  31a97e:	1c05      	adds	r5, r0, #0
  31a980:	1c20      	adds	r0, r4, #0
  31a982:	f764 ec04 	blx	27f18c <_stack+0x1ff18c>
  31a986:	1c39      	adds	r1, r7, #0
  31a988:	1c04      	adds	r4, r0, #0
  31a98a:	1c38      	adds	r0, r7, #0
  31a98c:	f764 ebfe 	blx	27f18c <_stack+0x1ff18c>
  31a990:	1c01      	adds	r1, r0, #0
  31a992:	1c20      	adds	r0, r4, #0
  31a994:	f764 eb22 	blx	27efdc <_stack+0x1fefdc>
  31a998:	1c29      	adds	r1, r5, #0
  31a99a:	1c04      	adds	r4, r0, #0
  31a99c:	1c28      	adds	r0, r5, #0
  31a99e:	f764 ebf6 	blx	27f18c <_stack+0x1ff18c>
  31a9a2:	1c01      	adds	r1, r0, #0
  31a9a4:	1c20      	adds	r0, r4, #0
  31a9a6:	f764 eb1a 	blx	27efdc <_stack+0x1fefdc>
  31a9aa:	4981      	ldr	r1, [pc, #516]	(31abb0 <_ZNK9Character11getPropertyEi+0x394>)
  31a9ac:	2600      	movs	r6, #0
  31a9ae:	f763 ef44 	blx	27e838 <_stack+0x1fe838>
  31a9b2:	2800      	cmp	r0, #0
  31a9b4:	d100      	bne.n	31a9b8 <_ZNK9Character11getPropertyEi+0x19c>
  31a9b6:	e781      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31a9b8:	2601      	movs	r6, #1
  31a9ba:	e77f      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31a9bc:	4d7b      	ldr	r5, [pc, #492]	(31abac <_ZNK9Character11getPropertyEi+0x390>)
  31a9be:	2100      	movs	r1, #0
  31a9c0:	2600      	movs	r6, #0
  31a9c2:	5940      	ldr	r0, [r0, r5]
  31a9c4:	f763 ef38 	blx	27e838 <_stack+0x1fe838>
  31a9c8:	2800      	cmp	r0, #0
  31a9ca:	d100      	bne.n	31a9ce <_ZNK9Character11getPropertyEi+0x1b2>
  31a9cc:	e776      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31a9ce:	6823      	ldr	r3, [r4, #0]
  31a9d0:	ae2e      	add	r6, sp, #184
  31a9d2:	af2b      	add	r7, sp, #172
  31a9d4:	6ddb      	ldr	r3, [r3, #92]
  31a9d6:	1c30      	adds	r0, r6, #0
  31a9d8:	1c21      	adds	r1, r4, #0
  31a9da:	4798      	blx	r3
  31a9dc:	1c38      	adds	r0, r7, #0
  31a9de:	1c21      	adds	r1, r4, #0
  31a9e0:	f7f3 f864 	bl	30daac <_ZNK9Character18getGuardZoneCenterEv>
  31a9e4:	992b      	ldr	r1, [sp, #172]
  31a9e6:	982e      	ldr	r0, [sp, #184]
  31a9e8:	f763 ef5c 	blx	27e8a4 <_stack+0x1fe8a4>
  31a9ec:	6879      	ldr	r1, [r7, #4]
  31a9ee:	4680      	mov	r8, r0
  31a9f0:	6870      	ldr	r0, [r6, #4]
  31a9f2:	f763 ef58 	blx	27e8a4 <_stack+0x1fe8a4>
  31a9f6:	68b9      	ldr	r1, [r7, #8]
  31a9f8:	4682      	mov	sl, r0
  31a9fa:	68b0      	ldr	r0, [r6, #8]
  31a9fc:	f763 ef52 	blx	27e8a4 <_stack+0x1fe8a4>
  31aa00:	5961      	ldr	r1, [r4, r5]
  31aa02:	1c07      	adds	r7, r0, #0
  31aa04:	2600      	movs	r6, #0
  31aa06:	1c08      	adds	r0, r1, #0
  31aa08:	f764 ebc0 	blx	27f18c <_stack+0x1ff18c>
  31aa0c:	4641      	mov	r1, r8
  31aa0e:	1c05      	adds	r5, r0, #0
  31aa10:	4640      	mov	r0, r8
  31aa12:	f764 ebbc 	blx	27f18c <_stack+0x1ff18c>
  31aa16:	4651      	mov	r1, sl
  31aa18:	1c04      	adds	r4, r0, #0
  31aa1a:	4650      	mov	r0, sl
  31aa1c:	f764 ebb6 	blx	27f18c <_stack+0x1ff18c>
  31aa20:	1c01      	adds	r1, r0, #0
  31aa22:	1c20      	adds	r0, r4, #0
  31aa24:	f764 eada 	blx	27efdc <_stack+0x1fefdc>
  31aa28:	1c39      	adds	r1, r7, #0
  31aa2a:	1c04      	adds	r4, r0, #0
  31aa2c:	1c38      	adds	r0, r7, #0
  31aa2e:	f764 ebae 	blx	27f18c <_stack+0x1ff18c>
  31aa32:	1c01      	adds	r1, r0, #0
  31aa34:	1c20      	adds	r0, r4, #0
  31aa36:	f764 ead2 	blx	27efdc <_stack+0x1fefdc>
  31aa3a:	1c01      	adds	r1, r0, #0
  31aa3c:	1c28      	adds	r0, r5, #0
  31aa3e:	f764 e8d0 	blx	27ebe0 <_stack+0x1febe0>
  31aa42:	2800      	cmp	r0, #0
  31aa44:	d100      	bne.n	31aa48 <_ZNK9Character11getPropertyEi+0x22c>
  31aa46:	e739      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31aa48:	2601      	movs	r6, #1
  31aa4a:	e737      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31aa4c:	4b57      	ldr	r3, [pc, #348]	(31abac <_ZNK9Character11getPropertyEi+0x390>)
  31aa4e:	2100      	movs	r1, #0
  31aa50:	2600      	movs	r6, #0
  31aa52:	58c0      	ldr	r0, [r0, r3]
  31aa54:	f763 eef0 	blx	27e838 <_stack+0x1fe838>
  31aa58:	2800      	cmp	r0, #0
  31aa5a:	d100      	bne.n	31aa5e <_ZNK9Character11getPropertyEi+0x242>
  31aa5c:	e72e      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31aa5e:	2601      	movs	r6, #1
  31aa60:	e72c      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31aa62:	f7f2 f81f 	bl	30caa4 <_ZNK9Character12heardGunshotEv>
  31aa66:	1c20      	adds	r0, r4, #0
  31aa68:	f7f2 f81c 	bl	30caa4 <_ZNK9Character12heardGunshotEv>
  31aa6c:	1c06      	adds	r6, r0, #0
  31aa6e:	e725      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31aa70:	23b1      	movs	r3, #177
  31aa72:	00db      	lsls	r3, r3, #3
  31aa74:	58c6      	ldr	r6, [r0, r3]
  31aa76:	3e01      	subs	r6, #1
  31aa78:	4273      	negs	r3, r6
  31aa7a:	415e      	adcs	r6, r3
  31aa7c:	e71e      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31aa7e:	23b1      	movs	r3, #177
  31aa80:	00db      	lsls	r3, r3, #3
  31aa82:	58c6      	ldr	r6, [r0, r3]
  31aa84:	4273      	negs	r3, r6
  31aa86:	415e      	adcs	r6, r3
  31aa88:	e718      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31aa8a:	4b4a      	ldr	r3, [pc, #296]	(31abb4 <_ZNK9Character11getPropertyEi+0x398>)
  31aa8c:	5cc6      	ldrb	r6, [r0, r3]
  31aa8e:	e715      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31aa90:	4b49      	ldr	r3, [pc, #292]	(31abb8 <_ZNK9Character11getPropertyEi+0x39c>)
  31aa92:	5cc6      	ldrb	r6, [r0, r3]
  31aa94:	e712      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31aa96:	4b49      	ldr	r3, [pc, #292]	(31abbc <_ZNK9Character11getPropertyEi+0x3a0>)
  31aa98:	58c6      	ldr	r6, [r0, r3]
  31aa9a:	3e05      	subs	r6, #5
  31aa9c:	4273      	negs	r3, r6
  31aa9e:	415e      	adcs	r6, r3
  31aaa0:	e70c      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31aaa2:	4b46      	ldr	r3, [pc, #280]	(31abbc <_ZNK9Character11getPropertyEi+0x3a0>)
  31aaa4:	58c6      	ldr	r6, [r0, r3]
  31aaa6:	3e04      	subs	r6, #4
  31aaa8:	4273      	negs	r3, r6
  31aaaa:	415e      	adcs	r6, r3
  31aaac:	e706      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31aaae:	4b43      	ldr	r3, [pc, #268]	(31abbc <_ZNK9Character11getPropertyEi+0x3a0>)
  31aab0:	58c6      	ldr	r6, [r0, r3]
  31aab2:	3e03      	subs	r6, #3
  31aab4:	4273      	negs	r3, r6
  31aab6:	415e      	adcs	r6, r3
  31aab8:	e700      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31aaba:	4b40      	ldr	r3, [pc, #256]	(31abbc <_ZNK9Character11getPropertyEi+0x3a0>)
  31aabc:	58c6      	ldr	r6, [r0, r3]
  31aabe:	3e02      	subs	r6, #2
  31aac0:	4273      	negs	r3, r6
  31aac2:	415e      	adcs	r6, r3
  31aac4:	e6fa      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31aac6:	4d3d      	ldr	r5, [pc, #244]	(31abbc <_ZNK9Character11getPropertyEi+0x3a0>)
  31aac8:	5943      	ldr	r3, [r0, r5]
  31aaca:	2b01      	cmp	r3, #1
  31aacc:	d101      	bne.n	31aad2 <_ZNK9Character11getPropertyEi+0x2b6>
  31aace:	f001 f94f 	bl	31bd70 <_ZNK9Character11getPropertyEi+0x1554>
  31aad2:	2600      	movs	r6, #0
  31aad4:	e6f2      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31aad6:	4d39      	ldr	r5, [pc, #228]	(31abbc <_ZNK9Character11getPropertyEi+0x3a0>)
  31aad8:	5943      	ldr	r3, [r0, r5]
  31aada:	2b01      	cmp	r3, #1
  31aadc:	d101      	bne.n	31aae2 <_ZNK9Character11getPropertyEi+0x2c6>
  31aade:	f001 f935 	bl	31bd4c <_ZNK9Character11getPropertyEi+0x1530>
  31aae2:	2600      	movs	r6, #0
  31aae4:	e6ea      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31aae6:	4b35      	ldr	r3, [pc, #212]	(31abbc <_ZNK9Character11getPropertyEi+0x3a0>)
  31aae8:	58c6      	ldr	r6, [r0, r3]
  31aaea:	1e73      	subs	r3, r6, #1
  31aaec:	419e      	sbcs	r6, r3
  31aaee:	e6e5      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31aaf0:	f7f1 feae 	bl	30c850 <_ZNK9Character17isSeatedInVehicleEv>
  31aaf4:	1c20      	adds	r0, r4, #0
  31aaf6:	f7f1 feab 	bl	30c850 <_ZNK9Character17isSeatedInVehicleEv>
  31aafa:	1c06      	adds	r6, r0, #0
  31aafc:	e6de      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31aafe:	4b30      	ldr	r3, [pc, #192]	(31abc0 <_ZNK9Character11getPropertyEi+0x3a4>)
  31ab00:	2600      	movs	r6, #0
  31ab02:	58c3      	ldr	r3, [r0, r3]
  31ab04:	2b00      	cmp	r3, #0
  31ab06:	d100      	bne.n	31ab0a <_ZNK9Character11getPropertyEi+0x2ee>
  31ab08:	e6d8      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ab0a:	f7f3 f853 	bl	30dbb4 <_ZNK9Character14isUnderVehicleEv>
  31ab0e:	1c06      	adds	r6, r0, #0
  31ab10:	e6d4      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ab12:	4b2c      	ldr	r3, [pc, #176]	(31abc4 <_ZNK9Character11getPropertyEi+0x3a8>)
  31ab14:	58c6      	ldr	r6, [r0, r3]
  31ab16:	3e04      	subs	r6, #4
  31ab18:	4273      	negs	r3, r6
  31ab1a:	415e      	adcs	r6, r3
  31ab1c:	e6ce      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ab1e:	4b29      	ldr	r3, [pc, #164]	(31abc4 <_ZNK9Character11getPropertyEi+0x3a8>)
  31ab20:	58c6      	ldr	r6, [r0, r3]
  31ab22:	3e03      	subs	r6, #3
  31ab24:	4273      	negs	r3, r6
  31ab26:	415e      	adcs	r6, r3
  31ab28:	e6c8      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ab2a:	4b26      	ldr	r3, [pc, #152]	(31abc4 <_ZNK9Character11getPropertyEi+0x3a8>)
  31ab2c:	58c6      	ldr	r6, [r0, r3]
  31ab2e:	3e06      	subs	r6, #6
  31ab30:	4273      	negs	r3, r6
  31ab32:	415e      	adcs	r6, r3
  31ab34:	e6c2      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ab36:	4b23      	ldr	r3, [pc, #140]	(31abc4 <_ZNK9Character11getPropertyEi+0x3a8>)
  31ab38:	58c6      	ldr	r6, [r0, r3]
  31ab3a:	3e05      	subs	r6, #5
  31ab3c:	4273      	negs	r3, r6
  31ab3e:	415e      	adcs	r6, r3
  31ab40:	e6bc      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ab42:	4b20      	ldr	r3, [pc, #128]	(31abc4 <_ZNK9Character11getPropertyEi+0x3a8>)
  31ab44:	58c6      	ldr	r6, [r0, r3]
  31ab46:	3e08      	subs	r6, #8
  31ab48:	4273      	negs	r3, r6
  31ab4a:	415e      	adcs	r6, r3
  31ab4c:	e6b6      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ab4e:	4b1d      	ldr	r3, [pc, #116]	(31abc4 <_ZNK9Character11getPropertyEi+0x3a8>)
  31ab50:	58c6      	ldr	r6, [r0, r3]
  31ab52:	3e07      	subs	r6, #7
  31ab54:	4273      	negs	r3, r6
  31ab56:	415e      	adcs	r6, r3
  31ab58:	e6b0      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ab5a:	4b1a      	ldr	r3, [pc, #104]	(31abc4 <_ZNK9Character11getPropertyEi+0x3a8>)
  31ab5c:	58c6      	ldr	r6, [r0, r3]
  31ab5e:	3e02      	subs	r6, #2
  31ab60:	4273      	negs	r3, r6
  31ab62:	415e      	adcs	r6, r3
  31ab64:	e6aa      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ab66:	4b17      	ldr	r3, [pc, #92]	(31abc4 <_ZNK9Character11getPropertyEi+0x3a8>)
  31ab68:	58c6      	ldr	r6, [r0, r3]
  31ab6a:	3e01      	subs	r6, #1
  31ab6c:	4273      	negs	r3, r6
  31ab6e:	415e      	adcs	r6, r3
  31ab70:	e6a4      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ab72:	4b14      	ldr	r3, [pc, #80]	(31abc4 <_ZNK9Character11getPropertyEi+0x3a8>)
  31ab74:	58c6      	ldr	r6, [r0, r3]
  31ab76:	1e73      	subs	r3, r6, #1
  31ab78:	419e      	sbcs	r6, r3
  31ab7a:	e69f      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ab7c:	2100      	movs	r1, #0
  31ab7e:	f7f6 fd31 	bl	3115e4 <_ZNK9Character14canMoveInCoverEb>
  31ab82:	1c06      	adds	r6, r0, #0
  31ab84:	e69a      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ab86:	2101      	movs	r1, #1
  31ab88:	f7f6 fd2c 	bl	3115e4 <_ZNK9Character14canMoveInCoverEb>
  31ab8c:	1c06      	adds	r6, r0, #0
  31ab8e:	e695      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ab90:	4b0d      	ldr	r3, [pc, #52]	(31abc8 <_ZNK9Character11getPropertyEi+0x3ac>)
  31ab92:	5cc6      	ldrb	r6, [r0, r3]
  31ab94:	e692      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ab96:	46c0      	nop			(mov r8, r8)
  31ab98:	00359358 	.word	0x00359358
  31ab9c:	fff491b4 	.word	0xfff491b4
  31aba0:	0000064c 	.word	0x0000064c
  31aba4:	000005d4 	.word	0x000005d4
  31aba8:	0000045e 	.word	0x0000045e
  31abac:	0000063c 	.word	0x0000063c
  31abb0:	44610000 	.word	0x44610000
  31abb4:	000005a5 	.word	0x000005a5
  31abb8:	000005a4 	.word	0x000005a4
  31abbc:	0000048c 	.word	0x0000048c
  31abc0:	000005ac 	.word	0x000005ac
  31abc4:	00000564 	.word	0x00000564
  31abc8:	0000047e 	.word	0x0000047e
  31abcc:	6802      	ldr	r2, [r0, #0]
  31abce:	2388      	movs	r3, #136
  31abd0:	005b      	lsls	r3, r3, #1
  31abd2:	58d3      	ldr	r3, [r2, r3]
  31abd4:	4798      	blx	r3
  31abd6:	2600      	movs	r6, #0
  31abd8:	2800      	cmp	r0, #0
  31abda:	d100      	bne.n	31abde <_ZNK9Character11getPropertyEi+0x3c2>
  31abdc:	e66e      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31abde:	23f5      	movs	r3, #245
  31abe0:	009b      	lsls	r3, r3, #2
  31abe2:	5ce6      	ldrb	r6, [r4, r3]
  31abe4:	e66a      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31abe6:	4bd9      	ldr	r3, [pc, #868]	(31af4c <_ZNK9Character11getPropertyEi+0x730>)
  31abe8:	2600      	movs	r6, #0
  31abea:	58c3      	ldr	r3, [r0, r3]
  31abec:	2b00      	cmp	r3, #0
  31abee:	d100      	bne.n	31abf2 <_ZNK9Character11getPropertyEi+0x3d6>
  31abf0:	e664      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31abf2:	68da      	ldr	r2, [r3, #12]
  31abf4:	2390      	movs	r3, #144
  31abf6:	58d3      	ldr	r3, [r2, r3]
  31abf8:	7d1e      	ldrb	r6, [r3, #20]
  31abfa:	2301      	movs	r3, #1
  31abfc:	405e      	eors	r6, r3
  31abfe:	0636      	lsls	r6, r6, #24
  31ac00:	0e36      	lsrs	r6, r6, #24
  31ac02:	e65b      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ac04:	4bd2      	ldr	r3, [pc, #840]	(31af50 <_ZNK9Character11getPropertyEi+0x734>)
  31ac06:	5cc6      	ldrb	r6, [r0, r3]
  31ac08:	e658      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ac0a:	4dd2      	ldr	r5, [pc, #840]	(31af54 <_ZNK9Character11getPropertyEi+0x738>)
  31ac0c:	5940      	ldr	r0, [r0, r5]
  31ac0e:	2800      	cmp	r0, #0
  31ac10:	d005      	beq.n	31ac1e <_ZNK9Character11getPropertyEi+0x402>
  31ac12:	f782 fe15 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  31ac16:	2800      	cmp	r0, #0
  31ac18:	d001      	beq.n	31ac1e <_ZNK9Character11getPropertyEi+0x402>
  31ac1a:	f001 f888 	bl	31bd2e <_ZNK9Character11getPropertyEi+0x1512>
  31ac1e:	2600      	movs	r6, #0
  31ac20:	e64c      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ac22:	4bcc      	ldr	r3, [pc, #816]	(31af54 <_ZNK9Character11getPropertyEi+0x738>)
  31ac24:	58c3      	ldr	r3, [r0, r3]
  31ac26:	2b00      	cmp	r3, #0
  31ac28:	d101      	bne.n	31ac2e <_ZNK9Character11getPropertyEi+0x412>
  31ac2a:	f001 f9f5 	bl	31c018 <_ZNK9Character11getPropertyEi+0x17fc>
  31ac2e:	2100      	movs	r1, #0
  31ac30:	f7f2 f8c4 	bl	30cdbc <_ZNK9Character21getClosestVehicleFromEb>
  31ac34:	1c06      	adds	r6, r0, #0
  31ac36:	1e73      	subs	r3, r6, #1
  31ac38:	419e      	sbcs	r6, r3
  31ac3a:	e63f      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ac3c:	6803      	ldr	r3, [r0, #0]
  31ac3e:	6b1b      	ldr	r3, [r3, #48]
  31ac40:	4798      	blx	r3
  31ac42:	1c06      	adds	r6, r0, #0
  31ac44:	1e73      	subs	r3, r6, #1
  31ac46:	419e      	sbcs	r6, r3
  31ac48:	e638      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ac4a:	f7f1 fa8b 	bl	30c164 <_ZNK9Character13isInDeepWaterEv>
  31ac4e:	1c06      	adds	r6, r0, #0
  31ac50:	e634      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ac52:	23ab      	movs	r3, #171
  31ac54:	00db      	lsls	r3, r3, #3
  31ac56:	58c0      	ldr	r0, [r0, r3]
  31ac58:	2600      	movs	r6, #0
  31ac5a:	2800      	cmp	r0, #0
  31ac5c:	d100      	bne.n	31ac60 <_ZNK9Character11getPropertyEi+0x444>
  31ac5e:	e62d      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ac60:	f783 fc5c 	bl	29e51c <_ZN17GameObjectManager6isBoatEP11LevelObject>
  31ac64:	1c06      	adds	r6, r0, #0
  31ac66:	e629      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ac68:	4bbb      	ldr	r3, [pc, #748]	(31af58 <_ZNK9Character11getPropertyEi+0x73c>)
  31ac6a:	2600      	movs	r6, #0
  31ac6c:	58c3      	ldr	r3, [r0, r3]
  31ac6e:	021a      	lsls	r2, r3, #8
  31ac70:	d400      	bmi.n	31ac74 <_ZNK9Character11getPropertyEi+0x458>
  31ac72:	e623      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ac74:	23ab      	movs	r3, #171
  31ac76:	00db      	lsls	r3, r3, #3
  31ac78:	58c0      	ldr	r0, [r0, r3]
  31ac7a:	2601      	movs	r6, #1
  31ac7c:	2800      	cmp	r0, #0
  31ac7e:	d100      	bne.n	31ac82 <_ZNK9Character11getPropertyEi+0x466>
  31ac80:	e61c      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ac82:	f783 fc4b 	bl	29e51c <_ZN17GameObjectManager6isBoatEP11LevelObject>
  31ac86:	2301      	movs	r3, #1
  31ac88:	1c06      	adds	r6, r0, #0
  31ac8a:	405e      	eors	r6, r3
  31ac8c:	0636      	lsls	r6, r6, #24
  31ac8e:	0e36      	lsrs	r6, r6, #24
  31ac90:	e614      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ac92:	4bb1      	ldr	r3, [pc, #708]	(31af58 <_ZNK9Character11getPropertyEi+0x73c>)
  31ac94:	58c6      	ldr	r6, [r0, r3]
  31ac96:	02b6      	lsls	r6, r6, #10
  31ac98:	0ff6      	lsrs	r6, r6, #31
  31ac9a:	e60f      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ac9c:	4bae      	ldr	r3, [pc, #696]	(31af58 <_ZNK9Character11getPropertyEi+0x73c>)
  31ac9e:	58c6      	ldr	r6, [r0, r3]
  31aca0:	0276      	lsls	r6, r6, #9
  31aca2:	0ff6      	lsrs	r6, r6, #31
  31aca4:	e60a      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31aca6:	238c      	movs	r3, #140
  31aca8:	00db      	lsls	r3, r3, #3
  31acaa:	58c6      	ldr	r6, [r0, r3]
  31acac:	05f6      	lsls	r6, r6, #23
  31acae:	0ff6      	lsrs	r6, r6, #31
  31acb0:	e604      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31acb2:	2390      	movs	r3, #144
  31acb4:	00db      	lsls	r3, r3, #3
  31acb6:	58c6      	ldr	r6, [r0, r3]
  31acb8:	3e02      	subs	r6, #2
  31acba:	4273      	negs	r3, r6
  31acbc:	415e      	adcs	r6, r3
  31acbe:	e5fd      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31acc0:	2390      	movs	r3, #144
  31acc2:	00db      	lsls	r3, r3, #3
  31acc4:	58c6      	ldr	r6, [r0, r3]
  31acc6:	3e01      	subs	r6, #1
  31acc8:	4273      	negs	r3, r6
  31acca:	415e      	adcs	r6, r3
  31accc:	e5f6      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31acce:	238c      	movs	r3, #140
  31acd0:	00db      	lsls	r3, r3, #3
  31acd2:	58c6      	ldr	r6, [r0, r3]
  31acd4:	0636      	lsls	r6, r6, #24
  31acd6:	0ff6      	lsrs	r6, r6, #31
  31acd8:	e5f0      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31acda:	238c      	movs	r3, #140
  31acdc:	00db      	lsls	r3, r3, #3
  31acde:	58c6      	ldr	r6, [r0, r3]
  31ace0:	0676      	lsls	r6, r6, #25
  31ace2:	0ff6      	lsrs	r6, r6, #31
  31ace4:	e5ea      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ace6:	f783 fc57 	bl	29e598 <_ZN17GameObjectManager5isCopEPK9Character>
  31acea:	2800      	cmp	r0, #0
  31acec:	d006      	beq.n	31acfc <_ZNK9Character11getPropertyEi+0x4e0>
  31acee:	2398      	movs	r3, #152
  31acf0:	00db      	lsls	r3, r3, #3
  31acf2:	5ce3      	ldrb	r3, [r4, r3]
  31acf4:	2b00      	cmp	r3, #0
  31acf6:	d101      	bne.n	31acfc <_ZNK9Character11getPropertyEi+0x4e0>
  31acf8:	f000 ffd5 	bl	31bca6 <_ZNK9Character11getPropertyEi+0x148a>
  31acfc:	2601      	movs	r6, #1
  31acfe:	e5dd      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ad00:	f7f1 fa10 	bl	30c124 <_ZNK9Character14wantToMeleeHitEv>
  31ad04:	1c06      	adds	r6, r0, #0
  31ad06:	e5d9      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ad08:	238c      	movs	r3, #140
  31ad0a:	00db      	lsls	r3, r3, #3
  31ad0c:	58c6      	ldr	r6, [r0, r3]
  31ad0e:	07b6      	lsls	r6, r6, #30
  31ad10:	0ff6      	lsrs	r6, r6, #31
  31ad12:	e5d3      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ad14:	4d8f      	ldr	r5, [pc, #572]	(31af54 <_ZNK9Character11getPropertyEi+0x738>)
  31ad16:	5940      	ldr	r0, [r0, r5]
  31ad18:	2800      	cmp	r0, #0
  31ad1a:	d005      	beq.n	31ad28 <_ZNK9Character11getPropertyEi+0x50c>
  31ad1c:	f782 fd90 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  31ad20:	2800      	cmp	r0, #0
  31ad22:	d001      	beq.n	31ad28 <_ZNK9Character11getPropertyEi+0x50c>
  31ad24:	f000 fff7 	bl	31bd16 <_ZNK9Character11getPropertyEi+0x14fa>
  31ad28:	2600      	movs	r6, #0
  31ad2a:	e5c7      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ad2c:	4b89      	ldr	r3, [pc, #548]	(31af54 <_ZNK9Character11getPropertyEi+0x738>)
  31ad2e:	2600      	movs	r6, #0
  31ad30:	58c0      	ldr	r0, [r0, r3]
  31ad32:	2800      	cmp	r0, #0
  31ad34:	d100      	bne.n	31ad38 <_ZNK9Character11getPropertyEi+0x51c>
  31ad36:	e5c1      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ad38:	6802      	ldr	r2, [r0, #0]
  31ad3a:	2388      	movs	r3, #136
  31ad3c:	58d3      	ldr	r3, [r2, r3]
  31ad3e:	4798      	blx	r3
  31ad40:	2301      	movs	r3, #1
  31ad42:	1c06      	adds	r6, r0, #0
  31ad44:	405e      	eors	r6, r3
  31ad46:	0636      	lsls	r6, r6, #24
  31ad48:	0e36      	lsrs	r6, r6, #24
  31ad4a:	e5b7      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ad4c:	239a      	movs	r3, #154
  31ad4e:	00db      	lsls	r3, r3, #3
  31ad50:	58c1      	ldr	r1, [r0, r3]
  31ad52:	2900      	cmp	r1, #0
  31ad54:	d101      	bne.n	31ad5a <_ZNK9Character11getPropertyEi+0x53e>
  31ad56:	f001 f839 	bl	31bdcc <_ZNK9Character11getPropertyEi+0x15b0>
  31ad5a:	680b      	ldr	r3, [r1, #0]
  31ad5c:	ae6d      	add	r6, sp, #436
  31ad5e:	1c30      	adds	r0, r6, #0
  31ad60:	6ddb      	ldr	r3, [r3, #92]
  31ad62:	4798      	blx	r3
  31ad64:	6823      	ldr	r3, [r4, #0]
  31ad66:	ad6a      	add	r5, sp, #424
  31ad68:	1c28      	adds	r0, r5, #0
  31ad6a:	6ddb      	ldr	r3, [r3, #92]
  31ad6c:	1c21      	adds	r1, r4, #0
  31ad6e:	4798      	blx	r3
  31ad70:	996a      	ldr	r1, [sp, #424]
  31ad72:	986d      	ldr	r0, [sp, #436]
  31ad74:	f763 ed96 	blx	27e8a4 <_stack+0x1fe8a4>
  31ad78:	6869      	ldr	r1, [r5, #4]
  31ad7a:	1c04      	adds	r4, r0, #0
  31ad7c:	6870      	ldr	r0, [r6, #4]
  31ad7e:	f763 ed92 	blx	27e8a4 <_stack+0x1fe8a4>
  31ad82:	68a9      	ldr	r1, [r5, #8]
  31ad84:	1c07      	adds	r7, r0, #0
  31ad86:	68b0      	ldr	r0, [r6, #8]
  31ad88:	f763 ed8c 	blx	27e8a4 <_stack+0x1fe8a4>
  31ad8c:	1c21      	adds	r1, r4, #0
  31ad8e:	1c05      	adds	r5, r0, #0
  31ad90:	1c20      	adds	r0, r4, #0
  31ad92:	f764 e9fc 	blx	27f18c <_stack+0x1ff18c>
  31ad96:	1c39      	adds	r1, r7, #0
  31ad98:	1c04      	adds	r4, r0, #0
  31ad9a:	1c38      	adds	r0, r7, #0
  31ad9c:	f764 e9f6 	blx	27f18c <_stack+0x1ff18c>
  31ada0:	1c01      	adds	r1, r0, #0
  31ada2:	1c20      	adds	r0, r4, #0
  31ada4:	f764 e91a 	blx	27efdc <_stack+0x1fefdc>
  31ada8:	1c29      	adds	r1, r5, #0
  31adaa:	1c04      	adds	r4, r0, #0
  31adac:	1c28      	adds	r0, r5, #0
  31adae:	f764 e9ee 	blx	27f18c <_stack+0x1ff18c>
  31adb2:	1c01      	adds	r1, r0, #0
  31adb4:	1c20      	adds	r0, r4, #0
  31adb6:	f764 e912 	blx	27efdc <_stack+0x1fefdc>
  31adba:	f763 edec 	blx	27e994 <_stack+0x1fe994>
  31adbe:	1c06      	adds	r6, r0, #0
  31adc0:	e57c      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31adc2:	238c      	movs	r3, #140
  31adc4:	00db      	lsls	r3, r3, #3
  31adc6:	58c6      	ldr	r6, [r0, r3]
  31adc8:	0736      	lsls	r6, r6, #28
  31adca:	0ff6      	lsrs	r6, r6, #31
  31adcc:	e576      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31adce:	238c      	movs	r3, #140
  31add0:	00db      	lsls	r3, r3, #3
  31add2:	58c6      	ldr	r6, [r0, r3]
  31add4:	0776      	lsls	r6, r6, #29
  31add6:	0ff6      	lsrs	r6, r6, #31
  31add8:	e570      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31adda:	4b5f      	ldr	r3, [pc, #380]	(31af58 <_ZNK9Character11getPropertyEi+0x73c>)
  31addc:	58c6      	ldr	r6, [r0, r3]
  31adde:	0636      	lsls	r6, r6, #24
  31ade0:	0ff6      	lsrs	r6, r6, #31
  31ade2:	e56b      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ade4:	4b5d      	ldr	r3, [pc, #372]	(31af5c <_ZNK9Character11getPropertyEi+0x740>)
  31ade6:	5cc6      	ldrb	r6, [r0, r3]
  31ade8:	e568      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31adea:	4b5d      	ldr	r3, [pc, #372]	(31af60 <_ZNK9Character11getPropertyEi+0x744>)
  31adec:	58c6      	ldr	r6, [r0, r3]
  31adee:	3e06      	subs	r6, #6
  31adf0:	4273      	negs	r3, r6
  31adf2:	415e      	adcs	r6, r3
  31adf4:	e562      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31adf6:	4b5a      	ldr	r3, [pc, #360]	(31af60 <_ZNK9Character11getPropertyEi+0x744>)
  31adf8:	58c6      	ldr	r6, [r0, r3]
  31adfa:	3e04      	subs	r6, #4
  31adfc:	4273      	negs	r3, r6
  31adfe:	415e      	adcs	r6, r3
  31ae00:	e55c      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ae02:	4b57      	ldr	r3, [pc, #348]	(31af60 <_ZNK9Character11getPropertyEi+0x744>)
  31ae04:	58c6      	ldr	r6, [r0, r3]
  31ae06:	3e01      	subs	r6, #1
  31ae08:	4273      	negs	r3, r6
  31ae0a:	415e      	adcs	r6, r3
  31ae0c:	e556      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ae0e:	4b54      	ldr	r3, [pc, #336]	(31af60 <_ZNK9Character11getPropertyEi+0x744>)
  31ae10:	58c6      	ldr	r6, [r0, r3]
  31ae12:	3e05      	subs	r6, #5
  31ae14:	4273      	negs	r3, r6
  31ae16:	415e      	adcs	r6, r3
  31ae18:	e550      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ae1a:	4b51      	ldr	r3, [pc, #324]	(31af60 <_ZNK9Character11getPropertyEi+0x744>)
  31ae1c:	2600      	movs	r6, #0
  31ae1e:	2201      	movs	r2, #1
  31ae20:	58c3      	ldr	r3, [r0, r3]
  31ae22:	3b02      	subs	r3, #2
  31ae24:	429a      	cmp	r2, r3
  31ae26:	4176      	adcs	r6, r6
  31ae28:	e548      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ae2a:	4b4d      	ldr	r3, [pc, #308]	(31af60 <_ZNK9Character11getPropertyEi+0x744>)
  31ae2c:	58c6      	ldr	r6, [r0, r3]
  31ae2e:	1e73      	subs	r3, r6, #1
  31ae30:	419e      	sbcs	r6, r3
  31ae32:	e543      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ae34:	2394      	movs	r3, #148
  31ae36:	00db      	lsls	r3, r3, #3
  31ae38:	5cc6      	ldrb	r6, [r0, r3]
  31ae3a:	e53f      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ae3c:	4b46      	ldr	r3, [pc, #280]	(31af58 <_ZNK9Character11getPropertyEi+0x73c>)
  31ae3e:	58c6      	ldr	r6, [r0, r3]
  31ae40:	0776      	lsls	r6, r6, #29
  31ae42:	0ff6      	lsrs	r6, r6, #31
  31ae44:	e53a      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ae46:	23bc      	movs	r3, #188
  31ae48:	00db      	lsls	r3, r3, #3
  31ae4a:	58c3      	ldr	r3, [r0, r3]
  31ae4c:	2600      	movs	r6, #0
  31ae4e:	2b00      	cmp	r3, #0
  31ae50:	d100      	bne.n	31ae54 <_ZNK9Character11getPropertyEi+0x638>
  31ae52:	e533      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ae54:	23bd      	movs	r3, #189
  31ae56:	00db      	lsls	r3, r3, #3
  31ae58:	58c6      	ldr	r6, [r0, r3]
  31ae5a:	3e01      	subs	r6, #1
  31ae5c:	4273      	negs	r3, r6
  31ae5e:	415e      	adcs	r6, r3
  31ae60:	e52c      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ae62:	23bc      	movs	r3, #188
  31ae64:	00db      	lsls	r3, r3, #3
  31ae66:	58c6      	ldr	r6, [r0, r3]
  31ae68:	1e73      	subs	r3, r6, #1
  31ae6a:	419e      	sbcs	r6, r3
  31ae6c:	e526      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ae6e:	23ab      	movs	r3, #171
  31ae70:	00db      	lsls	r3, r3, #3
  31ae72:	58c2      	ldr	r2, [r0, r3]
  31ae74:	23a9      	movs	r3, #169
  31ae76:	009b      	lsls	r3, r3, #2
  31ae78:	58d6      	ldr	r6, [r2, r3]
  31ae7a:	1e73      	subs	r3, r6, #1
  31ae7c:	419e      	sbcs	r6, r3
  31ae7e:	e51d      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ae80:	23ab      	movs	r3, #171
  31ae82:	00db      	lsls	r3, r3, #3
  31ae84:	58c2      	ldr	r2, [r0, r3]
  31ae86:	23c0      	movs	r3, #192
  31ae88:	005b      	lsls	r3, r3, #1
  31ae8a:	58d6      	ldr	r6, [r2, r3]
  31ae8c:	0336      	lsls	r6, r6, #12
  31ae8e:	0ff6      	lsrs	r6, r6, #31
  31ae90:	e514      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ae92:	23ab      	movs	r3, #171
  31ae94:	00db      	lsls	r3, r3, #3
  31ae96:	58c3      	ldr	r3, [r0, r3]
  31ae98:	699b      	ldr	r3, [r3, #24]
  31ae9a:	6b1a      	ldr	r2, [r3, #48]
  31ae9c:	2358      	movs	r3, #88
  31ae9e:	5cd6      	ldrb	r6, [r2, r3]
  31aea0:	e50c      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31aea2:	f7f1 fe6b 	bl	30cb7c <_ZN9Character30isProgressingTowardDestinationEv>
  31aea6:	1c06      	adds	r6, r0, #0
  31aea8:	e508      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31aeaa:	8d06      	ldrh	r6, [r0, #40]
  31aeac:	0676      	lsls	r6, r6, #25
  31aeae:	0ff6      	lsrs	r6, r6, #31
  31aeb0:	e504      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31aeb2:	4d2c      	ldr	r5, [pc, #176]	(31af64 <_ZNK9Character11getPropertyEi+0x748>)
  31aeb4:	5941      	ldr	r1, [r0, r5]
  31aeb6:	2900      	cmp	r1, #0
  31aeb8:	d101      	bne.n	31aebe <_ZNK9Character11getPropertyEi+0x6a2>
  31aeba:	f000 ff87 	bl	31bdcc <_ZNK9Character11getPropertyEi+0x15b0>
  31aebe:	680b      	ldr	r3, [r1, #0]
  31aec0:	a879      	add	r0, sp, #484
  31aec2:	ae73      	add	r6, sp, #460
  31aec4:	6ddb      	ldr	r3, [r3, #92]
  31aec6:	4798      	blx	r3
  31aec8:	6823      	ldr	r3, [r4, #0]
  31aeca:	1c21      	adds	r1, r4, #0
  31aecc:	a876      	add	r0, sp, #472
  31aece:	6ddb      	ldr	r3, [r3, #92]
  31aed0:	4798      	blx	r3
  31aed2:	5961      	ldr	r1, [r4, r5]
  31aed4:	1c30      	adds	r0, r6, #0
  31aed6:	ad70      	add	r5, sp, #448
  31aed8:	680b      	ldr	r3, [r1, #0]
  31aeda:	6ddb      	ldr	r3, [r3, #92]
  31aedc:	4798      	blx	r3
  31aede:	6823      	ldr	r3, [r4, #0]
  31aee0:	1c28      	adds	r0, r5, #0
  31aee2:	1c21      	adds	r1, r4, #0
  31aee4:	6ddb      	ldr	r3, [r3, #92]
  31aee6:	4798      	blx	r3
  31aee8:	9970      	ldr	r1, [sp, #448]
  31aeea:	9873      	ldr	r0, [sp, #460]
  31aeec:	f763 ecda 	blx	27e8a4 <_stack+0x1fe8a4>
  31aef0:	6869      	ldr	r1, [r5, #4]
  31aef2:	1c04      	adds	r4, r0, #0
  31aef4:	6870      	ldr	r0, [r6, #4]
  31aef6:	f763 ecd6 	blx	27e8a4 <_stack+0x1fe8a4>
  31aefa:	68a9      	ldr	r1, [r5, #8]
  31aefc:	1c07      	adds	r7, r0, #0
  31aefe:	68b0      	ldr	r0, [r6, #8]
  31af00:	f763 ecd0 	blx	27e8a4 <_stack+0x1fe8a4>
  31af04:	1c21      	adds	r1, r4, #0
  31af06:	1c05      	adds	r5, r0, #0
  31af08:	1c20      	adds	r0, r4, #0
  31af0a:	f764 e940 	blx	27f18c <_stack+0x1ff18c>
  31af0e:	1c39      	adds	r1, r7, #0
  31af10:	1c04      	adds	r4, r0, #0
  31af12:	1c38      	adds	r0, r7, #0
  31af14:	f764 e93a 	blx	27f18c <_stack+0x1ff18c>
  31af18:	1c01      	adds	r1, r0, #0
  31af1a:	1c20      	adds	r0, r4, #0
  31af1c:	f764 e85e 	blx	27efdc <_stack+0x1fefdc>
  31af20:	1c29      	adds	r1, r5, #0
  31af22:	1c04      	adds	r4, r0, #0
  31af24:	1c28      	adds	r0, r5, #0
  31af26:	f764 e932 	blx	27f18c <_stack+0x1ff18c>
  31af2a:	1c01      	adds	r1, r0, #0
  31af2c:	1c20      	adds	r0, r4, #0
  31af2e:	f764 e856 	blx	27efdc <_stack+0x1fefdc>
  31af32:	f763 ed30 	blx	27e994 <_stack+0x1fe994>
  31af36:	1c06      	adds	r6, r0, #0
  31af38:	e4c0      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31af3a:	f7f1 fe1b 	bl	30cb74 <_ZNK9Character21hasReachedDestinationEv>
  31af3e:	1c06      	adds	r6, r0, #0
  31af40:	e4bc      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31af42:	238a      	movs	r3, #138
  31af44:	00db      	lsls	r3, r3, #3
  31af46:	5cc6      	ldrb	r6, [r0, r3]
  31af48:	e4b8      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31af4a:	46c0      	nop			(mov r8, r8)
  31af4c:	0000042c 	.word	0x0000042c
  31af50:	0000047d 	.word	0x0000047d
  31af54:	0000064c 	.word	0x0000064c
  31af58:	00000584 	.word	0x00000584
  31af5c:	000004ab 	.word	0x000004ab
  31af60:	0000049c 	.word	0x0000049c
  31af64:	000004d4 	.word	0x000004d4
  31af68:	4bf3      	ldr	r3, [pc, #972]	(31b338 <_ZNK9Character11getPropertyEi+0xb1c>)
  31af6a:	2600      	movs	r6, #0
  31af6c:	5cc3      	ldrb	r3, [r0, r3]
  31af6e:	2b00      	cmp	r3, #0
  31af70:	d100      	bne.n	31af74 <_ZNK9Character11getPropertyEi+0x758>
  31af72:	e4a3      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31af74:	f767 fa48 	bl	282408 <_ZN11Application11GetInstanceEv>
  31af78:	4bf0      	ldr	r3, [pc, #960]	(31b33c <_ZNK9Character11getPropertyEi+0xb20>)
  31af7a:	58c3      	ldr	r3, [r0, r3]
  31af7c:	6a18      	ldr	r0, [r3, #32]
  31af7e:	6803      	ldr	r3, [r0, #0]
  31af80:	691b      	ldr	r3, [r3, #16]
  31af82:	4798      	blx	r3
  31af84:	23d4      	movs	r3, #212
  31af86:	00db      	lsls	r3, r3, #3
  31af88:	58e2      	ldr	r2, [r4, r3]
  31af8a:	4bed      	ldr	r3, [pc, #948]	(31b340 <_ZNK9Character11getPropertyEi+0xb24>)
  31af8c:	18d2      	adds	r2, r2, r3
  31af8e:	2300      	movs	r3, #0
  31af90:	4290      	cmp	r0, r2
  31af92:	415e      	adcs	r6, r3
  31af94:	e492      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31af96:	4beb      	ldr	r3, [pc, #940]	(31b344 <_ZNK9Character11getPropertyEi+0xb28>)
  31af98:	58c6      	ldr	r6, [r0, r3]
  31af9a:	01f6      	lsls	r6, r6, #7
  31af9c:	0ff6      	lsrs	r6, r6, #31
  31af9e:	e48d      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31afa0:	238c      	movs	r3, #140
  31afa2:	00db      	lsls	r3, r3, #3
  31afa4:	58c6      	ldr	r6, [r0, r3]
  31afa6:	06b6      	lsls	r6, r6, #26
  31afa8:	0ff6      	lsrs	r6, r6, #31
  31afaa:	e487      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31afac:	238c      	movs	r3, #140
  31afae:	00db      	lsls	r3, r3, #3
  31afb0:	58c6      	ldr	r6, [r0, r3]
  31afb2:	06f6      	lsls	r6, r6, #27
  31afb4:	0ff6      	lsrs	r6, r6, #31
  31afb6:	e481      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31afb8:	6802      	ldr	r2, [r0, #0]
  31afba:	23dc      	movs	r3, #220
  31afbc:	58d3      	ldr	r3, [r2, r3]
  31afbe:	4798      	blx	r3
  31afc0:	1c06      	adds	r6, r0, #0
  31afc2:	e47b      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31afc4:	4de0      	ldr	r5, [pc, #896]	(31b348 <_ZNK9Character11getPropertyEi+0xb2c>)
  31afc6:	2600      	movs	r6, #0
  31afc8:	5943      	ldr	r3, [r0, r5]
  31afca:	2b00      	cmp	r3, #0
  31afcc:	d100      	bne.n	31afd0 <_ZNK9Character11getPropertyEi+0x7b4>
  31afce:	e475      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31afd0:	6803      	ldr	r3, [r0, #0]
  31afd2:	ae34      	add	r6, sp, #208
  31afd4:	1c30      	adds	r0, r6, #0
  31afd6:	1c21      	adds	r1, r4, #0
  31afd8:	6ddb      	ldr	r3, [r3, #92]
  31afda:	4798      	blx	r3
  31afdc:	5961      	ldr	r1, [r4, r5]
  31afde:	ac31      	add	r4, sp, #196
  31afe0:	1c20      	adds	r0, r4, #0
  31afe2:	680b      	ldr	r3, [r1, #0]
  31afe4:	6ddb      	ldr	r3, [r3, #92]
  31afe6:	4798      	blx	r3
  31afe8:	9931      	ldr	r1, [sp, #196]
  31afea:	9834      	ldr	r0, [sp, #208]
  31afec:	f763 ec5a 	blx	27e8a4 <_stack+0x1fe8a4>
  31aff0:	6861      	ldr	r1, [r4, #4]
  31aff2:	1c05      	adds	r5, r0, #0
  31aff4:	6870      	ldr	r0, [r6, #4]
  31aff6:	f763 ec56 	blx	27e8a4 <_stack+0x1fe8a4>
  31affa:	68a1      	ldr	r1, [r4, #8]
  31affc:	1c07      	adds	r7, r0, #0
  31affe:	68b0      	ldr	r0, [r6, #8]
  31b000:	f763 ec50 	blx	27e8a4 <_stack+0x1fe8a4>
  31b004:	1c29      	adds	r1, r5, #0
  31b006:	1c04      	adds	r4, r0, #0
  31b008:	1c28      	adds	r0, r5, #0
  31b00a:	f764 e8c0 	blx	27f18c <_stack+0x1ff18c>
  31b00e:	1c39      	adds	r1, r7, #0
  31b010:	1c05      	adds	r5, r0, #0
  31b012:	1c38      	adds	r0, r7, #0
  31b014:	f764 e8ba 	blx	27f18c <_stack+0x1ff18c>
  31b018:	1c01      	adds	r1, r0, #0
  31b01a:	1c28      	adds	r0, r5, #0
  31b01c:	f763 efde 	blx	27efdc <_stack+0x1fefdc>
  31b020:	1c21      	adds	r1, r4, #0
  31b022:	1c05      	adds	r5, r0, #0
  31b024:	1c20      	adds	r0, r4, #0
  31b026:	f764 e8b2 	blx	27f18c <_stack+0x1ff18c>
  31b02a:	1c01      	adds	r1, r0, #0
  31b02c:	1c28      	adds	r0, r5, #0
  31b02e:	f763 efd6 	blx	27efdc <_stack+0x1fefdc>
  31b032:	49c6      	ldr	r1, [pc, #792]	(31b34c <_ZNK9Character11getPropertyEi+0xb30>)
  31b034:	2600      	movs	r6, #0
  31b036:	f763 eeca 	blx	27edcc <_stack+0x1fedcc>
  31b03a:	2800      	cmp	r0, #0
  31b03c:	d100      	bne.n	31b040 <_ZNK9Character11getPropertyEi+0x824>
  31b03e:	e43d      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b040:	2601      	movs	r6, #1
  31b042:	e43b      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b044:	4dc0      	ldr	r5, [pc, #768]	(31b348 <_ZNK9Character11getPropertyEi+0xb2c>)
  31b046:	2600      	movs	r6, #0
  31b048:	5943      	ldr	r3, [r0, r5]
  31b04a:	2b00      	cmp	r3, #0
  31b04c:	d100      	bne.n	31b050 <_ZNK9Character11getPropertyEi+0x834>
  31b04e:	e435      	b.n	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b050:	6803      	ldr	r3, [r0, #0]
  31b052:	ae3a      	add	r6, sp, #232
  31b054:	1c30      	adds	r0, r6, #0
  31b056:	1c21      	adds	r1, r4, #0
  31b058:	6ddb      	ldr	r3, [r3, #92]
  31b05a:	4798      	blx	r3
  31b05c:	5961      	ldr	r1, [r4, r5]
  31b05e:	ac37      	add	r4, sp, #220
  31b060:	1c20      	adds	r0, r4, #0
  31b062:	680b      	ldr	r3, [r1, #0]
  31b064:	6ddb      	ldr	r3, [r3, #92]
  31b066:	4798      	blx	r3
  31b068:	9937      	ldr	r1, [sp, #220]
  31b06a:	983a      	ldr	r0, [sp, #232]
  31b06c:	f763 ec1a 	blx	27e8a4 <_stack+0x1fe8a4>
  31b070:	6861      	ldr	r1, [r4, #4]
  31b072:	1c05      	adds	r5, r0, #0
  31b074:	6870      	ldr	r0, [r6, #4]
  31b076:	f763 ec16 	blx	27e8a4 <_stack+0x1fe8a4>
  31b07a:	68a1      	ldr	r1, [r4, #8]
  31b07c:	1c07      	adds	r7, r0, #0
  31b07e:	68b0      	ldr	r0, [r6, #8]
  31b080:	f763 ec10 	blx	27e8a4 <_stack+0x1fe8a4>
  31b084:	1c29      	adds	r1, r5, #0
  31b086:	1c04      	adds	r4, r0, #0
  31b088:	1c28      	adds	r0, r5, #0
  31b08a:	f764 e880 	blx	27f18c <_stack+0x1ff18c>
  31b08e:	1c39      	adds	r1, r7, #0
  31b090:	1c05      	adds	r5, r0, #0
  31b092:	1c38      	adds	r0, r7, #0
  31b094:	f764 e87a 	blx	27f18c <_stack+0x1ff18c>
  31b098:	1c01      	adds	r1, r0, #0
  31b09a:	1c28      	adds	r0, r5, #0
  31b09c:	f763 ef9e 	blx	27efdc <_stack+0x1fefdc>
  31b0a0:	1c21      	adds	r1, r4, #0
  31b0a2:	1c05      	adds	r5, r0, #0
  31b0a4:	1c20      	adds	r0, r4, #0
  31b0a6:	f764 e872 	blx	27f18c <_stack+0x1ff18c>
  31b0aa:	1c01      	adds	r1, r0, #0
  31b0ac:	1c28      	adds	r0, r5, #0
  31b0ae:	f763 ef96 	blx	27efdc <_stack+0x1fefdc>
  31b0b2:	49a7      	ldr	r1, [pc, #668]	(31b350 <_ZNK9Character11getPropertyEi+0xb34>)
  31b0b4:	2600      	movs	r6, #0
  31b0b6:	f763 ee8a 	blx	27edcc <_stack+0x1fedcc>
  31b0ba:	2800      	cmp	r0, #0
  31b0bc:	d101      	bne.n	31b0c2 <_ZNK9Character11getPropertyEi+0x8a6>
  31b0be:	f7ff fbfd 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b0c2:	2601      	movs	r6, #1
  31b0c4:	f7ff fbfa 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b0c8:	f7fb fe52 	bl	316d70 <_ZNK9Character14isInMeleeRangeEv>
  31b0cc:	1c06      	adds	r6, r0, #0
  31b0ce:	f7ff fbf5 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b0d2:	23ab      	movs	r3, #171
  31b0d4:	00db      	lsls	r3, r3, #3
  31b0d6:	58c0      	ldr	r0, [r0, r3]
  31b0d8:	2800      	cmp	r0, #0
  31b0da:	d101      	bne.n	31b0e0 <_ZNK9Character11getPropertyEi+0x8c4>
  31b0dc:	f000 fe76 	bl	31bdcc <_ZNK9Character11getPropertyEi+0x15b0>
  31b0e0:	6803      	ldr	r3, [r0, #0]
  31b0e2:	2146      	movs	r1, #70
  31b0e4:	6b5b      	ldr	r3, [r3, #52]
  31b0e6:	4798      	blx	r3
  31b0e8:	1c06      	adds	r6, r0, #0
  31b0ea:	f7ff fbe7 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b0ee:	f767 f98b 	bl	282408 <_ZN11Application11GetInstanceEv>
  31b0f2:	4b92      	ldr	r3, [pc, #584]	(31b33c <_ZNK9Character11getPropertyEi+0xb20>)
  31b0f4:	2600      	movs	r6, #0
  31b0f6:	58c3      	ldr	r3, [r0, r3]
  31b0f8:	6a18      	ldr	r0, [r3, #32]
  31b0fa:	6803      	ldr	r3, [r0, #0]
  31b0fc:	691b      	ldr	r3, [r3, #16]
  31b0fe:	4798      	blx	r3
  31b100:	4b94      	ldr	r3, [pc, #592]	(31b354 <_ZNK9Character11getPropertyEi+0xb38>)
  31b102:	4a95      	ldr	r2, [pc, #596]	(31b358 <_ZNK9Character11getPropertyEi+0xb3c>)
  31b104:	58e3      	ldr	r3, [r4, r3]
  31b106:	189b      	adds	r3, r3, r2
  31b108:	4298      	cmp	r0, r3
  31b10a:	4176      	adcs	r6, r6
  31b10c:	f7ff fbd6 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b110:	4b90      	ldr	r3, [pc, #576]	(31b354 <_ZNK9Character11getPropertyEi+0xb38>)
  31b112:	58c6      	ldr	r6, [r0, r3]
  31b114:	1e73      	subs	r3, r6, #1
  31b116:	419e      	sbcs	r6, r3
  31b118:	f7ff fbd0 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b11c:	2395      	movs	r3, #149
  31b11e:	00db      	lsls	r3, r3, #3
  31b120:	5cc6      	ldrb	r6, [r0, r3]
  31b122:	f7ff fbcb 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b126:	4b8d      	ldr	r3, [pc, #564]	(31b35c <_ZNK9Character11getPropertyEi+0xb40>)
  31b128:	2601      	movs	r6, #1
  31b12a:	5cc3      	ldrb	r3, [r0, r3]
  31b12c:	2b00      	cmp	r3, #0
  31b12e:	d001      	beq.n	31b134 <_ZNK9Character11getPropertyEi+0x918>
  31b130:	f7ff fbc4 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b134:	4b8a      	ldr	r3, [pc, #552]	(31b360 <_ZNK9Character11getPropertyEi+0xb44>)
  31b136:	5cc6      	ldrb	r6, [r0, r3]
  31b138:	f7ff fbc0 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b13c:	f76d fa6e 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  31b140:	6843      	ldr	r3, [r0, #4]
  31b142:	17de      	asrs	r6, r3, #31
  31b144:	1af3      	subs	r3, r6, r3
  31b146:	0fde      	lsrs	r6, r3, #31
  31b148:	f7ff fbb8 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b14c:	4b85      	ldr	r3, [pc, #532]	(31b364 <_ZNK9Character11getPropertyEi+0xb48>)
  31b14e:	5cc3      	ldrb	r3, [r0, r3]
  31b150:	2b00      	cmp	r3, #0
  31b152:	d001      	beq.n	31b158 <_ZNK9Character11getPropertyEi+0x93c>
  31b154:	f000 fe3d 	bl	31bdd2 <_ZNK9Character11getPropertyEi+0x15b6>
  31b158:	238b      	movs	r3, #139
  31b15a:	00db      	lsls	r3, r3, #3
  31b15c:	5cc3      	ldrb	r3, [r0, r3]
  31b15e:	2b00      	cmp	r3, #0
  31b160:	d001      	beq.n	31b166 <_ZNK9Character11getPropertyEi+0x94a>
  31b162:	f000 fe36 	bl	31bdd2 <_ZNK9Character11getPropertyEi+0x15b6>
  31b166:	4b80      	ldr	r3, [pc, #512]	(31b368 <_ZNK9Character11getPropertyEi+0xb4c>)
  31b168:	5cc6      	ldrb	r6, [r0, r3]
  31b16a:	f7ff fba7 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b16e:	4b7f      	ldr	r3, [pc, #508]	(31b36c <_ZNK9Character11getPropertyEi+0xb50>)
  31b170:	5cc6      	ldrb	r6, [r0, r3]
  31b172:	f7ff fba3 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b176:	4b73      	ldr	r3, [pc, #460]	(31b344 <_ZNK9Character11getPropertyEi+0xb28>)
  31b178:	58c6      	ldr	r6, [r0, r3]
  31b17a:	2301      	movs	r3, #1
  31b17c:	401e      	ands	r6, r3
  31b17e:	f7ff fb9d 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b182:	f7f0 ffef 	bl	30c164 <_ZNK9Character13isInDeepWaterEv>
  31b186:	1c06      	adds	r6, r0, #0
  31b188:	f7ff fb98 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b18c:	f7f0 ffda 	bl	30c144 <_ZNK9Character9isInWaterEv>
  31b190:	1c06      	adds	r6, r0, #0
  31b192:	f7ff fb93 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b196:	4b76      	ldr	r3, [pc, #472]	(31b370 <_ZNK9Character11getPropertyEi+0xb54>)
  31b198:	5cc6      	ldrb	r6, [r0, r3]
  31b19a:	f7ff fb8f 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b19e:	4e6a      	ldr	r6, [pc, #424]	(31b348 <_ZNK9Character11getPropertyEi+0xb2c>)
  31b1a0:	5980      	ldr	r0, [r0, r6]
  31b1a2:	2800      	cmp	r0, #0
  31b1a4:	d022      	beq.n	31b1ec <_ZNK9Character11getPropertyEi+0x9d0>
  31b1a6:	f782 fb4b 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  31b1aa:	2800      	cmp	r0, #0
  31b1ac:	d101      	bne.n	31b1b2 <_ZNK9Character11getPropertyEi+0x996>
  31b1ae:	f000 ff5a 	bl	31c066 <_ZNK9Character11getPropertyEi+0x184a>
  31b1b2:	59a3      	ldr	r3, [r4, r6]
  31b1b4:	4a6f      	ldr	r2, [pc, #444]	(31b374 <_ZNK9Character11getPropertyEi+0xb58>)
  31b1b6:	1c18      	adds	r0, r3, #0
  31b1b8:	589a      	ldr	r2, [r3, r2]
  31b1ba:	2a00      	cmp	r2, #0
  31b1bc:	d106      	bne.n	31b1cc <_ZNK9Character11getPropertyEi+0x9b0>
  31b1be:	1c18      	adds	r0, r3, #0
  31b1c0:	f783 f9d2 	bl	29e568 <_ZN17GameObjectManager9isCritterEP11LevelObject>
  31b1c4:	2800      	cmp	r0, #0
  31b1c6:	d011      	beq.n	31b1ec <_ZNK9Character11getPropertyEi+0x9d0>
  31b1c8:	4b5f      	ldr	r3, [pc, #380]	(31b348 <_ZNK9Character11getPropertyEi+0xb2c>)
  31b1ca:	58e0      	ldr	r0, [r4, r3]
  31b1cc:	f7f1 f950 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  31b1d0:	2601      	movs	r6, #1
  31b1d2:	2800      	cmp	r0, #0
  31b1d4:	d101      	bne.n	31b1da <_ZNK9Character11getPropertyEi+0x9be>
  31b1d6:	f7ff fb71 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b1da:	4b67      	ldr	r3, [pc, #412]	(31b378 <_ZNK9Character11getPropertyEi+0xb5c>)
  31b1dc:	58eb      	ldr	r3, [r5, r3]
  31b1de:	6818      	ldr	r0, [r3, #0]
  31b1e0:	f79a fb0a 	bl	2b57f8 <_ZNK11CHudManager11isInWalkHudEv>
  31b1e4:	2800      	cmp	r0, #0
  31b1e6:	d001      	beq.n	31b1ec <_ZNK9Character11getPropertyEi+0x9d0>
  31b1e8:	f000 fde3 	bl	31bdb2 <_ZNK9Character11getPropertyEi+0x1596>
  31b1ec:	2600      	movs	r6, #0
  31b1ee:	f7ff fb65 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b1f2:	4b60      	ldr	r3, [pc, #384]	(31b374 <_ZNK9Character11getPropertyEi+0xb58>)
  31b1f4:	2601      	movs	r6, #1
  31b1f6:	58c3      	ldr	r3, [r0, r3]
  31b1f8:	2b00      	cmp	r3, #0
  31b1fa:	d001      	beq.n	31b200 <_ZNK9Character11getPropertyEi+0x9e4>
  31b1fc:	f7ff fb5e 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b200:	4b5e      	ldr	r3, [pc, #376]	(31b37c <_ZNK9Character11getPropertyEi+0xb60>)
  31b202:	5cc6      	ldrb	r6, [r0, r3]
  31b204:	f7ff fb5a 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b208:	269e      	movs	r6, #158
  31b20a:	00f6      	lsls	r6, r6, #3
  31b20c:	5980      	ldr	r0, [r0, r6]
  31b20e:	2800      	cmp	r0, #0
  31b210:	d101      	bne.n	31b216 <_ZNK9Character11getPropertyEi+0x9fa>
  31b212:	f000 fddb 	bl	31bdcc <_ZNK9Character11getPropertyEi+0x15b0>
  31b216:	f782 faad 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  31b21a:	2800      	cmp	r0, #0
  31b21c:	d101      	bne.n	31b222 <_ZNK9Character11getPropertyEi+0xa06>
  31b21e:	f000 febf 	bl	31bfa0 <_ZNK9Character11getPropertyEi+0x1784>
  31b222:	6823      	ldr	r3, [r4, #0]
  31b224:	ad16      	add	r5, sp, #88
  31b226:	1c28      	adds	r0, r5, #0
  31b228:	1c21      	adds	r1, r4, #0
  31b22a:	6ddb      	ldr	r3, [r3, #92]
  31b22c:	4798      	blx	r3
  31b22e:	59a1      	ldr	r1, [r4, r6]
  31b230:	ae13      	add	r6, sp, #76
  31b232:	1c30      	adds	r0, r6, #0
  31b234:	680b      	ldr	r3, [r1, #0]
  31b236:	6ddb      	ldr	r3, [r3, #92]
  31b238:	4798      	blx	r3
  31b23a:	9913      	ldr	r1, [sp, #76]
  31b23c:	9816      	ldr	r0, [sp, #88]
  31b23e:	f763 eb32 	blx	27e8a4 <_stack+0x1fe8a4>
  31b242:	6871      	ldr	r1, [r6, #4]
  31b244:	1c04      	adds	r4, r0, #0
  31b246:	6868      	ldr	r0, [r5, #4]
  31b248:	f763 eb2c 	blx	27e8a4 <_stack+0x1fe8a4>
  31b24c:	68b1      	ldr	r1, [r6, #8]
  31b24e:	1c07      	adds	r7, r0, #0
  31b250:	68a8      	ldr	r0, [r5, #8]
  31b252:	f763 eb28 	blx	27e8a4 <_stack+0x1fe8a4>
  31b256:	1c21      	adds	r1, r4, #0
  31b258:	1c05      	adds	r5, r0, #0
  31b25a:	1c20      	adds	r0, r4, #0
  31b25c:	f763 ef96 	blx	27f18c <_stack+0x1ff18c>
  31b260:	1c39      	adds	r1, r7, #0
  31b262:	1c04      	adds	r4, r0, #0
  31b264:	1c38      	adds	r0, r7, #0
  31b266:	f763 ef92 	blx	27f18c <_stack+0x1ff18c>
  31b26a:	1c01      	adds	r1, r0, #0
  31b26c:	1c20      	adds	r0, r4, #0
  31b26e:	f763 eeb6 	blx	27efdc <_stack+0x1fefdc>
  31b272:	1c29      	adds	r1, r5, #0
  31b274:	1c04      	adds	r4, r0, #0
  31b276:	1c28      	adds	r0, r5, #0
  31b278:	f763 ef88 	blx	27f18c <_stack+0x1ff18c>
  31b27c:	1c01      	adds	r1, r0, #0
  31b27e:	1c20      	adds	r0, r4, #0
  31b280:	f763 eeac 	blx	27efdc <_stack+0x1fefdc>
  31b284:	493e      	ldr	r1, [pc, #248]	(31b380 <_ZNK9Character11getPropertyEi+0xb64>)
  31b286:	2600      	movs	r6, #0
  31b288:	f763 eda0 	blx	27edcc <_stack+0x1fedcc>
  31b28c:	2800      	cmp	r0, #0
  31b28e:	d101      	bne.n	31b294 <_ZNK9Character11getPropertyEi+0xa78>
  31b290:	f7ff fb14 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b294:	2601      	movs	r6, #1
  31b296:	f7ff fb11 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b29a:	269e      	movs	r6, #158
  31b29c:	00f6      	lsls	r6, r6, #3
  31b29e:	5980      	ldr	r0, [r0, r6]
  31b2a0:	2800      	cmp	r0, #0
  31b2a2:	d101      	bne.n	31b2a8 <_ZNK9Character11getPropertyEi+0xa8c>
  31b2a4:	f000 fd92 	bl	31bdcc <_ZNK9Character11getPropertyEi+0x15b0>
  31b2a8:	f782 fa64 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  31b2ac:	2800      	cmp	r0, #0
  31b2ae:	d101      	bne.n	31b2b4 <_ZNK9Character11getPropertyEi+0xa98>
  31b2b0:	f000 fe30 	bl	31bf14 <_ZNK9Character11getPropertyEi+0x16f8>
  31b2b4:	6823      	ldr	r3, [r4, #0]
  31b2b6:	ad22      	add	r5, sp, #136
  31b2b8:	1c28      	adds	r0, r5, #0
  31b2ba:	1c21      	adds	r1, r4, #0
  31b2bc:	6ddb      	ldr	r3, [r3, #92]
  31b2be:	4798      	blx	r3
  31b2c0:	59a1      	ldr	r1, [r4, r6]
  31b2c2:	ae1f      	add	r6, sp, #124
  31b2c4:	1c30      	adds	r0, r6, #0
  31b2c6:	680b      	ldr	r3, [r1, #0]
  31b2c8:	6ddb      	ldr	r3, [r3, #92]
  31b2ca:	4798      	blx	r3
  31b2cc:	991f      	ldr	r1, [sp, #124]
  31b2ce:	9822      	ldr	r0, [sp, #136]
  31b2d0:	f763 eae8 	blx	27e8a4 <_stack+0x1fe8a4>
  31b2d4:	6871      	ldr	r1, [r6, #4]
  31b2d6:	1c04      	adds	r4, r0, #0
  31b2d8:	6868      	ldr	r0, [r5, #4]
  31b2da:	f763 eae4 	blx	27e8a4 <_stack+0x1fe8a4>
  31b2de:	68b1      	ldr	r1, [r6, #8]
  31b2e0:	1c07      	adds	r7, r0, #0
  31b2e2:	68a8      	ldr	r0, [r5, #8]
  31b2e4:	f763 eade 	blx	27e8a4 <_stack+0x1fe8a4>
  31b2e8:	1c21      	adds	r1, r4, #0
  31b2ea:	1c05      	adds	r5, r0, #0
  31b2ec:	1c20      	adds	r0, r4, #0
  31b2ee:	f763 ef4e 	blx	27f18c <_stack+0x1ff18c>
  31b2f2:	1c39      	adds	r1, r7, #0
  31b2f4:	1c04      	adds	r4, r0, #0
  31b2f6:	1c38      	adds	r0, r7, #0
  31b2f8:	f763 ef48 	blx	27f18c <_stack+0x1ff18c>
  31b2fc:	1c01      	adds	r1, r0, #0
  31b2fe:	1c20      	adds	r0, r4, #0
  31b300:	f763 ee6c 	blx	27efdc <_stack+0x1fefdc>
  31b304:	1c29      	adds	r1, r5, #0
  31b306:	1c04      	adds	r4, r0, #0
  31b308:	1c28      	adds	r0, r5, #0
  31b30a:	f763 ef40 	blx	27f18c <_stack+0x1ff18c>
  31b30e:	1c01      	adds	r1, r0, #0
  31b310:	1c20      	adds	r0, r4, #0
  31b312:	f763 ee64 	blx	27efdc <_stack+0x1fefdc>
  31b316:	491a      	ldr	r1, [pc, #104]	(31b380 <_ZNK9Character11getPropertyEi+0xb64>)
  31b318:	2600      	movs	r6, #0
  31b31a:	f763 ea8e 	blx	27e838 <_stack+0x1fe838>
  31b31e:	2800      	cmp	r0, #0
  31b320:	d101      	bne.n	31b326 <_ZNK9Character11getPropertyEi+0xb0a>
  31b322:	f7ff facb 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b326:	2601      	movs	r6, #1
  31b328:	f7ff fac8 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b32c:	4b05      	ldr	r3, [pc, #20]	(31b344 <_ZNK9Character11getPropertyEi+0xb28>)
  31b32e:	58c6      	ldr	r6, [r0, r3]
  31b330:	0076      	lsls	r6, r6, #1
  31b332:	0ff6      	lsrs	r6, r6, #31
  31b334:	f7ff fac2 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b338:	0000045f 	.word	0x0000045f
  31b33c:	000179bc 	.word	0x000179bc
  31b340:	00002710 	.word	0x00002710
  31b344:	00000584 	.word	0x00000584
  31b348:	0000064c 	.word	0x0000064c
  31b34c:	47fd2000 	.word	0x47fd2000
  31b350:	47d4b200 	.word	0x47d4b200
  31b354:	00000684 	.word	0x00000684
  31b358:	000005dc 	.word	0x000005dc
  31b35c:	00000675 	.word	0x00000675
  31b360:	00000676 	.word	0x00000676
  31b364:	00000457 	.word	0x00000457
  31b368:	00000459 	.word	0x00000459
  31b36c:	00000455 	.word	0x00000455
  31b370:	000006e4 	.word	0x000006e4
  31b374:	000005ac 	.word	0x000005ac
  31b378:	000034a4 	.word	0x000034a4
  31b37c:	000005a9 	.word	0x000005a9
  31b380:	4983d600 	.word	0x4983d600
  31b384:	6802      	ldr	r2, [r0, #0]
  31b386:	23b8      	movs	r3, #184
  31b388:	005b      	lsls	r3, r3, #1
  31b38a:	58d3      	ldr	r3, [r2, r3]
  31b38c:	4798      	blx	r3
  31b38e:	1c06      	adds	r6, r0, #0
  31b390:	f7ff fa94 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b394:	6803      	ldr	r3, [r0, #0]
  31b396:	259e      	movs	r5, #158
  31b398:	006d      	lsls	r5, r5, #1
  31b39a:	595b      	ldr	r3, [r3, r5]
  31b39c:	4798      	blx	r3
  31b39e:	2600      	movs	r6, #0
  31b3a0:	2800      	cmp	r0, #0
  31b3a2:	d101      	bne.n	31b3a8 <_ZNK9Character11getPropertyEi+0xb8c>
  31b3a4:	f7ff fa8a 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b3a8:	6823      	ldr	r3, [r4, #0]
  31b3aa:	1c20      	adds	r0, r4, #0
  31b3ac:	595b      	ldr	r3, [r3, r5]
  31b3ae:	4798      	blx	r3
  31b3b0:	f7aa f91e 	bl	2c55f0 <_ZNK6Weapon7isMeleeEv>
  31b3b4:	1c06      	adds	r6, r0, #0
  31b3b6:	f7ff fa81 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b3ba:	4bf6      	ldr	r3, [pc, #984]	(31b794 <_ZNK9Character11getPropertyEi+0xf78>)
  31b3bc:	58c6      	ldr	r6, [r0, r3]
  31b3be:	f7ff fa7d 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b3c2:	f763 ef02 	blx	27f1c8 <_stack+0x1ff1c8>
  31b3c6:	21fa      	movs	r1, #250
  31b3c8:	0089      	lsls	r1, r1, #2
  31b3ca:	f763 ecb2 	blx	27ed30 <_stack+0x1fed30>
  31b3ce:	1c4e      	adds	r6, r1, #1
  31b3d0:	f7ff fa74 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b3d4:	23b2      	movs	r3, #178
  31b3d6:	00db      	lsls	r3, r3, #3
  31b3d8:	58c6      	ldr	r6, [r0, r3]
  31b3da:	f7ff fa6f 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b3de:	4bee      	ldr	r3, [pc, #952]	(31b798 <_ZNK9Character11getPropertyEi+0xf7c>)
  31b3e0:	58c6      	ldr	r6, [r0, r3]
  31b3e2:	f7ff fa6b 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b3e6:	f7f2 facb 	bl	30d980 <_ZNK9Character16isThrowingDriverEv>
  31b3ea:	1c20      	adds	r0, r4, #0
  31b3ec:	f7f2 fac8 	bl	30d980 <_ZNK9Character16isThrowingDriverEv>
  31b3f0:	1c06      	adds	r6, r0, #0
  31b3f2:	f7ff fa63 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b3f6:	342c      	adds	r4, #44
  31b3f8:	1c20      	adds	r0, r4, #0
  31b3fa:	f019 fbe5 	bl	334bc8 <_ZNK17CharacterAnimator20isMainAnimationEndedEv>
  31b3fe:	1c20      	adds	r0, r4, #0
  31b400:	f019 fbe2 	bl	334bc8 <_ZNK17CharacterAnimator20isMainAnimationEndedEv>
  31b404:	1c06      	adds	r6, r0, #0
  31b406:	f7ff fa59 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b40a:	23ce      	movs	r3, #206
  31b40c:	00db      	lsls	r3, r3, #3
  31b40e:	58c6      	ldr	r6, [r0, r3]
  31b410:	f7ff fa54 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b414:	6803      	ldr	r3, [r0, #0]
  31b416:	2586      	movs	r5, #134
  31b418:	006d      	lsls	r5, r5, #1
  31b41a:	595b      	ldr	r3, [r3, r5]
  31b41c:	4798      	blx	r3
  31b41e:	2600      	movs	r6, #0
  31b420:	2800      	cmp	r0, #0
  31b422:	d101      	bne.n	31b428 <_ZNK9Character11getPropertyEi+0xc0c>
  31b424:	f7ff fa4a 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b428:	6823      	ldr	r3, [r4, #0]
  31b42a:	1c20      	adds	r0, r4, #0
  31b42c:	595b      	ldr	r3, [r3, r5]
  31b42e:	4798      	blx	r3
  31b430:	f783 f874 	bl	29e51c <_ZN17GameObjectManager6isBoatEP11LevelObject>
  31b434:	1c06      	adds	r6, r0, #0
  31b436:	f7ff fa41 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b43a:	f773 f989 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  31b43e:	2301      	movs	r3, #1
  31b440:	1c06      	adds	r6, r0, #0
  31b442:	405e      	eors	r6, r3
  31b444:	0636      	lsls	r6, r6, #24
  31b446:	0e36      	lsrs	r6, r6, #24
  31b448:	f7ff fa38 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b44c:	4bd3      	ldr	r3, [pc, #844]	(31b79c <_ZNK9Character11getPropertyEi+0xf80>)
  31b44e:	5cc6      	ldrb	r6, [r0, r3]
  31b450:	f7ff fa34 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b454:	2397      	movs	r3, #151
  31b456:	00db      	lsls	r3, r3, #3
  31b458:	58c6      	ldr	r6, [r0, r3]
  31b45a:	1e73      	subs	r3, r6, #1
  31b45c:	419e      	sbcs	r6, r3
  31b45e:	f7ff fa2d 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b462:	4bcf      	ldr	r3, [pc, #828]	(31b7a0 <_ZNK9Character11getPropertyEi+0xf84>)
  31b464:	5cc6      	ldrb	r6, [r0, r3]
  31b466:	f7ff fa29 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b46a:	23af      	movs	r3, #175
  31b46c:	00db      	lsls	r3, r3, #3
  31b46e:	58c6      	ldr	r6, [r0, r3]
  31b470:	f7ff fa24 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b474:	23af      	movs	r3, #175
  31b476:	00db      	lsls	r3, r3, #3
  31b478:	58c3      	ldr	r3, [r0, r3]
  31b47a:	17de      	asrs	r6, r3, #31
  31b47c:	1af3      	subs	r3, r6, r3
  31b47e:	0fde      	lsrs	r6, r3, #31
  31b480:	f7ff fa1c 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b484:	4dc7      	ldr	r5, [pc, #796]	(31b7a4 <_ZNK9Character11getPropertyEi+0xf88>)
  31b486:	2600      	movs	r6, #0
  31b488:	5943      	ldr	r3, [r0, r5]
  31b48a:	2b00      	cmp	r3, #0
  31b48c:	d101      	bne.n	31b492 <_ZNK9Character11getPropertyEi+0xc76>
  31b48e:	f7ff fa15 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b492:	6803      	ldr	r3, [r0, #0]
  31b494:	ae61      	add	r6, sp, #388
  31b496:	1c30      	adds	r0, r6, #0
  31b498:	1c21      	adds	r1, r4, #0
  31b49a:	6ddb      	ldr	r3, [r3, #92]
  31b49c:	4798      	blx	r3
  31b49e:	5961      	ldr	r1, [r4, r5]
  31b4a0:	ad5e      	add	r5, sp, #376
  31b4a2:	1c28      	adds	r0, r5, #0
  31b4a4:	680b      	ldr	r3, [r1, #0]
  31b4a6:	6ddb      	ldr	r3, [r3, #92]
  31b4a8:	4798      	blx	r3
  31b4aa:	995e      	ldr	r1, [sp, #376]
  31b4ac:	9861      	ldr	r0, [sp, #388]
  31b4ae:	f763 e9fa 	blx	27e8a4 <_stack+0x1fe8a4>
  31b4b2:	6869      	ldr	r1, [r5, #4]
  31b4b4:	4680      	mov	r8, r0
  31b4b6:	6870      	ldr	r0, [r6, #4]
  31b4b8:	f763 e9f4 	blx	27e8a4 <_stack+0x1fe8a4>
  31b4bc:	68a9      	ldr	r1, [r5, #8]
  31b4be:	4682      	mov	sl, r0
  31b4c0:	68b0      	ldr	r0, [r6, #8]
  31b4c2:	f763 e9f0 	blx	27e8a4 <_stack+0x1fe8a4>
  31b4c6:	6823      	ldr	r3, [r4, #0]
  31b4c8:	259e      	movs	r5, #158
  31b4ca:	006d      	lsls	r5, r5, #1
  31b4cc:	595b      	ldr	r3, [r3, r5]
  31b4ce:	1c07      	adds	r7, r0, #0
  31b4d0:	4eb5      	ldr	r6, [pc, #724]	(31b7a8 <_ZNK9Character11getPropertyEi+0xf8c>)
  31b4d2:	1c20      	adds	r0, r4, #0
  31b4d4:	4798      	blx	r3
  31b4d6:	f7aa f82f 	bl	2c5538 <_ZNK6Weapon8getRangeEv>
  31b4da:	f763 ec5a 	blx	27ed90 <_stack+0x1fed90>
  31b4de:	59a1      	ldr	r1, [r4, r6]
  31b4e0:	f763 ee54 	blx	27f18c <_stack+0x1ff18c>
  31b4e4:	6823      	ldr	r3, [r4, #0]
  31b4e6:	4681      	mov	r9, r0
  31b4e8:	1c20      	adds	r0, r4, #0
  31b4ea:	595b      	ldr	r3, [r3, r5]
  31b4ec:	4798      	blx	r3
  31b4ee:	f7aa f823 	bl	2c5538 <_ZNK6Weapon8getRangeEv>
  31b4f2:	f763 ec4e 	blx	27ed90 <_stack+0x1fed90>
  31b4f6:	59a1      	ldr	r1, [r4, r6]
  31b4f8:	f763 ee48 	blx	27f18c <_stack+0x1ff18c>
  31b4fc:	1c01      	adds	r1, r0, #0
  31b4fe:	4648      	mov	r0, r9
  31b500:	f763 ee44 	blx	27f18c <_stack+0x1ff18c>
  31b504:	4641      	mov	r1, r8
  31b506:	1c06      	adds	r6, r0, #0
  31b508:	4640      	mov	r0, r8
  31b50a:	f763 ee40 	blx	27f18c <_stack+0x1ff18c>
  31b50e:	4651      	mov	r1, sl
  31b510:	1c04      	adds	r4, r0, #0
  31b512:	4650      	mov	r0, sl
  31b514:	f763 ee3a 	blx	27f18c <_stack+0x1ff18c>
  31b518:	1c01      	adds	r1, r0, #0
  31b51a:	1c20      	adds	r0, r4, #0
  31b51c:	f763 ed5e 	blx	27efdc <_stack+0x1fefdc>
  31b520:	1c39      	adds	r1, r7, #0
  31b522:	1c04      	adds	r4, r0, #0
  31b524:	1c38      	adds	r0, r7, #0
  31b526:	f763 ee32 	blx	27f18c <_stack+0x1ff18c>
  31b52a:	1c01      	adds	r1, r0, #0
  31b52c:	1c20      	adds	r0, r4, #0
  31b52e:	f763 ed56 	blx	27efdc <_stack+0x1fefdc>
  31b532:	1c01      	adds	r1, r0, #0
  31b534:	1c30      	adds	r0, r6, #0
  31b536:	2500      	movs	r5, #0
  31b538:	f763 eb52 	blx	27ebe0 <_stack+0x1febe0>
  31b53c:	2800      	cmp	r0, #0
  31b53e:	d000      	beq.n	31b542 <_ZNK9Character11getPropertyEi+0xd26>
  31b540:	2501      	movs	r5, #1
  31b542:	1c2e      	adds	r6, r5, #0
  31b544:	f7ff f9ba 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b548:	4d96      	ldr	r5, [pc, #600]	(31b7a4 <_ZNK9Character11getPropertyEi+0xf88>)
  31b54a:	5943      	ldr	r3, [r0, r5]
  31b54c:	2b00      	cmp	r3, #0
  31b54e:	d101      	bne.n	31b554 <_ZNK9Character11getPropertyEi+0xd38>
  31b550:	f000 fc3c 	bl	31bdcc <_ZNK9Character11getPropertyEi+0x15b0>
  31b554:	6803      	ldr	r3, [r0, #0]
  31b556:	ae67      	add	r6, sp, #412
  31b558:	1c30      	adds	r0, r6, #0
  31b55a:	6ddb      	ldr	r3, [r3, #92]
  31b55c:	1c21      	adds	r1, r4, #0
  31b55e:	4798      	blx	r3
  31b560:	5961      	ldr	r1, [r4, r5]
  31b562:	ad64      	add	r5, sp, #400
  31b564:	1c28      	adds	r0, r5, #0
  31b566:	680b      	ldr	r3, [r1, #0]
  31b568:	6ddb      	ldr	r3, [r3, #92]
  31b56a:	4798      	blx	r3
  31b56c:	9964      	ldr	r1, [sp, #400]
  31b56e:	9867      	ldr	r0, [sp, #412]
  31b570:	f763 e998 	blx	27e8a4 <_stack+0x1fe8a4>
  31b574:	6869      	ldr	r1, [r5, #4]
  31b576:	1c07      	adds	r7, r0, #0
  31b578:	6870      	ldr	r0, [r6, #4]
  31b57a:	f763 e994 	blx	27e8a4 <_stack+0x1fe8a4>
  31b57e:	68a9      	ldr	r1, [r5, #8]
  31b580:	4680      	mov	r8, r0
  31b582:	68b0      	ldr	r0, [r6, #8]
  31b584:	f763 e98e 	blx	27e8a4 <_stack+0x1fe8a4>
  31b588:	1c39      	adds	r1, r7, #0
  31b58a:	1c05      	adds	r5, r0, #0
  31b58c:	1c38      	adds	r0, r7, #0
  31b58e:	f763 edfe 	blx	27f18c <_stack+0x1ff18c>
  31b592:	4641      	mov	r1, r8
  31b594:	1c06      	adds	r6, r0, #0
  31b596:	4640      	mov	r0, r8
  31b598:	f763 edf8 	blx	27f18c <_stack+0x1ff18c>
  31b59c:	1c01      	adds	r1, r0, #0
  31b59e:	1c30      	adds	r0, r6, #0
  31b5a0:	f763 ed1c 	blx	27efdc <_stack+0x1fefdc>
  31b5a4:	1c29      	adds	r1, r5, #0
  31b5a6:	1c06      	adds	r6, r0, #0
  31b5a8:	1c28      	adds	r0, r5, #0
  31b5aa:	f763 edf0 	blx	27f18c <_stack+0x1ff18c>
  31b5ae:	1c01      	adds	r1, r0, #0
  31b5b0:	1c30      	adds	r0, r6, #0
  31b5b2:	f763 ed14 	blx	27efdc <_stack+0x1fefdc>
  31b5b6:	23db      	movs	r3, #219
  31b5b8:	00db      	lsls	r3, r3, #3
  31b5ba:	1c05      	adds	r5, r0, #0
  31b5bc:	58e0      	ldr	r0, [r4, r3]
  31b5be:	2800      	cmp	r0, #0
  31b5c0:	dc01      	bgt.n	31b5c6 <_ZNK9Character11getPropertyEi+0xdaa>
  31b5c2:	f000 fd67 	bl	31c094 <_ZNK9Character11getPropertyEi+0x1878>
  31b5c6:	1c03      	adds	r3, r0, #0
  31b5c8:	4358      	muls	r0, r3
  31b5ca:	f763 ebe2 	blx	27ed90 <_stack+0x1fed90>
  31b5ce:	1c29      	adds	r1, r5, #0
  31b5d0:	2600      	movs	r6, #0
  31b5d2:	f763 e932 	blx	27e838 <_stack+0x1fe838>
  31b5d6:	2800      	cmp	r0, #0
  31b5d8:	d101      	bne.n	31b5de <_ZNK9Character11getPropertyEi+0xdc2>
  31b5da:	f7ff f96f 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b5de:	2601      	movs	r6, #1
  31b5e0:	f7ff f96c 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b5e4:	239e      	movs	r3, #158
  31b5e6:	00db      	lsls	r3, r3, #3
  31b5e8:	58c6      	ldr	r6, [r0, r3]
  31b5ea:	1e73      	subs	r3, r6, #1
  31b5ec:	419e      	sbcs	r6, r3
  31b5ee:	f7ff f965 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b5f2:	6802      	ldr	r2, [r0, #0]
  31b5f4:	239e      	movs	r3, #158
  31b5f6:	005b      	lsls	r3, r3, #1
  31b5f8:	58d3      	ldr	r3, [r2, r3]
  31b5fa:	4798      	blx	r3
  31b5fc:	6822      	ldr	r2, [r4, #0]
  31b5fe:	23a0      	movs	r3, #160
  31b600:	005b      	lsls	r3, r3, #1
  31b602:	1c05      	adds	r5, r0, #0
  31b604:	58d3      	ldr	r3, [r2, r3]
  31b606:	1c20      	adds	r0, r4, #0
  31b608:	4798      	blx	r3
  31b60a:	1c01      	adds	r1, r0, #0
  31b60c:	1c28      	adds	r0, r5, #0
  31b60e:	f7aa fa19 	bl	2c5a44 <_ZNK6Weapon7hasAmmoEP11WeaponInfos>
  31b612:	1c06      	adds	r6, r0, #0
  31b614:	f7ff f952 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b618:	6803      	ldr	r3, [r0, #0]
  31b61a:	259e      	movs	r5, #158
  31b61c:	006d      	lsls	r5, r5, #1
  31b61e:	595b      	ldr	r3, [r3, r5]
  31b620:	4798      	blx	r3
  31b622:	2800      	cmp	r0, #0
  31b624:	d101      	bne.n	31b62a <_ZNK9Character11getPropertyEi+0xe0e>
  31b626:	f000 fc36 	bl	31be96 <_ZNK9Character11getPropertyEi+0x167a>
  31b62a:	6823      	ldr	r3, [r4, #0]
  31b62c:	1c20      	adds	r0, r4, #0
  31b62e:	595b      	ldr	r3, [r3, r5]
  31b630:	4798      	blx	r3
  31b632:	f7a9 ffad 	bl	2c5590 <_ZNK6Weapon5isGunEv>
  31b636:	2800      	cmp	r0, #0
  31b638:	d109      	bne.n	31b64e <_ZNK9Character11getPropertyEi+0xe32>
  31b63a:	6823      	ldr	r3, [r4, #0]
  31b63c:	1c20      	adds	r0, r4, #0
  31b63e:	595b      	ldr	r3, [r3, r5]
  31b640:	4798      	blx	r3
  31b642:	f7a9 ffcd 	bl	2c55e0 <_ZNK6Weapon12isProjectileEv>
  31b646:	2800      	cmp	r0, #0
  31b648:	d101      	bne.n	31b64e <_ZNK9Character11getPropertyEi+0xe32>
  31b64a:	f000 fc24 	bl	31be96 <_ZNK9Character11getPropertyEi+0x167a>
  31b64e:	6822      	ldr	r2, [r4, #0]
  31b650:	239e      	movs	r3, #158
  31b652:	005b      	lsls	r3, r3, #1
  31b654:	58d3      	ldr	r3, [r2, r3]
  31b656:	1c20      	adds	r0, r4, #0
  31b658:	4798      	blx	r3
  31b65a:	f7a9 ff6b 	bl	2c5534 <_ZNK6Weapon7getClipEv>
  31b65e:	4246      	negs	r6, r0
  31b660:	4146      	adcs	r6, r0
  31b662:	f7ff f92b 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b666:	6803      	ldr	r3, [r0, #0]
  31b668:	259e      	movs	r5, #158
  31b66a:	006d      	lsls	r5, r5, #1
  31b66c:	595b      	ldr	r3, [r3, r5]
  31b66e:	4798      	blx	r3
  31b670:	2800      	cmp	r0, #0
  31b672:	d013      	beq.n	31b69c <_ZNK9Character11getPropertyEi+0xe80>
  31b674:	6823      	ldr	r3, [r4, #0]
  31b676:	1c20      	adds	r0, r4, #0
  31b678:	2601      	movs	r6, #1
  31b67a:	595b      	ldr	r3, [r3, r5]
  31b67c:	4798      	blx	r3
  31b67e:	f7a9 ff51 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  31b682:	2801      	cmp	r0, #1
  31b684:	d101      	bne.n	31b68a <_ZNK9Character11getPropertyEi+0xe6e>
  31b686:	f7ff f919 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b68a:	6823      	ldr	r3, [r4, #0]
  31b68c:	1c20      	adds	r0, r4, #0
  31b68e:	595b      	ldr	r3, [r3, r5]
  31b690:	4798      	blx	r3
  31b692:	f7a9 ffad 	bl	2c55f0 <_ZNK6Weapon7isMeleeEv>
  31b696:	2800      	cmp	r0, #0
  31b698:	d000      	beq.n	31b69c <_ZNK9Character11getPropertyEi+0xe80>
  31b69a:	e37b      	b.n	31bd94 <_ZNK9Character11getPropertyEi+0x1578>
  31b69c:	2600      	movs	r6, #0
  31b69e:	f7ff f90d 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b6a2:	6803      	ldr	r3, [r0, #0]
  31b6a4:	259e      	movs	r5, #158
  31b6a6:	006d      	lsls	r5, r5, #1
  31b6a8:	595b      	ldr	r3, [r3, r5]
  31b6aa:	4798      	blx	r3
  31b6ac:	2800      	cmp	r0, #0
  31b6ae:	d008      	beq.n	31b6c2 <_ZNK9Character11getPropertyEi+0xea6>
  31b6b0:	6823      	ldr	r3, [r4, #0]
  31b6b2:	1c20      	adds	r0, r4, #0
  31b6b4:	595b      	ldr	r3, [r3, r5]
  31b6b6:	4798      	blx	r3
  31b6b8:	f7a9 ff6a 	bl	2c5590 <_ZNK6Weapon5isGunEv>
  31b6bc:	2800      	cmp	r0, #0
  31b6be:	d000      	beq.n	31b6c2 <_ZNK9Character11getPropertyEi+0xea6>
  31b6c0:	e31a      	b.n	31bcf8 <_ZNK9Character11getPropertyEi+0x14dc>
  31b6c2:	2600      	movs	r6, #0
  31b6c4:	f7ff f8fa 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b6c8:	4b38      	ldr	r3, [pc, #224]	(31b7ac <_ZNK9Character11getPropertyEi+0xf90>)
  31b6ca:	5cc6      	ldrb	r6, [r0, r3]
  31b6cc:	2301      	movs	r3, #1
  31b6ce:	405e      	eors	r6, r3
  31b6d0:	0636      	lsls	r6, r6, #24
  31b6d2:	0e36      	lsrs	r6, r6, #24
  31b6d4:	f7ff f8f2 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b6d8:	6803      	ldr	r3, [r0, #0]
  31b6da:	259e      	movs	r5, #158
  31b6dc:	006d      	lsls	r5, r5, #1
  31b6de:	595b      	ldr	r3, [r3, r5]
  31b6e0:	4798      	blx	r3
  31b6e2:	2800      	cmp	r0, #0
  31b6e4:	d100      	bne.n	31b6e8 <_ZNK9Character11getPropertyEi+0xecc>
  31b6e6:	e377      	b.n	31bdd8 <_ZNK9Character11getPropertyEi+0x15bc>
  31b6e8:	6823      	ldr	r3, [r4, #0]
  31b6ea:	1c20      	adds	r0, r4, #0
  31b6ec:	595b      	ldr	r3, [r3, r5]
  31b6ee:	4798      	blx	r3
  31b6f0:	f7a9 ff6a 	bl	2c55c8 <_ZNK6Weapon11isAutomaticEv>
  31b6f4:	2800      	cmp	r0, #0
  31b6f6:	d101      	bne.n	31b6fc <_ZNK9Character11getPropertyEi+0xee0>
  31b6f8:	f000 fc94 	bl	31c024 <_ZNK9Character11getPropertyEi+0x1808>
  31b6fc:	1c20      	adds	r0, r4, #0
  31b6fe:	f7fa fef1 	bl	3164e4 <_ZNK9Character8canBurstEv>
  31b702:	1c06      	adds	r6, r0, #0
  31b704:	f7ff f8da 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b708:	259e      	movs	r5, #158
  31b70a:	00ed      	lsls	r5, r5, #3
  31b70c:	5940      	ldr	r0, [r0, r5]
  31b70e:	2800      	cmp	r0, #0
  31b710:	d004      	beq.n	31b71c <_ZNK9Character11getPropertyEi+0xf00>
  31b712:	f782 f895 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  31b716:	2800      	cmp	r0, #0
  31b718:	d000      	beq.n	31b71c <_ZNK9Character11getPropertyEi+0xf00>
  31b71a:	e2d8      	b.n	31bcce <_ZNK9Character11getPropertyEi+0x14b2>
  31b71c:	2600      	movs	r6, #0
  31b71e:	f7ff f8cd 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b722:	4b23      	ldr	r3, [pc, #140]	(31b7b0 <_ZNK9Character11getPropertyEi+0xf94>)
  31b724:	5cc6      	ldrb	r6, [r0, r3]
  31b726:	f7ff f8c9 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b72a:	4b22      	ldr	r3, [pc, #136]	(31b7b4 <_ZNK9Character11getPropertyEi+0xf98>)
  31b72c:	5cc6      	ldrb	r6, [r0, r3]
  31b72e:	f7ff f8c5 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b732:	23db      	movs	r3, #219
  31b734:	00db      	lsls	r3, r3, #3
  31b736:	58c3      	ldr	r3, [r0, r3]
  31b738:	17de      	asrs	r6, r3, #31
  31b73a:	1af3      	subs	r3, r6, r3
  31b73c:	0fde      	lsrs	r6, r3, #31
  31b73e:	f7ff f8bd 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b742:	4b1d      	ldr	r3, [pc, #116]	(31b7b8 <_ZNK9Character11getPropertyEi+0xf9c>)
  31b744:	58c6      	ldr	r6, [r0, r3]
  31b746:	3601      	adds	r6, #1
  31b748:	1e73      	subs	r3, r6, #1
  31b74a:	419e      	sbcs	r6, r3
  31b74c:	f7ff f8b6 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b750:	23b6      	movs	r3, #182
  31b752:	00db      	lsls	r3, r3, #3
  31b754:	58c6      	ldr	r6, [r0, r3]
  31b756:	1e73      	subs	r3, r6, #1
  31b758:	419e      	sbcs	r6, r3
  31b75a:	f7ff f8af 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b75e:	4b17      	ldr	r3, [pc, #92]	(31b7bc <_ZNK9Character11getPropertyEi+0xfa0>)
  31b760:	5cc6      	ldrb	r6, [r0, r3]
  31b762:	f7ff f8ab 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b766:	23ab      	movs	r3, #171
  31b768:	00db      	lsls	r3, r3, #3
  31b76a:	58c0      	ldr	r0, [r0, r3]
  31b76c:	2600      	movs	r6, #0
  31b76e:	2800      	cmp	r0, #0
  31b770:	d101      	bne.n	31b776 <_ZNK9Character11getPropertyEi+0xf5a>
  31b772:	f7ff f8a3 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b776:	6803      	ldr	r3, [r0, #0]
  31b778:	2195      	movs	r1, #149
  31b77a:	6b5b      	ldr	r3, [r3, #52]
  31b77c:	4798      	blx	r3
  31b77e:	1c06      	adds	r6, r0, #0
  31b780:	1e73      	subs	r3, r6, #1
  31b782:	419e      	sbcs	r6, r3
  31b784:	f7ff f89a 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b788:	23b5      	movs	r3, #181
  31b78a:	00db      	lsls	r3, r3, #3
  31b78c:	5cc6      	ldrb	r6, [r0, r3]
  31b78e:	f7ff f895 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b792:	46c0      	nop			(mov r8, r8)
  31b794:	00000594 	.word	0x00000594
  31b798:	0000058c 	.word	0x0000058c
  31b79c:	00000452 	.word	0x00000452
  31b7a0:	00000451 	.word	0x00000451
  31b7a4:	0000064c 	.word	0x0000064c
  31b7a8:	000006d4 	.word	0x000006d4
  31b7ac:	00000677 	.word	0x00000677
  31b7b0:	000004a2 	.word	0x000004a2
  31b7b4:	000004a1 	.word	0x000004a1
  31b7b8:	0000043c 	.word	0x0000043c
  31b7bc:	000005a6 	.word	0x000005a6
  31b7c0:	4bfa      	ldr	r3, [pc, #1000]	(31bbac <_ZNK9Character11getPropertyEi+0x1390>)
  31b7c2:	5cc6      	ldrb	r6, [r0, r3]
  31b7c4:	f7ff f87a 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b7c8:	6803      	ldr	r3, [r0, #0]
  31b7ca:	ad55      	add	r5, sp, #340
  31b7cc:	1c28      	adds	r0, r5, #0
  31b7ce:	1c21      	adds	r1, r4, #0
  31b7d0:	6ddb      	ldr	r3, [r3, #92]
  31b7d2:	4798      	blx	r3
  31b7d4:	4bf6      	ldr	r3, [pc, #984]	(31bbb0 <_ZNK9Character11getPropertyEi+0x1394>)
  31b7d6:	ae52      	add	r6, sp, #328
  31b7d8:	1c30      	adds	r0, r6, #0
  31b7da:	58e1      	ldr	r1, [r4, r3]
  31b7dc:	680b      	ldr	r3, [r1, #0]
  31b7de:	6ddb      	ldr	r3, [r3, #92]
  31b7e0:	4798      	blx	r3
  31b7e2:	9952      	ldr	r1, [sp, #328]
  31b7e4:	9855      	ldr	r0, [sp, #340]
  31b7e6:	f763 e85e 	blx	27e8a4 <_stack+0x1fe8a4>
  31b7ea:	6871      	ldr	r1, [r6, #4]
  31b7ec:	1c04      	adds	r4, r0, #0
  31b7ee:	6868      	ldr	r0, [r5, #4]
  31b7f0:	f763 e858 	blx	27e8a4 <_stack+0x1fe8a4>
  31b7f4:	68b1      	ldr	r1, [r6, #8]
  31b7f6:	1c07      	adds	r7, r0, #0
  31b7f8:	68a8      	ldr	r0, [r5, #8]
  31b7fa:	f763 e854 	blx	27e8a4 <_stack+0x1fe8a4>
  31b7fe:	1c21      	adds	r1, r4, #0
  31b800:	1c05      	adds	r5, r0, #0
  31b802:	1c20      	adds	r0, r4, #0
  31b804:	f763 ecc2 	blx	27f18c <_stack+0x1ff18c>
  31b808:	1c39      	adds	r1, r7, #0
  31b80a:	1c04      	adds	r4, r0, #0
  31b80c:	1c38      	adds	r0, r7, #0
  31b80e:	f763 ecbe 	blx	27f18c <_stack+0x1ff18c>
  31b812:	1c01      	adds	r1, r0, #0
  31b814:	1c20      	adds	r0, r4, #0
  31b816:	f763 ebe2 	blx	27efdc <_stack+0x1fefdc>
  31b81a:	1c29      	adds	r1, r5, #0
  31b81c:	1c04      	adds	r4, r0, #0
  31b81e:	1c28      	adds	r0, r5, #0
  31b820:	f763 ecb4 	blx	27f18c <_stack+0x1ff18c>
  31b824:	1c01      	adds	r1, r0, #0
  31b826:	1c20      	adds	r0, r4, #0
  31b828:	f763 ebd8 	blx	27efdc <_stack+0x1fefdc>
  31b82c:	49e1      	ldr	r1, [pc, #900]	(31bbb4 <_ZNK9Character11getPropertyEi+0x1398>)
  31b82e:	2600      	movs	r6, #0
  31b830:	f763 eacc 	blx	27edcc <_stack+0x1fedcc>
  31b834:	2800      	cmp	r0, #0
  31b836:	d101      	bne.n	31b83c <_ZNK9Character11getPropertyEi+0x1020>
  31b838:	f7ff f840 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b83c:	2601      	movs	r6, #1
  31b83e:	f7ff f83d 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b842:	4ddb      	ldr	r5, [pc, #876]	(31bbb0 <_ZNK9Character11getPropertyEi+0x1394>)
  31b844:	5943      	ldr	r3, [r0, r5]
  31b846:	2b00      	cmp	r3, #0
  31b848:	d100      	bne.n	31b84c <_ZNK9Character11getPropertyEi+0x1030>
  31b84a:	e2bf      	b.n	31bdcc <_ZNK9Character11getPropertyEi+0x15b0>
  31b84c:	6803      	ldr	r3, [r0, #0]
  31b84e:	ae43      	add	r6, sp, #268
  31b850:	1c30      	adds	r0, r6, #0
  31b852:	6ddb      	ldr	r3, [r3, #92]
  31b854:	1c21      	adds	r1, r4, #0
  31b856:	4798      	blx	r3
  31b858:	5961      	ldr	r1, [r4, r5]
  31b85a:	af40      	add	r7, sp, #256
  31b85c:	1c38      	adds	r0, r7, #0
  31b85e:	680b      	ldr	r3, [r1, #0]
  31b860:	6ddb      	ldr	r3, [r3, #92]
  31b862:	4798      	blx	r3
  31b864:	9940      	ldr	r1, [sp, #256]
  31b866:	9843      	ldr	r0, [sp, #268]
  31b868:	f763 e81c 	blx	27e8a4 <_stack+0x1fe8a4>
  31b86c:	6879      	ldr	r1, [r7, #4]
  31b86e:	4680      	mov	r8, r0
  31b870:	6870      	ldr	r0, [r6, #4]
  31b872:	f763 e818 	blx	27e8a4 <_stack+0x1fe8a4>
  31b876:	68b9      	ldr	r1, [r7, #8]
  31b878:	4681      	mov	r9, r0
  31b87a:	68b0      	ldr	r0, [r6, #8]
  31b87c:	f763 e812 	blx	27e8a4 <_stack+0x1fe8a4>
  31b880:	5961      	ldr	r1, [r4, r5]
  31b882:	ae3d      	add	r6, sp, #244
  31b884:	2390      	movs	r3, #144
  31b886:	680a      	ldr	r2, [r1, #0]
  31b888:	4682      	mov	sl, r0
  31b88a:	1c30      	adds	r0, r6, #0
  31b88c:	58d3      	ldr	r3, [r2, r3]
  31b88e:	4798      	blx	r3
  31b890:	993d      	ldr	r1, [sp, #244]
  31b892:	4640      	mov	r0, r8
  31b894:	f763 ec7a 	blx	27f18c <_stack+0x1ff18c>
  31b898:	6871      	ldr	r1, [r6, #4]
  31b89a:	1c07      	adds	r7, r0, #0
  31b89c:	4648      	mov	r0, r9
  31b89e:	f763 ec76 	blx	27f18c <_stack+0x1ff18c>
  31b8a2:	1c01      	adds	r1, r0, #0
  31b8a4:	1c38      	adds	r0, r7, #0
  31b8a6:	f763 eb9a 	blx	27efdc <_stack+0x1fefdc>
  31b8aa:	68b1      	ldr	r1, [r6, #8]
  31b8ac:	1c07      	adds	r7, r0, #0
  31b8ae:	4650      	mov	r0, sl
  31b8b0:	f763 ec6c 	blx	27f18c <_stack+0x1ff18c>
  31b8b4:	1c01      	adds	r1, r0, #0
  31b8b6:	1c38      	adds	r0, r7, #0
  31b8b8:	f763 eb90 	blx	27efdc <_stack+0x1fefdc>
  31b8bc:	2100      	movs	r1, #0
  31b8be:	f763 e990 	blx	27ebe0 <_stack+0x1febe0>
  31b8c2:	2600      	movs	r6, #0
  31b8c4:	2800      	cmp	r0, #0
  31b8c6:	d101      	bne.n	31b8cc <_ZNK9Character11getPropertyEi+0x10b0>
  31b8c8:	f7fe fff8 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b8cc:	5960      	ldr	r0, [r4, r5]
  31b8ce:	268c      	movs	r6, #140
  31b8d0:	6803      	ldr	r3, [r0, #0]
  31b8d2:	599b      	ldr	r3, [r3, r6]
  31b8d4:	4798      	blx	r3
  31b8d6:	6823      	ldr	r3, [r4, #0]
  31b8d8:	1c05      	adds	r5, r0, #0
  31b8da:	1c20      	adds	r0, r4, #0
  31b8dc:	599b      	ldr	r3, [r3, r6]
  31b8de:	4798      	blx	r3
  31b8e0:	1c01      	adds	r1, r0, #0
  31b8e2:	1c28      	adds	r0, r5, #0
  31b8e4:	f762 efde 	blx	27e8a4 <_stack+0x1fe8a4>
  31b8e8:	49b3      	ldr	r1, [pc, #716]	(31bbb8 <_ZNK9Character11getPropertyEi+0x139c>)
  31b8ea:	2600      	movs	r6, #0
  31b8ec:	f762 efa4 	blx	27e838 <_stack+0x1fe838>
  31b8f0:	2800      	cmp	r0, #0
  31b8f2:	d101      	bne.n	31b8f8 <_ZNK9Character11getPropertyEi+0x10dc>
  31b8f4:	f7fe ffe2 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b8f8:	2601      	movs	r6, #1
  31b8fa:	f7fe ffdf 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b8fe:	4dac      	ldr	r5, [pc, #688]	(31bbb0 <_ZNK9Character11getPropertyEi+0x1394>)
  31b900:	2600      	movs	r6, #0
  31b902:	5943      	ldr	r3, [r0, r5]
  31b904:	2b00      	cmp	r3, #0
  31b906:	d101      	bne.n	31b90c <_ZNK9Character11getPropertyEi+0x10f0>
  31b908:	f7fe ffd8 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b90c:	6803      	ldr	r3, [r0, #0]
  31b90e:	ae5b      	add	r6, sp, #364
  31b910:	1c30      	adds	r0, r6, #0
  31b912:	1c21      	adds	r1, r4, #0
  31b914:	6ddb      	ldr	r3, [r3, #92]
  31b916:	4798      	blx	r3
  31b918:	5961      	ldr	r1, [r4, r5]
  31b91a:	ad58      	add	r5, sp, #352
  31b91c:	1c28      	adds	r0, r5, #0
  31b91e:	680b      	ldr	r3, [r1, #0]
  31b920:	6ddb      	ldr	r3, [r3, #92]
  31b922:	4798      	blx	r3
  31b924:	9958      	ldr	r1, [sp, #352]
  31b926:	985b      	ldr	r0, [sp, #364]
  31b928:	f762 efbc 	blx	27e8a4 <_stack+0x1fe8a4>
  31b92c:	6869      	ldr	r1, [r5, #4]
  31b92e:	4680      	mov	r8, r0
  31b930:	6870      	ldr	r0, [r6, #4]
  31b932:	f762 efb8 	blx	27e8a4 <_stack+0x1fe8a4>
  31b936:	68a9      	ldr	r1, [r5, #8]
  31b938:	4682      	mov	sl, r0
  31b93a:	68b0      	ldr	r0, [r6, #8]
  31b93c:	f762 efb2 	blx	27e8a4 <_stack+0x1fe8a4>
  31b940:	6823      	ldr	r3, [r4, #0]
  31b942:	259e      	movs	r5, #158
  31b944:	006d      	lsls	r5, r5, #1
  31b946:	595b      	ldr	r3, [r3, r5]
  31b948:	1c07      	adds	r7, r0, #0
  31b94a:	1c20      	adds	r0, r4, #0
  31b94c:	4798      	blx	r3
  31b94e:	f7a9 fdf3 	bl	2c5538 <_ZNK6Weapon8getRangeEv>
  31b952:	6823      	ldr	r3, [r4, #0]
  31b954:	4681      	mov	r9, r0
  31b956:	1c20      	adds	r0, r4, #0
  31b958:	595b      	ldr	r3, [r3, r5]
  31b95a:	4798      	blx	r3
  31b95c:	f7a9 fdec 	bl	2c5538 <_ZNK6Weapon8getRangeEv>
  31b960:	1c02      	adds	r2, r0, #0
  31b962:	4648      	mov	r0, r9
  31b964:	4350      	muls	r0, r2
  31b966:	f763 ea14 	blx	27ed90 <_stack+0x1fed90>
  31b96a:	4641      	mov	r1, r8
  31b96c:	1c05      	adds	r5, r0, #0
  31b96e:	4640      	mov	r0, r8
  31b970:	f763 ec0c 	blx	27f18c <_stack+0x1ff18c>
  31b974:	4651      	mov	r1, sl
  31b976:	1c04      	adds	r4, r0, #0
  31b978:	4650      	mov	r0, sl
  31b97a:	f763 ec08 	blx	27f18c <_stack+0x1ff18c>
  31b97e:	1c01      	adds	r1, r0, #0
  31b980:	1c20      	adds	r0, r4, #0
  31b982:	f763 eb2c 	blx	27efdc <_stack+0x1fefdc>
  31b986:	1c39      	adds	r1, r7, #0
  31b988:	1c04      	adds	r4, r0, #0
  31b98a:	1c38      	adds	r0, r7, #0
  31b98c:	f763 ebfe 	blx	27f18c <_stack+0x1ff18c>
  31b990:	1c01      	adds	r1, r0, #0
  31b992:	1c20      	adds	r0, r4, #0
  31b994:	f763 eb22 	blx	27efdc <_stack+0x1fefdc>
  31b998:	1c01      	adds	r1, r0, #0
  31b99a:	1c28      	adds	r0, r5, #0
  31b99c:	2600      	movs	r6, #0
  31b99e:	f763 e920 	blx	27ebe0 <_stack+0x1febe0>
  31b9a2:	2800      	cmp	r0, #0
  31b9a4:	d101      	bne.n	31b9aa <_ZNK9Character11getPropertyEi+0x118e>
  31b9a6:	f7fe ff89 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b9aa:	2601      	movs	r6, #1
  31b9ac:	f7fe ff86 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b9b0:	6803      	ldr	r3, [r0, #0]
  31b9b2:	25a0      	movs	r5, #160
  31b9b4:	00ad      	lsls	r5, r5, #2
  31b9b6:	6b1b      	ldr	r3, [r3, #48]
  31b9b8:	4798      	blx	r3
  31b9ba:	5943      	ldr	r3, [r0, r5]
  31b9bc:	2600      	movs	r6, #0
  31b9be:	2b00      	cmp	r3, #0
  31b9c0:	d101      	bne.n	31b9c6 <_ZNK9Character11getPropertyEi+0x11aa>
  31b9c2:	f7fe ff7b 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b9c6:	f7a7 fe99 	bl	2c36fc <_ZN15FactionsManager11getInstanceEv>
  31b9ca:	26b3      	movs	r6, #179
  31b9cc:	00f6      	lsls	r6, r6, #3
  31b9ce:	6823      	ldr	r3, [r4, #0]
  31b9d0:	59a2      	ldr	r2, [r4, r6]
  31b9d2:	1c07      	adds	r7, r0, #0
  31b9d4:	6b1b      	ldr	r3, [r3, #48]
  31b9d6:	1c20      	adds	r0, r4, #0
  31b9d8:	4690      	mov	r8, r2
  31b9da:	4798      	blx	r3
  31b9dc:	5943      	ldr	r3, [r0, r5]
  31b9de:	4641      	mov	r1, r8
  31b9e0:	1c38      	adds	r0, r7, #0
  31b9e2:	599a      	ldr	r2, [r3, r6]
  31b9e4:	f006 f9d0 	bl	321d88 <_ZN15FactionsManager10isFriendlyEii>
  31b9e8:	1c06      	adds	r6, r0, #0
  31b9ea:	f7fe ff67 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b9ee:	f7f0 fd3f 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  31b9f2:	1c06      	adds	r6, r0, #0
  31b9f4:	f7fe ff62 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31b9f8:	6803      	ldr	r3, [r0, #0]
  31b9fa:	2182      	movs	r1, #130
  31b9fc:	6b5b      	ldr	r3, [r3, #52]
  31b9fe:	4798      	blx	r3
  31ba00:	2800      	cmp	r0, #0
  31ba02:	d100      	bne.n	31ba06 <_ZNK9Character11getPropertyEi+0x11ea>
  31ba04:	e11d      	b.n	31bc42 <_ZNK9Character11getPropertyEi+0x1426>
  31ba06:	2600      	movs	r6, #0
  31ba08:	f7fe ff58 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ba0c:	4b6b      	ldr	r3, [pc, #428]	(31bbbc <_ZNK9Character11getPropertyEi+0x13a0>)
  31ba0e:	58c6      	ldr	r6, [r0, r3]
  31ba10:	03b6      	lsls	r6, r6, #14
  31ba12:	0ff6      	lsrs	r6, r6, #31
  31ba14:	f7fe ff52 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31ba18:	269e      	movs	r6, #158
  31ba1a:	00f6      	lsls	r6, r6, #3
  31ba1c:	5980      	ldr	r0, [r0, r6]
  31ba1e:	2800      	cmp	r0, #0
  31ba20:	d100      	bne.n	31ba24 <_ZNK9Character11getPropertyEi+0x1208>
  31ba22:	e1d3      	b.n	31bdcc <_ZNK9Character11getPropertyEi+0x15b0>
  31ba24:	f781 fea6 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  31ba28:	2800      	cmp	r0, #0
  31ba2a:	d100      	bne.n	31ba2e <_ZNK9Character11getPropertyEi+0x1212>
  31ba2c:	e236      	b.n	31be9c <_ZNK9Character11getPropertyEi+0x1680>
  31ba2e:	6823      	ldr	r3, [r4, #0]
  31ba30:	ad0a      	add	r5, sp, #40
  31ba32:	1c28      	adds	r0, r5, #0
  31ba34:	1c21      	adds	r1, r4, #0
  31ba36:	6ddb      	ldr	r3, [r3, #92]
  31ba38:	4798      	blx	r3
  31ba3a:	59a1      	ldr	r1, [r4, r6]
  31ba3c:	ae07      	add	r6, sp, #28
  31ba3e:	1c30      	adds	r0, r6, #0
  31ba40:	680b      	ldr	r3, [r1, #0]
  31ba42:	6ddb      	ldr	r3, [r3, #92]
  31ba44:	4798      	blx	r3
  31ba46:	9907      	ldr	r1, [sp, #28]
  31ba48:	980a      	ldr	r0, [sp, #40]
  31ba4a:	f762 ef2c 	blx	27e8a4 <_stack+0x1fe8a4>
  31ba4e:	6871      	ldr	r1, [r6, #4]
  31ba50:	1c04      	adds	r4, r0, #0
  31ba52:	6868      	ldr	r0, [r5, #4]
  31ba54:	f762 ef26 	blx	27e8a4 <_stack+0x1fe8a4>
  31ba58:	68b1      	ldr	r1, [r6, #8]
  31ba5a:	1c07      	adds	r7, r0, #0
  31ba5c:	68a8      	ldr	r0, [r5, #8]
  31ba5e:	f762 ef22 	blx	27e8a4 <_stack+0x1fe8a4>
  31ba62:	1c21      	adds	r1, r4, #0
  31ba64:	1c05      	adds	r5, r0, #0
  31ba66:	1c20      	adds	r0, r4, #0
  31ba68:	f763 eb90 	blx	27f18c <_stack+0x1ff18c>
  31ba6c:	1c39      	adds	r1, r7, #0
  31ba6e:	1c04      	adds	r4, r0, #0
  31ba70:	1c38      	adds	r0, r7, #0
  31ba72:	f763 eb8c 	blx	27f18c <_stack+0x1ff18c>
  31ba76:	1c01      	adds	r1, r0, #0
  31ba78:	1c20      	adds	r0, r4, #0
  31ba7a:	f763 eab0 	blx	27efdc <_stack+0x1fefdc>
  31ba7e:	1c29      	adds	r1, r5, #0
  31ba80:	1c04      	adds	r4, r0, #0
  31ba82:	1c28      	adds	r0, r5, #0
  31ba84:	f763 eb82 	blx	27f18c <_stack+0x1ff18c>
  31ba88:	1c01      	adds	r1, r0, #0
  31ba8a:	1c20      	adds	r0, r4, #0
  31ba8c:	f763 eaa6 	blx	27efdc <_stack+0x1fefdc>
  31ba90:	494b      	ldr	r1, [pc, #300]	(31bbc0 <_ZNK9Character11getPropertyEi+0x13a4>)
  31ba92:	2600      	movs	r6, #0
  31ba94:	f763 e99a 	blx	27edcc <_stack+0x1fedcc>
  31ba98:	2800      	cmp	r0, #0
  31ba9a:	d101      	bne.n	31baa0 <_ZNK9Character11getPropertyEi+0x1284>
  31ba9c:	f7fe ff0e 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31baa0:	2601      	movs	r6, #1
  31baa2:	f7fe ff0b 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31baa6:	4b47      	ldr	r3, [pc, #284]	(31bbc4 <_ZNK9Character11getPropertyEi+0x13a8>)
  31baa8:	5cc6      	ldrb	r6, [r0, r3]
  31baaa:	f7fe ff07 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31baae:	4b43      	ldr	r3, [pc, #268]	(31bbbc <_ZNK9Character11getPropertyEi+0x13a0>)
  31bab0:	2600      	movs	r6, #0
  31bab2:	58c3      	ldr	r3, [r0, r3]
  31bab4:	019a      	lsls	r2, r3, #6
  31bab6:	d401      	bmi.n	31babc <_ZNK9Character11getPropertyEi+0x12a0>
  31bab8:	f7fe ff00 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31babc:	6802      	ldr	r2, [r0, #0]
  31babe:	2386      	movs	r3, #134
  31bac0:	005b      	lsls	r3, r3, #1
  31bac2:	58d3      	ldr	r3, [r2, r3]
  31bac4:	4798      	blx	r3
  31bac6:	1c06      	adds	r6, r0, #0
  31bac8:	1e73      	subs	r3, r6, #1
  31baca:	419e      	sbcs	r6, r3
  31bacc:	f7fe fef6 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bad0:	f7f0 fa90 	bl	30bff4 <_ZNK9Character9isDrivingEv>
  31bad4:	1c06      	adds	r6, r0, #0
  31bad6:	f7fe fef1 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bada:	f772 fe39 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  31bade:	1c06      	adds	r6, r0, #0
  31bae0:	f7fe feec 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bae4:	4b32      	ldr	r3, [pc, #200]	(31bbb0 <_ZNK9Character11getPropertyEi+0x1394>)
  31bae6:	2600      	movs	r6, #0
  31bae8:	58c0      	ldr	r0, [r0, r3]
  31baea:	238c      	movs	r3, #140
  31baec:	6802      	ldr	r2, [r0, #0]
  31baee:	58d3      	ldr	r3, [r2, r3]
  31baf0:	4798      	blx	r3
  31baf2:	21fe      	movs	r1, #254
  31baf4:	0589      	lsls	r1, r1, #22
  31baf6:	f763 e96a 	blx	27edcc <_stack+0x1fedcc>
  31bafa:	2800      	cmp	r0, #0
  31bafc:	d000      	beq.n	31bb00 <_ZNK9Character11getPropertyEi+0x12e4>
  31bafe:	2601      	movs	r6, #1
  31bb00:	4b2b      	ldr	r3, [pc, #172]	(31bbb0 <_ZNK9Character11getPropertyEi+0x1394>)
  31bb02:	58e0      	ldr	r0, [r4, r3]
  31bb04:	238c      	movs	r3, #140
  31bb06:	6802      	ldr	r2, [r0, #0]
  31bb08:	58d3      	ldr	r3, [r2, r3]
  31bb0a:	4798      	blx	r3
  31bb0c:	f7fe fed6 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bb10:	6803      	ldr	r3, [r0, #0]
  31bb12:	259e      	movs	r5, #158
  31bb14:	006d      	lsls	r5, r5, #1
  31bb16:	595b      	ldr	r3, [r3, r5]
  31bb18:	4798      	blx	r3
  31bb1a:	f7a9 fd69 	bl	2c55f0 <_ZNK6Weapon7isMeleeEv>
  31bb1e:	2800      	cmp	r0, #0
  31bb20:	d100      	bne.n	31bb24 <_ZNK9Character11getPropertyEi+0x1308>
  31bb22:	e15c      	b.n	31bdde <_ZNK9Character11getPropertyEi+0x15c2>
  31bb24:	4d22      	ldr	r5, [pc, #136]	(31bbb0 <_ZNK9Character11getPropertyEi+0x1394>)
  31bb26:	2600      	movs	r6, #0
  31bb28:	5963      	ldr	r3, [r4, r5]
  31bb2a:	2b00      	cmp	r3, #0
  31bb2c:	d101      	bne.n	31bb32 <_ZNK9Character11getPropertyEi+0x1316>
  31bb2e:	f7fe fec5 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bb32:	6823      	ldr	r3, [r4, #0]
  31bb34:	ae4f      	add	r6, sp, #316
  31bb36:	1c30      	adds	r0, r6, #0
  31bb38:	1c21      	adds	r1, r4, #0
  31bb3a:	6ddb      	ldr	r3, [r3, #92]
  31bb3c:	4798      	blx	r3
  31bb3e:	5961      	ldr	r1, [r4, r5]
  31bb40:	ac4c      	add	r4, sp, #304
  31bb42:	1c20      	adds	r0, r4, #0
  31bb44:	680b      	ldr	r3, [r1, #0]
  31bb46:	6ddb      	ldr	r3, [r3, #92]
  31bb48:	4798      	blx	r3
  31bb4a:	994c      	ldr	r1, [sp, #304]
  31bb4c:	984f      	ldr	r0, [sp, #316]
  31bb4e:	f762 eeaa 	blx	27e8a4 <_stack+0x1fe8a4>
  31bb52:	6861      	ldr	r1, [r4, #4]
  31bb54:	1c05      	adds	r5, r0, #0
  31bb56:	6870      	ldr	r0, [r6, #4]
  31bb58:	f762 eea4 	blx	27e8a4 <_stack+0x1fe8a4>
  31bb5c:	68a1      	ldr	r1, [r4, #8]
  31bb5e:	1c07      	adds	r7, r0, #0
  31bb60:	68b0      	ldr	r0, [r6, #8]
  31bb62:	f762 eea0 	blx	27e8a4 <_stack+0x1fe8a4>
  31bb66:	1c29      	adds	r1, r5, #0
  31bb68:	1c04      	adds	r4, r0, #0
  31bb6a:	1c28      	adds	r0, r5, #0
  31bb6c:	f763 eb0e 	blx	27f18c <_stack+0x1ff18c>
  31bb70:	1c39      	adds	r1, r7, #0
  31bb72:	1c05      	adds	r5, r0, #0
  31bb74:	1c38      	adds	r0, r7, #0
  31bb76:	f763 eb0a 	blx	27f18c <_stack+0x1ff18c>
  31bb7a:	1c01      	adds	r1, r0, #0
  31bb7c:	1c28      	adds	r0, r5, #0
  31bb7e:	f763 ea2e 	blx	27efdc <_stack+0x1fefdc>
  31bb82:	1c21      	adds	r1, r4, #0
  31bb84:	1c05      	adds	r5, r0, #0
  31bb86:	1c20      	adds	r0, r4, #0
  31bb88:	f763 eb00 	blx	27f18c <_stack+0x1ff18c>
  31bb8c:	1c01      	adds	r1, r0, #0
  31bb8e:	1c28      	adds	r0, r5, #0
  31bb90:	f763 ea24 	blx	27efdc <_stack+0x1fefdc>
  31bb94:	490c      	ldr	r1, [pc, #48]	(31bbc8 <_ZNK9Character11getPropertyEi+0x13ac>)
  31bb96:	2600      	movs	r6, #0
  31bb98:	f762 ee4e 	blx	27e838 <_stack+0x1fe838>
  31bb9c:	2800      	cmp	r0, #0
  31bb9e:	d101      	bne.n	31bba4 <_ZNK9Character11getPropertyEi+0x1388>
  31bba0:	f7fe fe8c 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bba4:	2601      	movs	r6, #1
  31bba6:	f7fe fe89 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bbaa:	46c0      	nop			(mov r8, r8)
  31bbac:	000005a7 	.word	0x000005a7
  31bbb0:	0000064c 	.word	0x0000064c
  31bbb4:	4a095440 	.word	0x4a095440
  31bbb8:	40a00000 	.word	0x40a00000
  31bbbc:	00000584 	.word	0x00000584
  31bbc0:	47ea6000 	.word	0x47ea6000
  31bbc4:	00000679 	.word	0x00000679
  31bbc8:	4a742400 	.word	0x4a742400
  31bbcc:	4def      	ldr	r5, [pc, #956]	(31bf8c <_ZNK9Character11getPropertyEi+0x1770>)
  31bbce:	5940      	ldr	r0, [r0, r5]
  31bbd0:	2800      	cmp	r0, #0
  31bbd2:	d004      	beq.n	31bbde <_ZNK9Character11getPropertyEi+0x13c2>
  31bbd4:	f781 fe34 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  31bbd8:	2800      	cmp	r0, #0
  31bbda:	d000      	beq.n	31bbde <_ZNK9Character11getPropertyEi+0x13c2>
  31bbdc:	e0a1      	b.n	31bd22 <_ZNK9Character11getPropertyEi+0x1506>
  31bbde:	2600      	movs	r6, #0
  31bbe0:	f7fe fe6c 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bbe4:	6823      	ldr	r3, [r4, #0]
  31bbe6:	1c20      	adds	r0, r4, #0
  31bbe8:	2111      	movs	r1, #17
  31bbea:	6b5b      	ldr	r3, [r3, #52]
  31bbec:	4798      	blx	r3
  31bbee:	2800      	cmp	r0, #0
  31bbf0:	d101      	bne.n	31bbf6 <_ZNK9Character11getPropertyEi+0x13da>
  31bbf2:	f7fe fe72 	bl	31a8da <_ZNK9Character11getPropertyEi+0xbe>
  31bbf6:	6823      	ldr	r3, [r4, #0]
  31bbf8:	1c20      	adds	r0, r4, #0
  31bbfa:	2147      	movs	r1, #71
  31bbfc:	6b5b      	ldr	r3, [r3, #52]
  31bbfe:	4798      	blx	r3
  31bc00:	2800      	cmp	r0, #0
  31bc02:	d001      	beq.n	31bc08 <_ZNK9Character11getPropertyEi+0x13ec>
  31bc04:	f7fe fe69 	bl	31a8da <_ZNK9Character11getPropertyEi+0xbe>
  31bc08:	6823      	ldr	r3, [r4, #0]
  31bc0a:	1c20      	adds	r0, r4, #0
  31bc0c:	214c      	movs	r1, #76
  31bc0e:	6b5b      	ldr	r3, [r3, #52]
  31bc10:	4798      	blx	r3
  31bc12:	1c06      	adds	r6, r0, #0
  31bc14:	1e73      	subs	r3, r6, #1
  31bc16:	419e      	sbcs	r6, r3
  31bc18:	f7fe fe50 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bc1c:	6823      	ldr	r3, [r4, #0]
  31bc1e:	1c20      	adds	r0, r4, #0
  31bc20:	216c      	movs	r1, #108
  31bc22:	6b5b      	ldr	r3, [r3, #52]
  31bc24:	4798      	blx	r3
  31bc26:	2800      	cmp	r0, #0
  31bc28:	d001      	beq.n	31bc2e <_ZNK9Character11getPropertyEi+0x1412>
  31bc2a:	f7fe fe60 	bl	31a8ee <_ZNK9Character11getPropertyEi+0xd2>
  31bc2e:	6823      	ldr	r3, [r4, #0]
  31bc30:	1c20      	adds	r0, r4, #0
  31bc32:	2131      	movs	r1, #49
  31bc34:	6b5b      	ldr	r3, [r3, #52]
  31bc36:	4798      	blx	r3
  31bc38:	1c06      	adds	r6, r0, #0
  31bc3a:	1e73      	subs	r3, r6, #1
  31bc3c:	419e      	sbcs	r6, r3
  31bc3e:	f7fe fe3d 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bc42:	6823      	ldr	r3, [r4, #0]
  31bc44:	1c20      	adds	r0, r4, #0
  31bc46:	2138      	movs	r1, #56
  31bc48:	6b5b      	ldr	r3, [r3, #52]
  31bc4a:	4798      	blx	r3
  31bc4c:	2800      	cmp	r0, #0
  31bc4e:	d000      	beq.n	31bc52 <_ZNK9Character11getPropertyEi+0x1436>
  31bc50:	e6d9      	b.n	31ba06 <_ZNK9Character11getPropertyEi+0x11ea>
  31bc52:	6823      	ldr	r3, [r4, #0]
  31bc54:	1c20      	adds	r0, r4, #0
  31bc56:	2197      	movs	r1, #151
  31bc58:	6b5b      	ldr	r3, [r3, #52]
  31bc5a:	4798      	blx	r3
  31bc5c:	2800      	cmp	r0, #0
  31bc5e:	d000      	beq.n	31bc62 <_ZNK9Character11getPropertyEi+0x1446>
  31bc60:	e6d1      	b.n	31ba06 <_ZNK9Character11getPropertyEi+0x11ea>
  31bc62:	6823      	ldr	r3, [r4, #0]
  31bc64:	1c20      	adds	r0, r4, #0
  31bc66:	213f      	movs	r1, #63
  31bc68:	6b5b      	ldr	r3, [r3, #52]
  31bc6a:	4798      	blx	r3
  31bc6c:	2800      	cmp	r0, #0
  31bc6e:	d000      	beq.n	31bc72 <_ZNK9Character11getPropertyEi+0x1456>
  31bc70:	e6c9      	b.n	31ba06 <_ZNK9Character11getPropertyEi+0x11ea>
  31bc72:	6823      	ldr	r3, [r4, #0]
  31bc74:	1c20      	adds	r0, r4, #0
  31bc76:	2140      	movs	r1, #64
  31bc78:	6b5b      	ldr	r3, [r3, #52]
  31bc7a:	4798      	blx	r3
  31bc7c:	2800      	cmp	r0, #0
  31bc7e:	d000      	beq.n	31bc82 <_ZNK9Character11getPropertyEi+0x1466>
  31bc80:	e6c1      	b.n	31ba06 <_ZNK9Character11getPropertyEi+0x11ea>
  31bc82:	6823      	ldr	r3, [r4, #0]
  31bc84:	1c20      	adds	r0, r4, #0
  31bc86:	2601      	movs	r6, #1
  31bc88:	6b1b      	ldr	r3, [r3, #48]
  31bc8a:	4798      	blx	r3
  31bc8c:	2800      	cmp	r0, #0
  31bc8e:	d101      	bne.n	31bc94 <_ZNK9Character11getPropertyEi+0x1478>
  31bc90:	f7fe fe14 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bc94:	4abe      	ldr	r2, [pc, #760]	(31bf90 <_ZNK9Character11getPropertyEi+0x1774>)
  31bc96:	2380      	movs	r3, #128
  31bc98:	025b      	lsls	r3, r3, #9
  31bc9a:	58a6      	ldr	r6, [r4, r2]
  31bc9c:	4033      	ands	r3, r6
  31bc9e:	425e      	negs	r6, r3
  31bca0:	415e      	adcs	r6, r3
  31bca2:	f7fe fe0b 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bca6:	f76c fcb9 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  31bcaa:	6843      	ldr	r3, [r0, #4]
  31bcac:	2b01      	cmp	r3, #1
  31bcae:	dd06      	ble.n	31bcbe <_ZNK9Character11getPropertyEi+0x14a2>
  31bcb0:	1c20      	adds	r0, r4, #0
  31bcb2:	f772 fd4d 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  31bcb6:	2800      	cmp	r0, #0
  31bcb8:	d101      	bne.n	31bcbe <_ZNK9Character11getPropertyEi+0x14a2>
  31bcba:	f7ff f81f 	bl	31acfc <_ZNK9Character11getPropertyEi+0x4e0>
  31bcbe:	23ab      	movs	r3, #171
  31bcc0:	00db      	lsls	r3, r3, #3
  31bcc2:	58e0      	ldr	r0, [r4, r3]
  31bcc4:	f782 fc2a 	bl	29e51c <_ZN17GameObjectManager6isBoatEP11LevelObject>
  31bcc8:	1c06      	adds	r6, r0, #0
  31bcca:	f7fe fdf7 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bcce:	5960      	ldr	r0, [r4, r5]
  31bcd0:	f7f0 f990 	bl	30bff4 <_ZNK9Character9isDrivingEv>
  31bcd4:	2800      	cmp	r0, #0
  31bcd6:	d100      	bne.n	31bcda <_ZNK9Character11getPropertyEi+0x14be>
  31bcd8:	e520      	b.n	31b71c <_ZNK9Character11getPropertyEi+0xf00>
  31bcda:	5960      	ldr	r0, [r4, r5]
  31bcdc:	2386      	movs	r3, #134
  31bcde:	005b      	lsls	r3, r3, #1
  31bce0:	6802      	ldr	r2, [r0, #0]
  31bce2:	58d3      	ldr	r3, [r2, r3]
  31bce4:	4798      	blx	r3
  31bce6:	f782 fc0d 	bl	29e504 <_ZN17GameObjectManager6isMotoEP11LevelObject>
  31bcea:	2301      	movs	r3, #1
  31bcec:	1c06      	adds	r6, r0, #0
  31bcee:	405e      	eors	r6, r3
  31bcf0:	0636      	lsls	r6, r6, #24
  31bcf2:	0e36      	lsrs	r6, r6, #24
  31bcf4:	f7fe fde2 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bcf8:	6823      	ldr	r3, [r4, #0]
  31bcfa:	1c20      	adds	r0, r4, #0
  31bcfc:	595b      	ldr	r3, [r3, r5]
  31bcfe:	4798      	blx	r3
  31bd00:	6902      	ldr	r2, [r0, #16]
  31bd02:	2a00      	cmp	r2, #0
  31bd04:	d100      	bne.n	31bd08 <_ZNK9Character11getPropertyEi+0x14ec>
  31bd06:	e4dc      	b.n	31b6c2 <_ZNK9Character11getPropertyEi+0xea6>
  31bd08:	238e      	movs	r3, #142
  31bd0a:	005b      	lsls	r3, r3, #1
  31bd0c:	58d6      	ldr	r6, [r2, r3]
  31bd0e:	2301      	movs	r3, #1
  31bd10:	401e      	ands	r6, r3
  31bd12:	f7fe fdd3 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bd16:	5960      	ldr	r0, [r4, r5]
  31bd18:	f772 fd1a 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  31bd1c:	1c06      	adds	r6, r0, #0
  31bd1e:	f7fe fdcd 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bd22:	5960      	ldr	r0, [r4, r5]
  31bd24:	f7f0 fa1e 	bl	30c164 <_ZNK9Character13isInDeepWaterEv>
  31bd28:	1c06      	adds	r6, r0, #0
  31bd2a:	f7fe fdc7 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bd2e:	5960      	ldr	r0, [r4, r5]
  31bd30:	f7f0 f960 	bl	30bff4 <_ZNK9Character9isDrivingEv>
  31bd34:	2800      	cmp	r0, #0
  31bd36:	d101      	bne.n	31bd3c <_ZNK9Character11getPropertyEi+0x1520>
  31bd38:	f7fe ff71 	bl	31ac1e <_ZNK9Character11getPropertyEi+0x402>
  31bd3c:	5960      	ldr	r0, [r4, r5]
  31bd3e:	23f0      	movs	r3, #240
  31bd40:	6802      	ldr	r2, [r0, #0]
  31bd42:	58d3      	ldr	r3, [r2, r3]
  31bd44:	4798      	blx	r3
  31bd46:	1c06      	adds	r6, r0, #0
  31bd48:	f7fe fdb8 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bd4c:	1c06      	adds	r6, r0, #0
  31bd4e:	362c      	adds	r6, #44
  31bd50:	1c30      	adds	r0, r6, #0
  31bd52:	21a4      	movs	r1, #164
  31bd54:	f019 fc60 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  31bd58:	5963      	ldr	r3, [r4, r5]
  31bd5a:	2b01      	cmp	r3, #1
  31bd5c:	d001      	beq.n	31bd62 <_ZNK9Character11getPropertyEi+0x1546>
  31bd5e:	f7fe fec0 	bl	31aae2 <_ZNK9Character11getPropertyEi+0x2c6>
  31bd62:	1c30      	adds	r0, r6, #0
  31bd64:	21a4      	movs	r1, #164
  31bd66:	f019 fc57 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  31bd6a:	1c06      	adds	r6, r0, #0
  31bd6c:	f7fe fda6 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bd70:	1c06      	adds	r6, r0, #0
  31bd72:	362c      	adds	r6, #44
  31bd74:	1c30      	adds	r0, r6, #0
  31bd76:	217b      	movs	r1, #123
  31bd78:	f019 fc4e 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  31bd7c:	5963      	ldr	r3, [r4, r5]
  31bd7e:	2b01      	cmp	r3, #1
  31bd80:	d001      	beq.n	31bd86 <_ZNK9Character11getPropertyEi+0x156a>
  31bd82:	f7fe fea6 	bl	31aad2 <_ZNK9Character11getPropertyEi+0x2b6>
  31bd86:	1c30      	adds	r0, r6, #0
  31bd88:	217b      	movs	r1, #123
  31bd8a:	f019 fc45 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  31bd8e:	1c06      	adds	r6, r0, #0
  31bd90:	f7fe fd94 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bd94:	6823      	ldr	r3, [r4, #0]
  31bd96:	1c20      	adds	r0, r4, #0
  31bd98:	595b      	ldr	r3, [r3, r5]
  31bd9a:	4798      	blx	r3
  31bd9c:	6902      	ldr	r2, [r0, #16]
  31bd9e:	2a00      	cmp	r2, #0
  31bda0:	d100      	bne.n	31bda4 <_ZNK9Character11getPropertyEi+0x1588>
  31bda2:	e47b      	b.n	31b69c <_ZNK9Character11getPropertyEi+0xe80>
  31bda4:	238e      	movs	r3, #142
  31bda6:	005b      	lsls	r3, r3, #1
  31bda8:	58d6      	ldr	r6, [r2, r3]
  31bdaa:	2301      	movs	r3, #1
  31bdac:	401e      	ands	r6, r3
  31bdae:	f7fe fd85 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bdb2:	f766 fb29 	bl	282408 <_ZN11Application11GetInstanceEv>
  31bdb6:	4b77      	ldr	r3, [pc, #476]	(31bf94 <_ZNK9Character11getPropertyEi+0x1778>)
  31bdb8:	58c0      	ldr	r0, [r0, r3]
  31bdba:	f7a5 f9ab 	bl	2c1114 <_ZN15CControlManager14isInTransitionEv>
  31bdbe:	2301      	movs	r3, #1
  31bdc0:	1c06      	adds	r6, r0, #0
  31bdc2:	405e      	eors	r6, r3
  31bdc4:	0636      	lsls	r6, r6, #24
  31bdc6:	0e36      	lsrs	r6, r6, #24
  31bdc8:	f7fe fd78 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bdcc:	2600      	movs	r6, #0
  31bdce:	f7fe fd75 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bdd2:	2601      	movs	r6, #1
  31bdd4:	f7fe fd72 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bdd8:	2600      	movs	r6, #0
  31bdda:	f7fe fd6f 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bdde:	4f6b      	ldr	r7, [pc, #428]	(31bf8c <_ZNK9Character11getPropertyEi+0x1770>)
  31bde0:	2600      	movs	r6, #0
  31bde2:	59e3      	ldr	r3, [r4, r7]
  31bde4:	2b00      	cmp	r3, #0
  31bde6:	d101      	bne.n	31bdec <_ZNK9Character11getPropertyEi+0x15d0>
  31bde8:	f7fe fd68 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bdec:	2392      	movs	r3, #146
  31bdee:	005b      	lsls	r3, r3, #1
  31bdf0:	446b      	add	r3, sp
  31bdf2:	4698      	mov	r8, r3
  31bdf4:	6823      	ldr	r3, [r4, #0]
  31bdf6:	4640      	mov	r0, r8
  31bdf8:	1c21      	adds	r1, r4, #0
  31bdfa:	6ddb      	ldr	r3, [r3, #92]
  31bdfc:	4798      	blx	r3
  31bdfe:	59e1      	ldr	r1, [r4, r7]
  31be00:	ae46      	add	r6, sp, #280
  31be02:	1c30      	adds	r0, r6, #0
  31be04:	680b      	ldr	r3, [r1, #0]
  31be06:	6ddb      	ldr	r3, [r3, #92]
  31be08:	4798      	blx	r3
  31be0a:	9946      	ldr	r1, [sp, #280]
  31be0c:	9849      	ldr	r0, [sp, #292]
  31be0e:	f762 ed4a 	blx	27e8a4 <_stack+0x1fe8a4>
  31be12:	4642      	mov	r2, r8
  31be14:	6871      	ldr	r1, [r6, #4]
  31be16:	4682      	mov	sl, r0
  31be18:	6850      	ldr	r0, [r2, #4]
  31be1a:	f762 ed44 	blx	27e8a4 <_stack+0x1fe8a4>
  31be1e:	4643      	mov	r3, r8
  31be20:	68b1      	ldr	r1, [r6, #8]
  31be22:	4681      	mov	r9, r0
  31be24:	6898      	ldr	r0, [r3, #8]
  31be26:	f762 ed3e 	blx	27e8a4 <_stack+0x1fe8a4>
  31be2a:	6823      	ldr	r3, [r4, #0]
  31be2c:	1c07      	adds	r7, r0, #0
  31be2e:	1c20      	adds	r0, r4, #0
  31be30:	595b      	ldr	r3, [r3, r5]
  31be32:	4798      	blx	r3
  31be34:	f7a9 fb80 	bl	2c5538 <_ZNK6Weapon8getRangeEv>
  31be38:	6823      	ldr	r3, [r4, #0]
  31be3a:	4680      	mov	r8, r0
  31be3c:	1c20      	adds	r0, r4, #0
  31be3e:	595b      	ldr	r3, [r3, r5]
  31be40:	4798      	blx	r3
  31be42:	f7a9 fb79 	bl	2c5538 <_ZNK6Weapon8getRangeEv>
  31be46:	1c02      	adds	r2, r0, #0
  31be48:	4640      	mov	r0, r8
  31be4a:	4350      	muls	r0, r2
  31be4c:	f762 efa0 	blx	27ed90 <_stack+0x1fed90>
  31be50:	4651      	mov	r1, sl
  31be52:	1c05      	adds	r5, r0, #0
  31be54:	4650      	mov	r0, sl
  31be56:	f763 e99a 	blx	27f18c <_stack+0x1ff18c>
  31be5a:	4649      	mov	r1, r9
  31be5c:	1c04      	adds	r4, r0, #0
  31be5e:	4648      	mov	r0, r9
  31be60:	f763 e994 	blx	27f18c <_stack+0x1ff18c>
  31be64:	1c01      	adds	r1, r0, #0
  31be66:	1c20      	adds	r0, r4, #0
  31be68:	f763 e8b8 	blx	27efdc <_stack+0x1fefdc>
  31be6c:	1c39      	adds	r1, r7, #0
  31be6e:	1c04      	adds	r4, r0, #0
  31be70:	1c38      	adds	r0, r7, #0
  31be72:	f763 e98c 	blx	27f18c <_stack+0x1ff18c>
  31be76:	1c01      	adds	r1, r0, #0
  31be78:	1c20      	adds	r0, r4, #0
  31be7a:	f763 e8b0 	blx	27efdc <_stack+0x1fefdc>
  31be7e:	1c01      	adds	r1, r0, #0
  31be80:	1c28      	adds	r0, r5, #0
  31be82:	2600      	movs	r6, #0
  31be84:	f762 eeac 	blx	27ebe0 <_stack+0x1febe0>
  31be88:	2800      	cmp	r0, #0
  31be8a:	d101      	bne.n	31be90 <_ZNK9Character11getPropertyEi+0x1674>
  31be8c:	f7fe fd16 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31be90:	2601      	movs	r6, #1
  31be92:	f7fe fd13 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31be96:	2600      	movs	r6, #0
  31be98:	f7fe fd10 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31be9c:	6823      	ldr	r3, [r4, #0]
  31be9e:	ad04      	add	r5, sp, #16
  31bea0:	1c28      	adds	r0, r5, #0
  31bea2:	1c21      	adds	r1, r4, #0
  31bea4:	6ddb      	ldr	r3, [r3, #92]
  31bea6:	4798      	blx	r3
  31bea8:	59a1      	ldr	r1, [r4, r6]
  31beaa:	ae01      	add	r6, sp, #4
  31beac:	1c30      	adds	r0, r6, #0
  31beae:	680b      	ldr	r3, [r1, #0]
  31beb0:	6ddb      	ldr	r3, [r3, #92]
  31beb2:	4798      	blx	r3
  31beb4:	9901      	ldr	r1, [sp, #4]
  31beb6:	9804      	ldr	r0, [sp, #16]
  31beb8:	f762 ecf4 	blx	27e8a4 <_stack+0x1fe8a4>
  31bebc:	6871      	ldr	r1, [r6, #4]
  31bebe:	1c04      	adds	r4, r0, #0
  31bec0:	6868      	ldr	r0, [r5, #4]
  31bec2:	f762 ecf0 	blx	27e8a4 <_stack+0x1fe8a4>
  31bec6:	68b1      	ldr	r1, [r6, #8]
  31bec8:	1c07      	adds	r7, r0, #0
  31beca:	68a8      	ldr	r0, [r5, #8]
  31becc:	f762 ecea 	blx	27e8a4 <_stack+0x1fe8a4>
  31bed0:	1c21      	adds	r1, r4, #0
  31bed2:	1c05      	adds	r5, r0, #0
  31bed4:	1c20      	adds	r0, r4, #0
  31bed6:	f763 e95a 	blx	27f18c <_stack+0x1ff18c>
  31beda:	1c39      	adds	r1, r7, #0
  31bedc:	1c04      	adds	r4, r0, #0
  31bede:	1c38      	adds	r0, r7, #0
  31bee0:	f763 e954 	blx	27f18c <_stack+0x1ff18c>
  31bee4:	1c01      	adds	r1, r0, #0
  31bee6:	1c20      	adds	r0, r4, #0
  31bee8:	f763 e878 	blx	27efdc <_stack+0x1fefdc>
  31beec:	1c29      	adds	r1, r5, #0
  31beee:	1c04      	adds	r4, r0, #0
  31bef0:	1c28      	adds	r0, r5, #0
  31bef2:	f763 e94c 	blx	27f18c <_stack+0x1ff18c>
  31bef6:	1c01      	adds	r1, r0, #0
  31bef8:	1c20      	adds	r0, r4, #0
  31befa:	f763 e870 	blx	27efdc <_stack+0x1fefdc>
  31befe:	4926      	ldr	r1, [pc, #152]	(31bf98 <_ZNK9Character11getPropertyEi+0x177c>)
  31bf00:	2600      	movs	r6, #0
  31bf02:	f762 ef64 	blx	27edcc <_stack+0x1fedcc>
  31bf06:	2800      	cmp	r0, #0
  31bf08:	d101      	bne.n	31bf0e <_ZNK9Character11getPropertyEi+0x16f2>
  31bf0a:	f7fe fcd7 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bf0e:	2601      	movs	r6, #1
  31bf10:	f7fe fcd4 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bf14:	6823      	ldr	r3, [r4, #0]
  31bf16:	ad1c      	add	r5, sp, #112
  31bf18:	1c28      	adds	r0, r5, #0
  31bf1a:	1c21      	adds	r1, r4, #0
  31bf1c:	6ddb      	ldr	r3, [r3, #92]
  31bf1e:	4798      	blx	r3
  31bf20:	59a1      	ldr	r1, [r4, r6]
  31bf22:	ae19      	add	r6, sp, #100
  31bf24:	1c30      	adds	r0, r6, #0
  31bf26:	680b      	ldr	r3, [r1, #0]
  31bf28:	6ddb      	ldr	r3, [r3, #92]
  31bf2a:	4798      	blx	r3
  31bf2c:	9919      	ldr	r1, [sp, #100]
  31bf2e:	981c      	ldr	r0, [sp, #112]
  31bf30:	f762 ecb8 	blx	27e8a4 <_stack+0x1fe8a4>
  31bf34:	6871      	ldr	r1, [r6, #4]
  31bf36:	1c04      	adds	r4, r0, #0
  31bf38:	6868      	ldr	r0, [r5, #4]
  31bf3a:	f762 ecb4 	blx	27e8a4 <_stack+0x1fe8a4>
  31bf3e:	68b1      	ldr	r1, [r6, #8]
  31bf40:	1c07      	adds	r7, r0, #0
  31bf42:	68a8      	ldr	r0, [r5, #8]
  31bf44:	f762 ecae 	blx	27e8a4 <_stack+0x1fe8a4>
  31bf48:	1c21      	adds	r1, r4, #0
  31bf4a:	1c05      	adds	r5, r0, #0
  31bf4c:	1c20      	adds	r0, r4, #0
  31bf4e:	f763 e91e 	blx	27f18c <_stack+0x1ff18c>
  31bf52:	1c39      	adds	r1, r7, #0
  31bf54:	1c04      	adds	r4, r0, #0
  31bf56:	1c38      	adds	r0, r7, #0
  31bf58:	f763 e918 	blx	27f18c <_stack+0x1ff18c>
  31bf5c:	1c01      	adds	r1, r0, #0
  31bf5e:	1c20      	adds	r0, r4, #0
  31bf60:	f763 e83c 	blx	27efdc <_stack+0x1fefdc>
  31bf64:	1c29      	adds	r1, r5, #0
  31bf66:	1c04      	adds	r4, r0, #0
  31bf68:	1c28      	adds	r0, r5, #0
  31bf6a:	f763 e910 	blx	27f18c <_stack+0x1ff18c>
  31bf6e:	1c01      	adds	r1, r0, #0
  31bf70:	1c20      	adds	r0, r4, #0
  31bf72:	f763 e834 	blx	27efdc <_stack+0x1fefdc>
  31bf76:	4909      	ldr	r1, [pc, #36]	(31bf9c <_ZNK9Character11getPropertyEi+0x1780>)
  31bf78:	2600      	movs	r6, #0
  31bf7a:	f762 ec5e 	blx	27e838 <_stack+0x1fe838>
  31bf7e:	2800      	cmp	r0, #0
  31bf80:	d101      	bne.n	31bf86 <_ZNK9Character11getPropertyEi+0x176a>
  31bf82:	f7fe fc9b 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bf86:	2601      	movs	r6, #1
  31bf88:	f7fe fc98 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31bf8c:	0000064c 	.word	0x0000064c
  31bf90:	00000584 	.word	0x00000584
  31bf94:	000179e4 	.word	0x000179e4
  31bf98:	471c4000 	.word	0x471c4000
  31bf9c:	48afc800 	.word	0x48afc800
  31bfa0:	6823      	ldr	r3, [r4, #0]
  31bfa2:	ad10      	add	r5, sp, #64
  31bfa4:	1c28      	adds	r0, r5, #0
  31bfa6:	1c21      	adds	r1, r4, #0
  31bfa8:	6ddb      	ldr	r3, [r3, #92]
  31bfaa:	4798      	blx	r3
  31bfac:	59a1      	ldr	r1, [r4, r6]
  31bfae:	ae0d      	add	r6, sp, #52
  31bfb0:	1c30      	adds	r0, r6, #0
  31bfb2:	680b      	ldr	r3, [r1, #0]
  31bfb4:	6ddb      	ldr	r3, [r3, #92]
  31bfb6:	4798      	blx	r3
  31bfb8:	990d      	ldr	r1, [sp, #52]
  31bfba:	9810      	ldr	r0, [sp, #64]
  31bfbc:	f762 ec72 	blx	27e8a4 <_stack+0x1fe8a4>
  31bfc0:	6871      	ldr	r1, [r6, #4]
  31bfc2:	1c04      	adds	r4, r0, #0
  31bfc4:	6868      	ldr	r0, [r5, #4]
  31bfc6:	f762 ec6e 	blx	27e8a4 <_stack+0x1fe8a4>
  31bfca:	68b1      	ldr	r1, [r6, #8]
  31bfcc:	1c07      	adds	r7, r0, #0
  31bfce:	68a8      	ldr	r0, [r5, #8]
  31bfd0:	f762 ec68 	blx	27e8a4 <_stack+0x1fe8a4>
  31bfd4:	1c21      	adds	r1, r4, #0
  31bfd6:	1c05      	adds	r5, r0, #0
  31bfd8:	1c20      	adds	r0, r4, #0
  31bfda:	f763 e8d8 	blx	27f18c <_stack+0x1ff18c>
  31bfde:	1c39      	adds	r1, r7, #0
  31bfe0:	1c04      	adds	r4, r0, #0
  31bfe2:	1c38      	adds	r0, r7, #0
  31bfe4:	f763 e8d2 	blx	27f18c <_stack+0x1ff18c>
  31bfe8:	1c01      	adds	r1, r0, #0
  31bfea:	1c20      	adds	r0, r4, #0
  31bfec:	f762 eff6 	blx	27efdc <_stack+0x1fefdc>
  31bff0:	1c29      	adds	r1, r5, #0
  31bff2:	1c04      	adds	r4, r0, #0
  31bff4:	1c28      	adds	r0, r5, #0
  31bff6:	f763 e8ca 	blx	27f18c <_stack+0x1ff18c>
  31bffa:	1c01      	adds	r1, r0, #0
  31bffc:	1c20      	adds	r0, r4, #0
  31bffe:	f762 efee 	blx	27efdc <_stack+0x1fefdc>
  31c002:	4941      	ldr	r1, [pc, #260]	(31c108 <_ZNK9Character11getPropertyEi+0x18ec>)
  31c004:	2600      	movs	r6, #0
  31c006:	f762 eee2 	blx	27edcc <_stack+0x1fedcc>
  31c00a:	2800      	cmp	r0, #0
  31c00c:	d101      	bne.n	31c012 <_ZNK9Character11getPropertyEi+0x17f6>
  31c00e:	f7fe fc55 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31c012:	2601      	movs	r6, #1
  31c014:	f7fe fc52 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31c018:	4b3c      	ldr	r3, [pc, #240]	(31c10c <_ZNK9Character11getPropertyEi+0x18f0>)
  31c01a:	58c6      	ldr	r6, [r0, r3]
  31c01c:	1e73      	subs	r3, r6, #1
  31c01e:	419e      	sbcs	r6, r3
  31c020:	f7fe fc4c 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31c024:	1c20      	adds	r0, r4, #0
  31c026:	f772 fb93 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  31c02a:	2800      	cmp	r0, #0
  31c02c:	d001      	beq.n	31c032 <_ZNK9Character11getPropertyEi+0x1816>
  31c02e:	f7ff fb65 	bl	31b6fc <_ZNK9Character11getPropertyEi+0xee0>
  31c032:	6823      	ldr	r3, [r4, #0]
  31c034:	1c20      	adds	r0, r4, #0
  31c036:	595b      	ldr	r3, [r3, r5]
  31c038:	4798      	blx	r3
  31c03a:	f7a9 fad1 	bl	2c55e0 <_ZNK6Weapon12isProjectileEv>
  31c03e:	2800      	cmp	r0, #0
  31c040:	d014      	beq.n	31c06c <_ZNK9Character11getPropertyEi+0x1850>
  31c042:	6823      	ldr	r3, [r4, #0]
  31c044:	1c20      	adds	r0, r4, #0
  31c046:	595b      	ldr	r3, [r3, r5]
  31c048:	4798      	blx	r3
  31c04a:	4b31      	ldr	r3, [pc, #196]	(31c110 <_ZNK9Character11getPropertyEi+0x18f4>)
  31c04c:	21fa      	movs	r1, #250
  31c04e:	1c05      	adds	r5, r0, #0
  31c050:	0589      	lsls	r1, r1, #22
  31c052:	58e0      	ldr	r0, [r4, r3]
  31c054:	f763 e89a 	blx	27f18c <_stack+0x1ff18c>
  31c058:	1c01      	adds	r1, r0, #0
  31c05a:	1c28      	adds	r0, r5, #0
  31c05c:	f7a9 fb5a 	bl	2c5714 <_ZN6Weapon7isReadyEf>
  31c060:	1c06      	adds	r6, r0, #0
  31c062:	f7fe fc2b 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31c066:	59a3      	ldr	r3, [r4, r6]
  31c068:	f7ff f8a9 	bl	31b1be <_ZNK9Character11getPropertyEi+0x9a2>
  31c06c:	6823      	ldr	r3, [r4, #0]
  31c06e:	1c20      	adds	r0, r4, #0
  31c070:	595b      	ldr	r3, [r3, r5]
  31c072:	4798      	blx	r3
  31c074:	f7a9 fa8c 	bl	2c5590 <_ZNK6Weapon5isGunEv>
  31c078:	2800      	cmp	r0, #0
  31c07a:	d100      	bne.n	31c07e <_ZNK9Character11getPropertyEi+0x1862>
  31c07c:	e6ac      	b.n	31bdd8 <_ZNK9Character11getPropertyEi+0x15bc>
  31c07e:	6823      	ldr	r3, [r4, #0]
  31c080:	1c20      	adds	r0, r4, #0
  31c082:	595b      	ldr	r3, [r3, r5]
  31c084:	4798      	blx	r3
  31c086:	4b22      	ldr	r3, [pc, #136]	(31c110 <_ZNK9Character11getPropertyEi+0x18f4>)
  31c088:	58e1      	ldr	r1, [r4, r3]
  31c08a:	f7a9 fb43 	bl	2c5714 <_ZN6Weapon7isReadyEf>
  31c08e:	1c06      	adds	r6, r0, #0
  31c090:	f7fe fc14 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31c094:	6823      	ldr	r3, [r4, #0]
  31c096:	269e      	movs	r6, #158
  31c098:	0076      	lsls	r6, r6, #1
  31c09a:	599b      	ldr	r3, [r3, r6]
  31c09c:	1c20      	adds	r0, r4, #0
  31c09e:	4798      	blx	r3
  31c0a0:	27da      	movs	r7, #218
  31c0a2:	f7a9 fa49 	bl	2c5538 <_ZNK6Weapon8getRangeEv>
  31c0a6:	00ff      	lsls	r7, r7, #3
  31c0a8:	f762 ee72 	blx	27ed90 <_stack+0x1fed90>
  31c0ac:	59e1      	ldr	r1, [r4, r7]
  31c0ae:	f763 e86e 	blx	27f18c <_stack+0x1ff18c>
  31c0b2:	6823      	ldr	r3, [r4, #0]
  31c0b4:	4680      	mov	r8, r0
  31c0b6:	1c20      	adds	r0, r4, #0
  31c0b8:	599b      	ldr	r3, [r3, r6]
  31c0ba:	4798      	blx	r3
  31c0bc:	f7a9 fa3c 	bl	2c5538 <_ZNK6Weapon8getRangeEv>
  31c0c0:	f762 ee66 	blx	27ed90 <_stack+0x1fed90>
  31c0c4:	59e1      	ldr	r1, [r4, r7]
  31c0c6:	f763 e862 	blx	27f18c <_stack+0x1ff18c>
  31c0ca:	1c01      	adds	r1, r0, #0
  31c0cc:	4640      	mov	r0, r8
  31c0ce:	f763 e85e 	blx	27f18c <_stack+0x1ff18c>
  31c0d2:	1c29      	adds	r1, r5, #0
  31c0d4:	2600      	movs	r6, #0
  31c0d6:	f762 ebb0 	blx	27e838 <_stack+0x1fe838>
  31c0da:	2800      	cmp	r0, #0
  31c0dc:	d101      	bne.n	31c0e2 <_ZNK9Character11getPropertyEi+0x18c6>
  31c0de:	f7fe fbed 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31c0e2:	2601      	movs	r6, #1
  31c0e4:	f7fe fbea 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31c0e8:	5965      	ldr	r5, [r4, r5]
  31c0ea:	f7a7 fb07 	bl	2c36fc <_ZN15FactionsManager11getInstanceEv>
  31c0ee:	23b3      	movs	r3, #179
  31c0f0:	00db      	lsls	r3, r3, #3
  31c0f2:	58e1      	ldr	r1, [r4, r3]
  31c0f4:	58ea      	ldr	r2, [r5, r3]
  31c0f6:	f005 fe47 	bl	321d88 <_ZN15FactionsManager10isFriendlyEii>
  31c0fa:	2301      	movs	r3, #1
  31c0fc:	1c06      	adds	r6, r0, #0
  31c0fe:	405e      	eors	r6, r3
  31c100:	0636      	lsls	r6, r6, #24
  31c102:	0e36      	lsrs	r6, r6, #24
  31c104:	f7fe fbda 	bl	31a8bc <_ZNK9Character11getPropertyEi+0xa0>
  31c108:	48afc800 	.word	0x48afc800
  31c10c:	000004e4 	.word	0x000004e4
  31c110:	000006c4 	.word	0x000006c4
