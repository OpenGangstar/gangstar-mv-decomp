/* _ZN7Vehicle19InitSuperbikeSoundsEv
 * Vehicle::InitSuperbikeSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47153
 * Address: 0x0034a899  Size: 0x338
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47153
 * Status: analysis listing
 */

0034a898 <_ZN7Vehicle19InitSuperbikeSoundsEv>:
  34a898:	b5f0      	push	{r4, r5, r6, r7, lr}
  34a89a:	465f      	mov	r7, fp
  34a89c:	4656      	mov	r6, sl
  34a89e:	464d      	mov	r5, r9
  34a8a0:	4644      	mov	r4, r8
  34a8a2:	b4f0      	push	{r4, r5, r6, r7}
  34a8a4:	4ba2      	ldr	r3, [pc, #648]	(34ab30 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x298>)
  34a8a6:	49a3      	ldr	r1, [pc, #652]	(34ab34 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x29c>)
  34a8a8:	1c05      	adds	r5, r0, #0
  34a8aa:	447b      	add	r3, pc
  34a8ac:	20bc      	movs	r0, #188
  34a8ae:	b085      	sub	sp, #20
  34a8b0:	1859      	adds	r1, r3, r1
  34a8b2:	4aa1      	ldr	r2, [pc, #644]	(34ab38 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2a0>)
  34a8b4:	0080      	lsls	r0, r0, #2
  34a8b6:	2301      	movs	r3, #1
  34a8b8:	f736 fe32 	bl	281520 <_Z11CustomAllocjPKcii>
  34a8bc:	1c04      	adds	r4, r0, #0
  34a8be:	f01f fc85 	bl	36a1cc <_ZN16CarSoundSettingsC1Ev>
  34a8c2:	2080      	movs	r0, #128
  34a8c4:	22f6      	movs	r2, #246
  34a8c6:	2700      	movs	r7, #0
  34a8c8:	0081      	lsls	r1, r0, #2
  34a8ca:	0053      	lsls	r3, r2, #1
  34a8cc:	60a7      	str	r7, [r4, #8]
  34a8ce:	469a      	mov	sl, r3
  34a8d0:	506f      	str	r7, [r5, r1]
  34a8d2:	468b      	mov	fp, r1
  34a8d4:	23fa      	movs	r3, #250
  34a8d6:	21f8      	movs	r1, #248
  34a8d8:	4650      	mov	r0, sl
  34a8da:	004a      	lsls	r2, r1, #1
  34a8dc:	009b      	lsls	r3, r3, #2
  34a8de:	502b      	str	r3, [r5, r0]
  34a8e0:	4691      	mov	r9, r2
  34a8e2:	4b96      	ldr	r3, [pc, #600]	(34ab3c <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2a4>)
  34a8e4:	4a96      	ldr	r2, [pc, #600]	(34ab40 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2a8>)
  34a8e6:	26ec      	movs	r6, #236
  34a8e8:	0076      	lsls	r6, r6, #1
  34a8ea:	4648      	mov	r0, r9
  34a8ec:	51ab      	str	r3, [r5, r6]
  34a8ee:	502a      	str	r2, [r5, r0]
  34a8f0:	6023      	str	r3, [r4, #0]
  34a8f2:	59aa      	ldr	r2, [r5, r6]
  34a8f4:	23f0      	movs	r3, #240
  34a8f6:	005b      	lsls	r3, r3, #1
  34a8f8:	6062      	str	r2, [r4, #4]
  34a8fa:	50ea      	str	r2, [r5, r3]
  34a8fc:	2301      	movs	r3, #1
  34a8fe:	22ca      	movs	r2, #202
  34a900:	2101      	movs	r1, #1
  34a902:	425b      	negs	r3, r3
  34a904:	6161      	str	r1, [r4, #20]
  34a906:	6123      	str	r3, [r4, #16]
  34a908:	0053      	lsls	r3, r2, #1
  34a90a:	4698      	mov	r8, r3
  34a90c:	58eb      	ldr	r3, [r5, r3]
  34a90e:	2083      	movs	r0, #131
  34a910:	4641      	mov	r1, r8
  34a912:	60e3      	str	r3, [r4, #12]
  34a914:	0080      	lsls	r0, r0, #2
  34a916:	9003      	str	r0, [sp, #12]
  34a918:	5868      	ldr	r0, [r5, r1]
  34a91a:	f734 ea3a 	blx	27ed90 <_stack+0x1fed90>
  34a91e:	9a03      	ldr	r2, [sp, #12]
  34a920:	23ba      	movs	r3, #186
  34a922:	009b      	lsls	r3, r3, #2
  34a924:	50a8      	str	r0, [r5, r2]
  34a926:	2001      	movs	r0, #1
  34a928:	4a86      	ldr	r2, [pc, #536]	(34ab44 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2ac>)
  34a92a:	54e0      	strb	r0, [r4, r3]
  34a92c:	23bb      	movs	r3, #187
  34a92e:	009b      	lsls	r3, r3, #2
  34a930:	50e2      	str	r2, [r4, r3]
  34a932:	23ae      	movs	r3, #174
  34a934:	005b      	lsls	r3, r3, #1
  34a936:	2206      	movs	r2, #6
  34a938:	4983      	ldr	r1, [pc, #524]	(34ab48 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2b0>)
  34a93a:	50e2      	str	r2, [r4, r3]
  34a93c:	23c0      	movs	r3, #192
  34a93e:	005b      	lsls	r3, r3, #1
  34a940:	4a82      	ldr	r2, [pc, #520]	(34ab4c <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2b4>)
  34a942:	50e1      	str	r1, [r4, r3]
  34a944:	23b0      	movs	r3, #176
  34a946:	005b      	lsls	r3, r3, #1
  34a948:	50e2      	str	r2, [r4, r3]
  34a94a:	23b2      	movs	r3, #178
  34a94c:	005b      	lsls	r3, r3, #1
  34a94e:	3203      	adds	r2, #3
  34a950:	50e2      	str	r2, [r4, r3]
  34a952:	23b4      	movs	r3, #180
  34a954:	005b      	lsls	r3, r3, #1
  34a956:	3a02      	subs	r2, #2
  34a958:	50e2      	str	r2, [r4, r3]
  34a95a:	23b6      	movs	r3, #182
  34a95c:	005b      	lsls	r3, r3, #1
  34a95e:	3201      	adds	r2, #1
  34a960:	50e2      	str	r2, [r4, r3]
  34a962:	23b8      	movs	r3, #184
  34a964:	005b      	lsls	r3, r3, #1
  34a966:	3a03      	subs	r2, #3
  34a968:	50e2      	str	r2, [r4, r3]
  34a96a:	23ba      	movs	r3, #186
  34a96c:	005b      	lsls	r3, r3, #1
  34a96e:	3a07      	subs	r2, #7
  34a970:	4877      	ldr	r0, [pc, #476]	(34ab50 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2b8>)
  34a972:	50e2      	str	r2, [r4, r3]
  34a974:	23c2      	movs	r3, #194
  34a976:	005b      	lsls	r3, r3, #1
  34a978:	50e0      	str	r0, [r4, r3]
  34a97a:	21fa      	movs	r1, #250
  34a97c:	23c4      	movs	r3, #196
  34a97e:	0109      	lsls	r1, r1, #4
  34a980:	005b      	lsls	r3, r3, #1
  34a982:	4a74      	ldr	r2, [pc, #464]	(34ab54 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2bc>)
  34a984:	9101      	str	r1, [sp, #4]
  34a986:	50e1      	str	r1, [r4, r3]
  34a988:	23c6      	movs	r3, #198
  34a98a:	005b      	lsls	r3, r3, #1
  34a98c:	4872      	ldr	r0, [pc, #456]	(34ab58 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2c0>)
  34a98e:	50e2      	str	r2, [r4, r3]
  34a990:	23c8      	movs	r3, #200
  34a992:	4a72      	ldr	r2, [pc, #456]	(34ab5c <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2c4>)
  34a994:	005b      	lsls	r3, r3, #1
  34a996:	50e0      	str	r0, [r4, r3]
  34a998:	23cc      	movs	r3, #204
  34a99a:	4641      	mov	r1, r8
  34a99c:	005b      	lsls	r3, r3, #1
  34a99e:	5062      	str	r2, [r4, r1]
  34a9a0:	50e2      	str	r2, [r4, r3]
  34a9a2:	23d2      	movs	r3, #210
  34a9a4:	005b      	lsls	r3, r3, #1
  34a9a6:	486e      	ldr	r0, [pc, #440]	(34ab60 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2c8>)
  34a9a8:	50e7      	str	r7, [r4, r3]
  34a9aa:	23d4      	movs	r3, #212
  34a9ac:	005b      	lsls	r3, r3, #1
  34a9ae:	496d      	ldr	r1, [pc, #436]	(34ab64 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2cc>)
  34a9b0:	50e0      	str	r0, [r4, r3]
  34a9b2:	23d6      	movs	r3, #214
  34a9b4:	005b      	lsls	r3, r3, #1
  34a9b6:	486c      	ldr	r0, [pc, #432]	(34ab68 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2d0>)
  34a9b8:	50e1      	str	r1, [r4, r3]
  34a9ba:	23d8      	movs	r3, #216
  34a9bc:	005b      	lsls	r3, r3, #1
  34a9be:	496b      	ldr	r1, [pc, #428]	(34ab6c <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2d4>)
  34a9c0:	50e0      	str	r0, [r4, r3]
  34a9c2:	23da      	movs	r3, #218
  34a9c4:	005b      	lsls	r3, r3, #1
  34a9c6:	486a      	ldr	r0, [pc, #424]	(34ab70 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2d8>)
  34a9c8:	50e1      	str	r1, [r4, r3]
  34a9ca:	23dc      	movs	r3, #220
  34a9cc:	005b      	lsls	r3, r3, #1
  34a9ce:	4969      	ldr	r1, [pc, #420]	(34ab74 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2dc>)
  34a9d0:	50e0      	str	r0, [r4, r3]
  34a9d2:	23e2      	movs	r3, #226
  34a9d4:	005b      	lsls	r3, r3, #1
  34a9d6:	4868      	ldr	r0, [pc, #416]	(34ab78 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2e0>)
  34a9d8:	50e1      	str	r1, [r4, r3]
  34a9da:	23e4      	movs	r3, #228
  34a9dc:	005b      	lsls	r3, r3, #1
  34a9de:	4967      	ldr	r1, [pc, #412]	(34ab7c <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2e4>)
  34a9e0:	50e0      	str	r0, [r4, r3]
  34a9e2:	23e6      	movs	r3, #230
  34a9e4:	005b      	lsls	r3, r3, #1
  34a9e6:	4866      	ldr	r0, [pc, #408]	(34ab80 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2e8>)
  34a9e8:	50e1      	str	r1, [r4, r3]
  34a9ea:	23e8      	movs	r3, #232
  34a9ec:	005b      	lsls	r3, r3, #1
  34a9ee:	21ea      	movs	r1, #234
  34a9f0:	50e0      	str	r0, [r4, r3]
  34a9f2:	0048      	lsls	r0, r1, #1
  34a9f4:	4963      	ldr	r1, [pc, #396]	(34ab84 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2ec>)
  34a9f6:	5021      	str	r1, [r4, r0]
  34a9f8:	59a8      	ldr	r0, [r5, r6]
  34a9fa:	21f2      	movs	r1, #242
  34a9fc:	51a0      	str	r0, [r4, r6]
  34a9fe:	0048      	lsls	r0, r1, #1
  34aa00:	2107      	movs	r1, #7
  34aa02:	5021      	str	r1, [r4, r0]
  34aa04:	2082      	movs	r0, #130
  34aa06:	0081      	lsls	r1, r0, #2
  34aa08:	484f      	ldr	r0, [pc, #316]	(34ab48 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2b0>)
  34aa0a:	5060      	str	r0, [r4, r1]
  34aa0c:	21f4      	movs	r1, #244
  34aa0e:	0048      	lsls	r0, r1, #1
  34aa10:	495d      	ldr	r1, [pc, #372]	(34ab88 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2f0>)
  34aa12:	5021      	str	r1, [r4, r0]
  34aa14:	485d      	ldr	r0, [pc, #372]	(34ab8c <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2f4>)
  34aa16:	4651      	mov	r1, sl
  34aa18:	5060      	str	r0, [r4, r1]
  34aa1a:	20cb      	movs	r0, #203
  34aa1c:	00c1      	lsls	r1, r0, #3
  34aa1e:	4648      	mov	r0, r9
  34aa20:	5021      	str	r1, [r4, r0]
  34aa22:	21fa      	movs	r1, #250
  34aa24:	0048      	lsls	r0, r1, #1
  34aa26:	495a      	ldr	r1, [pc, #360]	(34ab90 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2f8>)
  34aa28:	5021      	str	r1, [r4, r0]
  34aa2a:	20fc      	movs	r0, #252
  34aa2c:	0041      	lsls	r1, r0, #1
  34aa2e:	4859      	ldr	r0, [pc, #356]	(34ab94 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2fc>)
  34aa30:	5060      	str	r0, [r4, r1]
  34aa32:	21fe      	movs	r1, #254
  34aa34:	0048      	lsls	r0, r1, #1
  34aa36:	4958      	ldr	r1, [pc, #352]	(34ab98 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x300>)
  34aa38:	5021      	str	r1, [r4, r0]
  34aa3a:	4658      	mov	r0, fp
  34aa3c:	3901      	subs	r1, #1
  34aa3e:	5021      	str	r1, [r4, r0]
  34aa40:	9903      	ldr	r1, [sp, #12]
  34aa42:	4856      	ldr	r0, [pc, #344]	(34ab9c <_ZN7Vehicle19InitSuperbikeSoundsEv+0x304>)
  34aa44:	5060      	str	r0, [r4, r1]
  34aa46:	2084      	movs	r0, #132
  34aa48:	0081      	lsls	r1, r0, #2
  34aa4a:	4841      	ldr	r0, [pc, #260]	(34ab50 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2b8>)
  34aa4c:	5060      	str	r0, [r4, r1]
  34aa4e:	2185      	movs	r1, #133
  34aa50:	0088      	lsls	r0, r1, #2
  34aa52:	9901      	ldr	r1, [sp, #4]
  34aa54:	5021      	str	r1, [r4, r0]
  34aa56:	483f      	ldr	r0, [pc, #252]	(34ab54 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2bc>)
  34aa58:	2186      	movs	r1, #134
  34aa5a:	0089      	lsls	r1, r1, #2
  34aa5c:	5060      	str	r0, [r4, r1]
  34aa5e:	483e      	ldr	r0, [pc, #248]	(34ab58 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2c0>)
  34aa60:	2187      	movs	r1, #135
  34aa62:	0089      	lsls	r1, r1, #2
  34aa64:	5060      	str	r0, [r4, r1]
  34aa66:	2188      	movs	r1, #136
  34aa68:	0089      	lsls	r1, r1, #2
  34aa6a:	5062      	str	r2, [r4, r1]
  34aa6c:	2189      	movs	r1, #137
  34aa6e:	0089      	lsls	r1, r1, #2
  34aa70:	5062      	str	r2, [r4, r1]
  34aa72:	228b      	movs	r2, #139
  34aa74:	0092      	lsls	r2, r2, #2
  34aa76:	494a      	ldr	r1, [pc, #296]	(34aba0 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x308>)
  34aa78:	50a7      	str	r7, [r4, r2]
  34aa7a:	228c      	movs	r2, #140
  34aa7c:	0092      	lsls	r2, r2, #2
  34aa7e:	50a1      	str	r1, [r4, r2]
  34aa80:	4948      	ldr	r1, [pc, #288]	(34aba4 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x30c>)
  34aa82:	228d      	movs	r2, #141
  34aa84:	0092      	lsls	r2, r2, #2
  34aa86:	50a1      	str	r1, [r4, r2]
  34aa88:	4947      	ldr	r1, [pc, #284]	(34aba8 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x310>)
  34aa8a:	228e      	movs	r2, #142
  34aa8c:	0092      	lsls	r2, r2, #2
  34aa8e:	50a1      	str	r1, [r4, r2]
  34aa90:	4946      	ldr	r1, [pc, #280]	(34abac <_ZN7Vehicle19InitSuperbikeSoundsEv+0x314>)
  34aa92:	228f      	movs	r2, #143
  34aa94:	0092      	lsls	r2, r2, #2
  34aa96:	50a1      	str	r1, [r4, r2]
  34aa98:	4945      	ldr	r1, [pc, #276]	(34abb0 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x318>)
  34aa9a:	2290      	movs	r2, #144
  34aa9c:	0092      	lsls	r2, r2, #2
  34aa9e:	50a1      	str	r1, [r4, r2]
  34aaa0:	4944      	ldr	r1, [pc, #272]	(34abb4 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x31c>)
  34aaa2:	2291      	movs	r2, #145
  34aaa4:	0092      	lsls	r2, r2, #2
  34aaa6:	50a1      	str	r1, [r4, r2]
  34aaa8:	4943      	ldr	r1, [pc, #268]	(34abb8 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x320>)
  34aaaa:	2293      	movs	r2, #147
  34aaac:	0092      	lsls	r2, r2, #2
  34aaae:	50a1      	str	r1, [r4, r2]
  34aab0:	2294      	movs	r2, #148
  34aab2:	21f6      	movs	r1, #246
  34aab4:	0092      	lsls	r2, r2, #2
  34aab6:	0109      	lsls	r1, r1, #4
  34aab8:	50a1      	str	r1, [r4, r2]
  34aaba:	4940      	ldr	r1, [pc, #256]	(34abbc <_ZN7Vehicle19InitSuperbikeSoundsEv+0x324>)
  34aabc:	2295      	movs	r2, #149
  34aabe:	0092      	lsls	r2, r2, #2
  34aac0:	50a1      	str	r1, [r4, r2]
  34aac2:	493f      	ldr	r1, [pc, #252]	(34abc0 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x328>)
  34aac4:	2296      	movs	r2, #150
  34aac6:	0092      	lsls	r2, r2, #2
  34aac8:	50a1      	str	r1, [r4, r2]
  34aaca:	493e      	ldr	r1, [pc, #248]	(34abc4 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x32c>)
  34aacc:	2297      	movs	r2, #151
  34aace:	0092      	lsls	r2, r2, #2
  34aad0:	50a1      	str	r1, [r4, r2]
  34aad2:	493d      	ldr	r1, [pc, #244]	(34abc8 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x330>)
  34aad4:	2298      	movs	r2, #152
  34aad6:	0092      	lsls	r2, r2, #2
  34aad8:	50a1      	str	r1, [r4, r2]
  34aada:	59a9      	ldr	r1, [r5, r6]
  34aadc:	2299      	movs	r2, #153
  34aade:	0092      	lsls	r2, r2, #2
  34aae0:	50a1      	str	r1, [r4, r2]
  34aae2:	229b      	movs	r2, #155
  34aae4:	0092      	lsls	r2, r2, #2
  34aae6:	54a7      	strb	r7, [r4, r2]
  34aae8:	22a2      	movs	r2, #162
  34aaea:	0092      	lsls	r2, r2, #2
  34aaec:	2001      	movs	r0, #1
  34aaee:	4937      	ldr	r1, [pc, #220]	(34abcc <_ZN7Vehicle19InitSuperbikeSoundsEv+0x334>)
  34aaf0:	54a0      	strb	r0, [r4, r2]
  34aaf2:	22a3      	movs	r2, #163
  34aaf4:	0092      	lsls	r2, r2, #2
  34aaf6:	50a1      	str	r1, [r4, r2]
  34aaf8:	4913      	ldr	r1, [pc, #76]	(34ab48 <_ZN7Vehicle19InitSuperbikeSoundsEv+0x2b0>)
  34aafa:	22a4      	movs	r2, #164
  34aafc:	0092      	lsls	r2, r2, #2
  34aafe:	50a1      	str	r1, [r4, r2]
  34ab00:	22a5      	movs	r2, #165
  34ab02:	0092      	lsls	r2, r2, #2
  34ab04:	54a7      	strb	r7, [r4, r2]
  34ab06:	22a8      	movs	r2, #168
  34ab08:	0092      	lsls	r2, r2, #2
  34ab0a:	54a7      	strb	r7, [r4, r2]
  34ab0c:	58e8      	ldr	r0, [r5, r3]
  34ab0e:	1c21      	adds	r1, r4, #0
  34ab10:	f020 fc9c 	bl	36b44c <_ZN9CarSounds4InitEP16CarSoundSettings>
  34ab14:	1c20      	adds	r0, r4, #0
  34ab16:	f020 ff27 	bl	36b968 <_ZN16CarSoundSettingsD1Ev>
  34ab1a:	1c20      	adds	r0, r4, #0
  34ab1c:	f736 fc82 	bl	281424 <_ZdlPv>
  34ab20:	b005      	add	sp, #20
  34ab22:	bc3c      	pop	{r2, r3, r4, r5}
  34ab24:	4690      	mov	r8, r2
  34ab26:	4699      	mov	r9, r3
  34ab28:	46a2      	mov	sl, r4
  34ab2a:	46ab      	mov	fp, r5
  34ab2c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34ab2e:	46c0      	nop			(mov r8, r8)
  34ab30:	003292da 	.word	0x003292da
  34ab34:	fff4eccc 	.word	0xfff4eccc
  34ab38:	0000145a 	.word	0x0000145a
  34ab3c:	00003a98 	.word	0x00003a98
  34ab40:	000036b0 	.word	0x000036b0
  34ab44:	3dcccccd 	.word	0x3dcccccd
  34ab48:	42c80000 	.word	0x42c80000
  34ab4c:	0000065a 	.word	0x0000065a
  34ab50:	00000bb8 	.word	0x00000bb8
  34ab54:	0000157c 	.word	0x0000157c
  34ab58:	00002134 	.word	0x00002134
  34ab5c:	00002cec 	.word	0x00002cec
  34ab60:	00000b8a 	.word	0x00000b8a
  34ab64:	0000117d 	.word	0x0000117d
  34ab68:	000019a9 	.word	0x000019a9
  34ab6c:	00002371 	.word	0x00002371
  34ab70:	0000326c 	.word	0x0000326c
  34ab74:	00000f03 	.word	0x00000f03
  34ab78:	000014b7 	.word	0x000014b7
  34ab7c:	00001e6d 	.word	0x00001e6d
  34ab80:	0000289a 	.word	0x0000289a
  34ab84:	00003311 	.word	0x00003311
  34ab88:	00000651 	.word	0x00000651
  34ab8c:	00000654 	.word	0x00000654
  34ab90:	00000655 	.word	0x00000655
  34ab94:	00000656 	.word	0x00000656
  34ab98:	00000653 	.word	0x00000653
  34ab9c:	000004e2 	.word	0x000004e2
  34aba0:	00000605 	.word	0x00000605
  34aba4:	00000c95 	.word	0x00000c95
  34aba8:	00001287 	.word	0x00001287
  34abac:	00001a12 	.word	0x00001a12
  34abb0:	000020cb 	.word	0x000020cb
  34abb4:	000030fd 	.word	0x000030fd
  34abb8:	00000832 	.word	0x00000832
  34abbc:	0000159c 	.word	0x0000159c
  34abc0:	00001e34 	.word	0x00001e34
  34abc4:	0000264a 	.word	0x0000264a
  34abc8:	0000322c 	.word	0x0000322c
  34abcc:	0000065e 	.word	0x0000065e
