/* _ZN17CharacterAnimatorC2Ev
 * CharacterAnimator::CharacterAnimator()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49641
 * Address: 0x00334841  Size: 0x1c0
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: CharacterAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49641
 * Status: analysis listing
 */

00334840 <_ZN17CharacterAnimatorC2Ev>:
  334840:	b570      	push	{r4, r5, r6, lr}
  334842:	4b67      	ldr	r3, [pc, #412]	(3349e0 <_ZN17CharacterAnimatorC2Ev+0x1a0>)
  334844:	4a67      	ldr	r2, [pc, #412]	(3349e4 <_ZN17CharacterAnimatorC2Ev+0x1a4>)
  334846:	21b8      	movs	r1, #184
  334848:	447b      	add	r3, pc
  33484a:	589a      	ldr	r2, [r3, r2]
  33484c:	2300      	movs	r3, #0
  33484e:	0089      	lsls	r1, r1, #2
  334850:	3208      	adds	r2, #8
  334852:	6002      	str	r2, [r0, #0]
  334854:	22af      	movs	r2, #175
  334856:	0092      	lsls	r2, r2, #2
  334858:	5083      	str	r3, [r0, r2]
  33485a:	22b0      	movs	r2, #176
  33485c:	0092      	lsls	r2, r2, #2
  33485e:	5083      	str	r3, [r0, r2]
  334860:	22b1      	movs	r2, #177
  334862:	0092      	lsls	r2, r2, #2
  334864:	5083      	str	r3, [r0, r2]
  334866:	22b4      	movs	r2, #180
  334868:	0092      	lsls	r2, r2, #2
  33486a:	5083      	str	r3, [r0, r2]
  33486c:	22b5      	movs	r2, #181
  33486e:	0092      	lsls	r2, r2, #2
  334870:	5083      	str	r3, [r0, r2]
  334872:	22b6      	movs	r2, #182
  334874:	0092      	lsls	r2, r2, #2
  334876:	5483      	strb	r3, [r0, r2]
  334878:	4a5b      	ldr	r2, [pc, #364]	(3349e8 <_ZN17CharacterAnimatorC2Ev+0x1a8>)
  33487a:	24b9      	movs	r4, #185
  33487c:	00a4      	lsls	r4, r4, #2
  33487e:	5483      	strb	r3, [r0, r2]
  334880:	3201      	adds	r2, #1
  334882:	5483      	strb	r3, [r0, r2]
  334884:	22b7      	movs	r2, #183
  334886:	0092      	lsls	r2, r2, #2
  334888:	5083      	str	r3, [r0, r2]
  33488a:	2201      	movs	r2, #1
  33488c:	4252      	negs	r2, r2
  33488e:	5042      	str	r2, [r0, r1]
  334890:	217d      	movs	r1, #125
  334892:	5101      	str	r1, [r0, r4]
  334894:	25ba      	movs	r5, #186
  334896:	24fe      	movs	r4, #254
  334898:	05a4      	lsls	r4, r4, #22
  33489a:	00ad      	lsls	r5, r5, #2
  33489c:	5144      	str	r4, [r0, r5]
  33489e:	25bb      	movs	r5, #187
  3348a0:	00ad      	lsls	r5, r5, #2
  3348a2:	5142      	str	r2, [r0, r5]
  3348a4:	25bc      	movs	r5, #188
  3348a6:	00ad      	lsls	r5, r5, #2
  3348a8:	5142      	str	r2, [r0, r5]
  3348aa:	25bd      	movs	r5, #189
  3348ac:	00ad      	lsls	r5, r5, #2
  3348ae:	5143      	str	r3, [r0, r5]
  3348b0:	25be      	movs	r5, #190
  3348b2:	00ad      	lsls	r5, r5, #2
  3348b4:	5543      	strb	r3, [r0, r5]
  3348b6:	4d4d      	ldr	r5, [pc, #308]	(3349ec <_ZN17CharacterAnimatorC2Ev+0x1ac>)
  3348b8:	26c9      	movs	r6, #201
  3348ba:	00b6      	lsls	r6, r6, #2
  3348bc:	5543      	strb	r3, [r0, r5]
  3348be:	3501      	adds	r5, #1
  3348c0:	5543      	strb	r3, [r0, r5]
  3348c2:	25bf      	movs	r5, #191
  3348c4:	00ad      	lsls	r5, r5, #2
  3348c6:	5143      	str	r3, [r0, r5]
  3348c8:	25c0      	movs	r5, #192
  3348ca:	00ad      	lsls	r5, r5, #2
  3348cc:	5142      	str	r2, [r0, r5]
  3348ce:	25c1      	movs	r5, #193
  3348d0:	00ad      	lsls	r5, r5, #2
  3348d2:	5141      	str	r1, [r0, r5]
  3348d4:	25c2      	movs	r5, #194
  3348d6:	00ad      	lsls	r5, r5, #2
  3348d8:	5144      	str	r4, [r0, r5]
  3348da:	25c3      	movs	r5, #195
  3348dc:	00ad      	lsls	r5, r5, #2
  3348de:	5142      	str	r2, [r0, r5]
  3348e0:	25c4      	movs	r5, #196
  3348e2:	00ad      	lsls	r5, r5, #2
  3348e4:	5142      	str	r2, [r0, r5]
  3348e6:	25c5      	movs	r5, #197
  3348e8:	00ad      	lsls	r5, r5, #2
  3348ea:	5143      	str	r3, [r0, r5]
  3348ec:	25c6      	movs	r5, #198
  3348ee:	00ad      	lsls	r5, r5, #2
  3348f0:	5543      	strb	r3, [r0, r5]
  3348f2:	4d3f      	ldr	r5, [pc, #252]	(3349f0 <_ZN17CharacterAnimatorC2Ev+0x1b0>)
  3348f4:	5181      	str	r1, [r0, r6]
  3348f6:	26ca      	movs	r6, #202
  3348f8:	5543      	strb	r3, [r0, r5]
  3348fa:	00b6      	lsls	r6, r6, #2
  3348fc:	3501      	adds	r5, #1
  3348fe:	5543      	strb	r3, [r0, r5]
  334900:	5184      	str	r4, [r0, r6]
  334902:	25c7      	movs	r5, #199
  334904:	26cb      	movs	r6, #203
  334906:	00ad      	lsls	r5, r5, #2
  334908:	00b6      	lsls	r6, r6, #2
  33490a:	5143      	str	r3, [r0, r5]
  33490c:	5182      	str	r2, [r0, r6]
  33490e:	26cc      	movs	r6, #204
  334910:	00b6      	lsls	r6, r6, #2
  334912:	5182      	str	r2, [r0, r6]
  334914:	26cd      	movs	r6, #205
  334916:	00b6      	lsls	r6, r6, #2
  334918:	5183      	str	r3, [r0, r6]
  33491a:	26ce      	movs	r6, #206
  33491c:	00b6      	lsls	r6, r6, #2
  33491e:	5583      	strb	r3, [r0, r6]
  334920:	4e34      	ldr	r6, [pc, #208]	(3349f4 <_ZN17CharacterAnimatorC2Ev+0x1b4>)
  334922:	25c8      	movs	r5, #200
  334924:	00ad      	lsls	r5, r5, #2
  334926:	5583      	strb	r3, [r0, r6]
  334928:	3601      	adds	r6, #1
  33492a:	5583      	strb	r3, [r0, r6]
  33492c:	26cf      	movs	r6, #207
  33492e:	00b6      	lsls	r6, r6, #2
  334930:	5183      	str	r3, [r0, r6]
  334932:	26d0      	movs	r6, #208
  334934:	00b6      	lsls	r6, r6, #2
  334936:	5182      	str	r2, [r0, r6]
  334938:	26d1      	movs	r6, #209
  33493a:	00b6      	lsls	r6, r6, #2
  33493c:	5181      	str	r1, [r0, r6]
  33493e:	26d2      	movs	r6, #210
  334940:	00b6      	lsls	r6, r6, #2
  334942:	5184      	str	r4, [r0, r6]
  334944:	26d3      	movs	r6, #211
  334946:	00b6      	lsls	r6, r6, #2
  334948:	5182      	str	r2, [r0, r6]
  33494a:	26d4      	movs	r6, #212
  33494c:	00b6      	lsls	r6, r6, #2
  33494e:	5182      	str	r2, [r0, r6]
  334950:	26d5      	movs	r6, #213
  334952:	00b6      	lsls	r6, r6, #2
  334954:	5183      	str	r3, [r0, r6]
  334956:	26d6      	movs	r6, #214
  334958:	00b6      	lsls	r6, r6, #2
  33495a:	5583      	strb	r3, [r0, r6]
  33495c:	4e26      	ldr	r6, [pc, #152]	(3349f8 <_ZN17CharacterAnimatorC2Ev+0x1b8>)
  33495e:	5583      	strb	r3, [r0, r6]
  334960:	3601      	adds	r6, #1
  334962:	5583      	strb	r3, [r0, r6]
  334964:	26d7      	movs	r6, #215
  334966:	00b6      	lsls	r6, r6, #2
  334968:	5183      	str	r3, [r0, r6]
  33496a:	26d8      	movs	r6, #216
  33496c:	00b6      	lsls	r6, r6, #2
  33496e:	5182      	str	r2, [r0, r6]
  334970:	26d9      	movs	r6, #217
  334972:	00b6      	lsls	r6, r6, #2
  334974:	5181      	str	r1, [r0, r6]
  334976:	26da      	movs	r6, #218
  334978:	00b6      	lsls	r6, r6, #2
  33497a:	5184      	str	r4, [r0, r6]
  33497c:	26db      	movs	r6, #219
  33497e:	00b6      	lsls	r6, r6, #2
  334980:	5182      	str	r2, [r0, r6]
  334982:	26dc      	movs	r6, #220
  334984:	00b6      	lsls	r6, r6, #2
  334986:	5182      	str	r2, [r0, r6]
  334988:	22dd      	movs	r2, #221
  33498a:	0092      	lsls	r2, r2, #2
  33498c:	5083      	str	r3, [r0, r2]
  33498e:	22de      	movs	r2, #222
  334990:	0092      	lsls	r2, r2, #2
  334992:	5083      	str	r3, [r0, r2]
  334994:	22df      	movs	r2, #223
  334996:	0092      	lsls	r2, r2, #2
  334998:	5483      	strb	r3, [r0, r2]
  33499a:	4a18      	ldr	r2, [pc, #96]	(3349fc <_ZN17CharacterAnimatorC2Ev+0x1bc>)
  33499c:	5483      	strb	r3, [r0, r2]
  33499e:	23e0      	movs	r3, #224
  3349a0:	009b      	lsls	r3, r3, #2
  3349a2:	50c4      	str	r4, [r0, r3]
  3349a4:	23e1      	movs	r3, #225
  3349a6:	009b      	lsls	r3, r3, #2
  3349a8:	2201      	movs	r2, #1
  3349aa:	54c2      	strb	r2, [r0, r3]
  3349ac:	23e2      	movs	r3, #226
  3349ae:	009b      	lsls	r3, r3, #2
  3349b0:	22e3      	movs	r2, #227
  3349b2:	50c1      	str	r1, [r0, r3]
  3349b4:	0092      	lsls	r2, r2, #2
  3349b6:	2300      	movs	r3, #0
  3349b8:	5083      	str	r3, [r0, r2]
  3349ba:	22e4      	movs	r2, #228
  3349bc:	0092      	lsls	r2, r2, #2
  3349be:	5083      	str	r3, [r0, r2]
  3349c0:	22e5      	movs	r2, #229
  3349c2:	0092      	lsls	r2, r2, #2
  3349c4:	5083      	str	r3, [r0, r2]
  3349c6:	22e6      	movs	r2, #230
  3349c8:	0092      	lsls	r2, r2, #2
  3349ca:	5083      	str	r3, [r0, r2]
  3349cc:	22e7      	movs	r2, #231
  3349ce:	0092      	lsls	r2, r2, #2
  3349d0:	5083      	str	r3, [r0, r2]
  3349d2:	22e8      	movs	r2, #232
  3349d4:	0092      	lsls	r2, r2, #2
  3349d6:	5083      	str	r3, [r0, r2]
  3349d8:	2302      	movs	r3, #2
  3349da:	425b      	negs	r3, r3
  3349dc:	5143      	str	r3, [r0, r5]
  3349de:	bd70      	pop	{r4, r5, r6, pc}
  3349e0:	0033f33c 	.word	0x0033f33c
  3349e4:	00001e54 	.word	0x00001e54
  3349e8:	000002d9 	.word	0x000002d9
  3349ec:	000002f9 	.word	0x000002f9
  3349f0:	00000319 	.word	0x00000319
  3349f4:	00000339 	.word	0x00000339
  3349f8:	00000359 	.word	0x00000359
  3349fc:	0000037d 	.word	0x0000037d
