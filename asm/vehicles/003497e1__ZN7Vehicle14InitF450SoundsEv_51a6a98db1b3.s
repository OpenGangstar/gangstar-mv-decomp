/* _ZN7Vehicle14InitF450SoundsEv
 * Vehicle::InitF450Sounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58390
 * Address: 0x003497e1  Size: 0x2cc
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58390
 * Status: analysis listing
 */

003497e0 <_ZN7Vehicle14InitF450SoundsEv>:
  3497e0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3497e2:	465f      	mov	r7, fp
  3497e4:	4656      	mov	r6, sl
  3497e6:	464d      	mov	r5, r9
  3497e8:	4644      	mov	r4, r8
  3497ea:	b4f0      	push	{r4, r5, r6, r7}
  3497ec:	4b95      	ldr	r3, [pc, #596]	(349a44 <_ZN7Vehicle14InitF450SoundsEv+0x264>)
  3497ee:	4996      	ldr	r1, [pc, #600]	(349a48 <_ZN7Vehicle14InitF450SoundsEv+0x268>)
  3497f0:	1c05      	adds	r5, r0, #0
  3497f2:	447b      	add	r3, pc
  3497f4:	20bc      	movs	r0, #188
  3497f6:	b083      	sub	sp, #12
  3497f8:	1859      	adds	r1, r3, r1
  3497fa:	4a94      	ldr	r2, [pc, #592]	(349a4c <_ZN7Vehicle14InitF450SoundsEv+0x26c>)
  3497fc:	0080      	lsls	r0, r0, #2
  3497fe:	2301      	movs	r3, #1
  349800:	f737 fe8e 	bl	281520 <_Z11CustomAllocjPKcii>
  349804:	1c04      	adds	r4, r0, #0
  349806:	f020 fce1 	bl	36a1cc <_ZN16CarSoundSettingsC1Ev>
  34980a:	2380      	movs	r3, #128
  34980c:	2000      	movs	r0, #0
  34980e:	009b      	lsls	r3, r3, #2
  349810:	21f6      	movs	r1, #246
  349812:	27fa      	movs	r7, #250
  349814:	60a0      	str	r0, [r4, #8]
  349816:	00bf      	lsls	r7, r7, #2
  349818:	50e8      	str	r0, [r5, r3]
  34981a:	004a      	lsls	r2, r1, #1
  34981c:	4b8c      	ldr	r3, [pc, #560]	(349a50 <_ZN7Vehicle14InitF450SoundsEv+0x270>)
  34981e:	50af      	str	r7, [r5, r2]
  349820:	4682      	mov	sl, r0
  349822:	4691      	mov	r9, r2
  349824:	20f8      	movs	r0, #248
  349826:	26ec      	movs	r6, #236
  349828:	22fa      	movs	r2, #250
  34982a:	0076      	lsls	r6, r6, #1
  34982c:	0041      	lsls	r1, r0, #1
  34982e:	0112      	lsls	r2, r2, #4
  349830:	51ab      	str	r3, [r5, r6]
  349832:	506a      	str	r2, [r5, r1]
  349834:	9200      	str	r2, [sp, #0]
  349836:	6023      	str	r3, [r4, #0]
  349838:	464b      	mov	r3, r9
  34983a:	58ea      	ldr	r2, [r5, r3]
  34983c:	23f0      	movs	r3, #240
  34983e:	005b      	lsls	r3, r3, #1
  349840:	6062      	str	r2, [r4, #4]
  349842:	50ea      	str	r2, [r5, r3]
  349844:	2301      	movs	r3, #1
  349846:	425b      	negs	r3, r3
  349848:	6123      	str	r3, [r4, #16]
  34984a:	2001      	movs	r0, #1
  34984c:	23ca      	movs	r3, #202
  34984e:	6160      	str	r0, [r4, #20]
  349850:	005b      	lsls	r3, r3, #1
  349852:	58ea      	ldr	r2, [r5, r3]
  349854:	468b      	mov	fp, r1
  349856:	2183      	movs	r1, #131
  349858:	60e2      	str	r2, [r4, #12]
  34985a:	4680      	mov	r8, r0
  34985c:	0089      	lsls	r1, r1, #2
  34985e:	58e8      	ldr	r0, [r5, r3]
  349860:	9101      	str	r1, [sp, #4]
  349862:	f735 ea96 	blx	27ed90 <_stack+0x1fed90>
  349866:	9a01      	ldr	r2, [sp, #4]
  349868:	23ba      	movs	r3, #186
  34986a:	009b      	lsls	r3, r3, #2
  34986c:	50a8      	str	r0, [r5, r2]
  34986e:	4640      	mov	r0, r8
  349870:	4a78      	ldr	r2, [pc, #480]	(349a54 <_ZN7Vehicle14InitF450SoundsEv+0x274>)
  349872:	54e0      	strb	r0, [r4, r3]
  349874:	23bb      	movs	r3, #187
  349876:	009b      	lsls	r3, r3, #2
  349878:	50e2      	str	r2, [r4, r3]
  34987a:	23ae      	movs	r3, #174
  34987c:	005b      	lsls	r3, r3, #1
  34987e:	2204      	movs	r2, #4
  349880:	4975      	ldr	r1, [pc, #468]	(349a58 <_ZN7Vehicle14InitF450SoundsEv+0x278>)
  349882:	50e2      	str	r2, [r4, r3]
  349884:	23c0      	movs	r3, #192
  349886:	005b      	lsls	r3, r3, #1
  349888:	4a74      	ldr	r2, [pc, #464]	(349a5c <_ZN7Vehicle14InitF450SoundsEv+0x27c>)
  34988a:	50e1      	str	r1, [r4, r3]
  34988c:	23b0      	movs	r3, #176
  34988e:	005b      	lsls	r3, r3, #1
  349890:	50e2      	str	r2, [r4, r3]
  349892:	23b2      	movs	r3, #178
  349894:	005b      	lsls	r3, r3, #1
  349896:	3a02      	subs	r2, #2
  349898:	50e2      	str	r2, [r4, r3]
  34989a:	23b4      	movs	r3, #180
  34989c:	005b      	lsls	r3, r3, #1
  34989e:	3201      	adds	r2, #1
  3498a0:	50e2      	str	r2, [r4, r3]
  3498a2:	23b6      	movs	r3, #182
  3498a4:	005b      	lsls	r3, r3, #1
  3498a6:	3a02      	subs	r2, #2
  3498a8:	50e2      	str	r2, [r4, r3]
  3498aa:	23c2      	movs	r3, #194
  3498ac:	005b      	lsls	r3, r3, #1
  3498ae:	3243      	adds	r2, #67
  3498b0:	50e2      	str	r2, [r4, r3]
  3498b2:	23c4      	movs	r3, #196
  3498b4:	229b      	movs	r2, #155
  3498b6:	005b      	lsls	r3, r3, #1
  3498b8:	0112      	lsls	r2, r2, #4
  3498ba:	50e2      	str	r2, [r4, r3]
  3498bc:	4a68      	ldr	r2, [pc, #416]	(349a60 <_ZN7Vehicle14InitF450SoundsEv+0x280>)
  3498be:	23c6      	movs	r3, #198
  3498c0:	4868      	ldr	r0, [pc, #416]	(349a64 <_ZN7Vehicle14InitF450SoundsEv+0x284>)
  3498c2:	005b      	lsls	r3, r3, #1
  3498c4:	50e2      	str	r2, [r4, r3]
  3498c6:	23c8      	movs	r3, #200
  3498c8:	005b      	lsls	r3, r3, #1
  3498ca:	50e0      	str	r0, [r4, r3]
  3498cc:	23d2      	movs	r3, #210
  3498ce:	4652      	mov	r2, sl
  3498d0:	4965      	ldr	r1, [pc, #404]	(349a68 <_ZN7Vehicle14InitF450SoundsEv+0x288>)
  3498d2:	005b      	lsls	r3, r3, #1
  3498d4:	50e2      	str	r2, [r4, r3]
  3498d6:	23d4      	movs	r3, #212
  3498d8:	005b      	lsls	r3, r3, #1
  3498da:	4a64      	ldr	r2, [pc, #400]	(349a6c <_ZN7Vehicle14InitF450SoundsEv+0x28c>)
  3498dc:	50e1      	str	r1, [r4, r3]
  3498de:	23d6      	movs	r3, #214
  3498e0:	005b      	lsls	r3, r3, #1
  3498e2:	50e2      	str	r2, [r4, r3]
  3498e4:	4a62      	ldr	r2, [pc, #392]	(349a70 <_ZN7Vehicle14InitF450SoundsEv+0x290>)
  3498e6:	23d8      	movs	r3, #216
  3498e8:	005b      	lsls	r3, r3, #1
  3498ea:	50e2      	str	r2, [r4, r3]
  3498ec:	4a61      	ldr	r2, [pc, #388]	(349a74 <_ZN7Vehicle14InitF450SoundsEv+0x294>)
  3498ee:	23e2      	movs	r3, #226
  3498f0:	005b      	lsls	r3, r3, #1
  3498f2:	50e2      	str	r2, [r4, r3]
  3498f4:	4a60      	ldr	r2, [pc, #384]	(349a78 <_ZN7Vehicle14InitF450SoundsEv+0x298>)
  3498f6:	23e4      	movs	r3, #228
  3498f8:	005b      	lsls	r3, r3, #1
  3498fa:	50e2      	str	r2, [r4, r3]
  3498fc:	4a54      	ldr	r2, [pc, #336]	(349a50 <_ZN7Vehicle14InitF450SoundsEv+0x270>)
  3498fe:	23e6      	movs	r3, #230
  349900:	005b      	lsls	r3, r3, #1
  349902:	50e2      	str	r2, [r4, r3]
  349904:	59aa      	ldr	r2, [r5, r6]
  349906:	23e8      	movs	r3, #232
  349908:	005b      	lsls	r3, r3, #1
  34990a:	50e2      	str	r2, [r4, r3]
  34990c:	22f2      	movs	r2, #242
  34990e:	468c      	mov	ip, r1
  349910:	0052      	lsls	r2, r2, #1
  349912:	2105      	movs	r1, #5
  349914:	50a1      	str	r1, [r4, r2]
  349916:	4950      	ldr	r1, [pc, #320]	(349a58 <_ZN7Vehicle14InitF450SoundsEv+0x278>)
  349918:	2282      	movs	r2, #130
  34991a:	0092      	lsls	r2, r2, #2
  34991c:	50a1      	str	r1, [r4, r2]
  34991e:	4957      	ldr	r1, [pc, #348]	(349a7c <_ZN7Vehicle14InitF450SoundsEv+0x29c>)
  349920:	22f4      	movs	r2, #244
  349922:	0052      	lsls	r2, r2, #1
  349924:	50a1      	str	r1, [r4, r2]
  349926:	4a56      	ldr	r2, [pc, #344]	(349a80 <_ZN7Vehicle14InitF450SoundsEv+0x2a0>)
  349928:	4649      	mov	r1, r9
  34992a:	5062      	str	r2, [r4, r1]
  34992c:	4659      	mov	r1, fp
  34992e:	3a02      	subs	r2, #2
  349930:	5062      	str	r2, [r4, r1]
  349932:	22fa      	movs	r2, #250
  349934:	21cf      	movs	r1, #207
  349936:	0052      	lsls	r2, r2, #1
  349938:	00c9      	lsls	r1, r1, #3
  34993a:	50a1      	str	r1, [r4, r2]
  34993c:	4951      	ldr	r1, [pc, #324]	(349a84 <_ZN7Vehicle14InitF450SoundsEv+0x2a4>)
  34993e:	22fc      	movs	r2, #252
  349940:	0052      	lsls	r2, r2, #1
  349942:	50a1      	str	r1, [r4, r2]
  349944:	9a01      	ldr	r2, [sp, #4]
  349946:	21d9      	movs	r1, #217
  349948:	00c9      	lsls	r1, r1, #3
  34994a:	50a7      	str	r7, [r4, r2]
  34994c:	2284      	movs	r2, #132
  34994e:	0092      	lsls	r2, r2, #2
  349950:	50a1      	str	r1, [r4, r2]
  349952:	494d      	ldr	r1, [pc, #308]	(349a88 <_ZN7Vehicle14InitF450SoundsEv+0x2a8>)
  349954:	2285      	movs	r2, #133
  349956:	0092      	lsls	r2, r2, #2
  349958:	50a1      	str	r1, [r4, r2]
  34995a:	494c      	ldr	r1, [pc, #304]	(349a8c <_ZN7Vehicle14InitF450SoundsEv+0x2ac>)
  34995c:	2286      	movs	r2, #134
  34995e:	0092      	lsls	r2, r2, #2
  349960:	50a1      	str	r1, [r4, r2]
  349962:	2287      	movs	r2, #135
  349964:	0092      	lsls	r2, r2, #2
  349966:	50a0      	str	r0, [r4, r2]
  349968:	228b      	movs	r2, #139
  34996a:	4650      	mov	r0, sl
  34996c:	0092      	lsls	r2, r2, #2
  34996e:	50a0      	str	r0, [r4, r2]
  349970:	228c      	movs	r2, #140
  349972:	0092      	lsls	r2, r2, #2
  349974:	4946      	ldr	r1, [pc, #280]	(349a90 <_ZN7Vehicle14InitF450SoundsEv+0x2b0>)
  349976:	50a7      	str	r7, [r4, r2]
  349978:	228d      	movs	r2, #141
  34997a:	0092      	lsls	r2, r2, #2
  34997c:	50a1      	str	r1, [r4, r2]
  34997e:	218e      	movs	r1, #142
  349980:	22af      	movs	r2, #175
  349982:	0112      	lsls	r2, r2, #4
  349984:	0089      	lsls	r1, r1, #2
  349986:	5062      	str	r2, [r4, r1]
  349988:	9800      	ldr	r0, [sp, #0]
  34998a:	218f      	movs	r1, #143
  34998c:	0089      	lsls	r1, r1, #2
  34998e:	5060      	str	r0, [r4, r1]
  349990:	2193      	movs	r1, #147
  349992:	4660      	mov	r0, ip
  349994:	0089      	lsls	r1, r1, #2
  349996:	5060      	str	r0, [r4, r1]
  349998:	2194      	movs	r1, #148
  34999a:	2096      	movs	r0, #150
  34999c:	0089      	lsls	r1, r1, #2
  34999e:	0100      	lsls	r0, r0, #4
  3499a0:	5060      	str	r0, [r4, r1]
  3499a2:	483c      	ldr	r0, [pc, #240]	(349a94 <_ZN7Vehicle14InitF450SoundsEv+0x2b4>)
  3499a4:	2195      	movs	r1, #149
  3499a6:	0089      	lsls	r1, r1, #2
  3499a8:	5060      	str	r0, [r4, r1]
  3499aa:	483b      	ldr	r0, [pc, #236]	(349a98 <_ZN7Vehicle14InitF450SoundsEv+0x2b8>)
  3499ac:	2196      	movs	r1, #150
  3499ae:	0089      	lsls	r1, r1, #2
  3499b0:	5060      	str	r0, [r4, r1]
  3499b2:	59a8      	ldr	r0, [r5, r6]
  3499b4:	2197      	movs	r1, #151
  3499b6:	0089      	lsls	r1, r1, #2
  3499b8:	5060      	str	r0, [r4, r1]
  3499ba:	219b      	movs	r1, #155
  3499bc:	4640      	mov	r0, r8
  3499be:	0089      	lsls	r1, r1, #2
  3499c0:	5460      	strb	r0, [r4, r1]
  3499c2:	4936      	ldr	r1, [pc, #216]	(349a9c <_ZN7Vehicle14InitF450SoundsEv+0x2bc>)
  3499c4:	5460      	strb	r0, [r4, r1]
  3499c6:	3101      	adds	r1, #1
  3499c8:	5460      	strb	r0, [r4, r1]
  3499ca:	219c      	movs	r1, #156
  3499cc:	20d0      	movs	r0, #208
  3499ce:	0089      	lsls	r1, r1, #2
  3499d0:	00c0      	lsls	r0, r0, #3
  3499d2:	5060      	str	r0, [r4, r1]
  3499d4:	4832      	ldr	r0, [pc, #200]	(349aa0 <_ZN7Vehicle14InitF450SoundsEv+0x2c0>)
  3499d6:	219d      	movs	r1, #157
  3499d8:	0089      	lsls	r1, r1, #2
  3499da:	5060      	str	r0, [r4, r1]
  3499dc:	219f      	movs	r1, #159
  3499de:	20fa      	movs	r0, #250
  3499e0:	0089      	lsls	r1, r1, #2
  3499e2:	00c0      	lsls	r0, r0, #3
  3499e4:	5060      	str	r0, [r4, r1]
  3499e6:	219e      	movs	r1, #158
  3499e8:	0089      	lsls	r1, r1, #2
  3499ea:	5062      	str	r2, [r4, r1]
  3499ec:	22a0      	movs	r2, #160
  3499ee:	0092      	lsls	r2, r2, #2
  3499f0:	492c      	ldr	r1, [pc, #176]	(349aa4 <_ZN7Vehicle14InitF450SoundsEv+0x2c4>)
  3499f2:	50a7      	str	r7, [r4, r2]
  3499f4:	22a1      	movs	r2, #161
  3499f6:	0092      	lsls	r2, r2, #2
  3499f8:	50a1      	str	r1, [r4, r2]
  3499fa:	22a2      	movs	r2, #162
  3499fc:	4641      	mov	r1, r8
  3499fe:	0092      	lsls	r2, r2, #2
  349a00:	54a1      	strb	r1, [r4, r2]
  349a02:	4929      	ldr	r1, [pc, #164]	(349aa8 <_ZN7Vehicle14InitF450SoundsEv+0x2c8>)
  349a04:	22a3      	movs	r2, #163
  349a06:	0092      	lsls	r2, r2, #2
  349a08:	4813      	ldr	r0, [pc, #76]	(349a58 <_ZN7Vehicle14InitF450SoundsEv+0x278>)
  349a0a:	50a1      	str	r1, [r4, r2]
  349a0c:	22a4      	movs	r2, #164
  349a0e:	0092      	lsls	r2, r2, #2
  349a10:	50a0      	str	r0, [r4, r2]
  349a12:	22a5      	movs	r2, #165
  349a14:	4651      	mov	r1, sl
  349a16:	0092      	lsls	r2, r2, #2
  349a18:	54a1      	strb	r1, [r4, r2]
  349a1a:	22a8      	movs	r2, #168
  349a1c:	0092      	lsls	r2, r2, #2
  349a1e:	54a1      	strb	r1, [r4, r2]
  349a20:	58e8      	ldr	r0, [r5, r3]
  349a22:	1c21      	adds	r1, r4, #0
  349a24:	f021 fd12 	bl	36b44c <_ZN9CarSounds4InitEP16CarSoundSettings>
  349a28:	1c20      	adds	r0, r4, #0
  349a2a:	f021 ff9d 	bl	36b968 <_ZN16CarSoundSettingsD1Ev>
  349a2e:	1c20      	adds	r0, r4, #0
  349a30:	f737 fcf8 	bl	281424 <_ZdlPv>
  349a34:	b003      	add	sp, #12
  349a36:	bc3c      	pop	{r2, r3, r4, r5}
  349a38:	4690      	mov	r8, r2
  349a3a:	4699      	mov	r9, r3
  349a3c:	46a2      	mov	sl, r4
  349a3e:	46ab      	mov	fp, r5
  349a40:	bdf0      	pop	{r4, r5, r6, r7, pc}
  349a42:	46c0      	nop			(mov r8, r8)
  349a44:	0032a392 	.word	0x0032a392
  349a48:	fff4eccc 	.word	0xfff4eccc
  349a4c:	000017b3 	.word	0x000017b3
  349a50:	00001388 	.word	0x00001388
  349a54:	3dcccccd 	.word	0x3dcccccd
  349a58:	42c80000 	.word	0x42c80000
  349a5c:	0000067d 	.word	0x0000067d
  349a60:	00001019 	.word	0x00001019
  349a64:	00001b58 	.word	0x00001b58
  349a68:	000005dc 	.word	0x000005dc
  349a6c:	00000a5a 	.word	0x00000a5a
  349a70:	0000109a 	.word	0x0000109a
  349a74:	00000866 	.word	0x00000866
  349a78:	00000d48 	.word	0x00000d48
  349a7c:	00000675 	.word	0x00000675
  349a80:	00000679 	.word	0x00000679
  349a84:	00000676 	.word	0x00000676
  349a88:	000009c4 	.word	0x000009c4
  349a8c:	00000c8d 	.word	0x00000c8d
  349a90:	0000073a 	.word	0x0000073a
  349a94:	00000ce4 	.word	0x00000ce4
  349a98:	00001194 	.word	0x00001194
  349a9c:	0000026d 	.word	0x0000026d
  349aa0:	41c80000 	.word	0x41c80000
  349aa4:	00000ed8 	.word	0x00000ed8
  349aa8:	0000067e 	.word	0x0000067e
