/* _ZN9Character11applyDamageEiiP11LevelObject
 * Character::applyDamage(int, int, LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68162
 * Address: 0x003168b5  Size: 0x27c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68162
 * Status: analysis listing
 */

003168b4 <_ZN9Character11applyDamageEiiP11LevelObject>:
  3168b4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3168b6:	4647      	mov	r7, r8
  3168b8:	b480      	push	{r7}
  3168ba:	4d93      	ldr	r5, [pc, #588]	(316b08 <_ZN9Character11applyDamageEiiP11LevelObject+0x254>)
  3168bc:	1c04      	adds	r4, r0, #0
  3168be:	4688      	mov	r8, r1
  3168c0:	447d      	add	r5, pc
  3168c2:	1c16      	adds	r6, r2, #0
  3168c4:	1c1f      	adds	r7, r3, #0
  3168c6:	f7f5 fdc3 	bl	30c450 <_ZNK9Character8isPlayerEv>
  3168ca:	2800      	cmp	r0, #0
  3168cc:	d016      	beq.n	3168fc <_ZN9Character11applyDamageEiiP11LevelObject+0x48>
  3168ce:	1c20      	adds	r0, r4, #0
  3168d0:	f777 ff3e 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  3168d4:	2301      	movs	r3, #1
  3168d6:	4058      	eors	r0, r3
  3168d8:	4b8c      	ldr	r3, [pc, #560]	(316b0c <_ZN9Character11applyDamageEiiP11LevelObject+0x258>)
  3168da:	0600      	lsls	r0, r0, #24
  3168dc:	0e00      	lsrs	r0, r0, #24
  3168de:	54e0      	strb	r0, [r4, r3]
  3168e0:	2800      	cmp	r0, #0
  3168e2:	d115      	bne.n	316910 <_ZN9Character11applyDamageEiiP11LevelObject+0x5c>
  3168e4:	f00c fe8e 	bl	323604 <_ZN4Lock11getInstanceEv>
  3168e8:	6843      	ldr	r3, [r0, #4]
  3168ea:	429c      	cmp	r4, r3
  3168ec:	d100      	bne.n	3168f0 <_ZN9Character11applyDamageEiiP11LevelObject+0x3c>
  3168ee:	e106      	b.n	316afe <_ZN9Character11applyDamageEiiP11LevelObject+0x24a>
  3168f0:	2e09      	cmp	r6, #9
  3168f2:	d907      	bls.n	316904 <_ZN9Character11applyDamageEiiP11LevelObject+0x50>
  3168f4:	2001      	movs	r0, #1
  3168f6:	bc04      	pop	{r2}
  3168f8:	4690      	mov	r8, r2
  3168fa:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3168fc:	88a3      	ldrh	r3, [r4, #4]
  3168fe:	0759      	lsls	r1, r3, #29
  316900:	d5f8      	bpl.n	3168f4 <_ZN9Character11applyDamageEiiP11LevelObject+0x40>
  316902:	e7e4      	b.n	3168ce <_ZN9Character11applyDamageEiiP11LevelObject+0x1a>
  316904:	4b82      	ldr	r3, [pc, #520]	(316b10 <_ZN9Character11applyDamageEiiP11LevelObject+0x25c>)
  316906:	00b6      	lsls	r6, r6, #2
  316908:	18eb      	adds	r3, r5, r3
  31690a:	599a      	ldr	r2, [r3, r6]
  31690c:	18d3      	adds	r3, r2, r3
  31690e:	469f      	mov	pc, r3
  316910:	4b80      	ldr	r3, [pc, #512]	(316b14 <_ZN9Character11applyDamageEiiP11LevelObject+0x260>)
  316912:	58eb      	ldr	r3, [r5, r3]
  316914:	681a      	ldr	r2, [r3, #0]
  316916:	1d13      	adds	r3, r2, #4
  316918:	1e51      	subs	r1, r2, #1
  31691a:	418a      	sbcs	r2, r1
  31691c:	4252      	negs	r2, r2
  31691e:	4013      	ands	r3, r2
  316920:	42bb      	cmp	r3, r7
  316922:	d1df      	bne.n	3168e4 <_ZN9Character11applyDamageEiiP11LevelObject+0x30>
  316924:	1c20      	adds	r0, r4, #0
  316926:	f7f5 fd8d 	bl	30c444 <_ZNK9Character14canFightPlayerEv>
  31692a:	2800      	cmp	r0, #0
  31692c:	d0da      	beq.n	3168e4 <_ZN9Character11applyDamageEiiP11LevelObject+0x30>
  31692e:	4b7a      	ldr	r3, [pc, #488]	(316b18 <_ZN9Character11applyDamageEiiP11LevelObject+0x264>)
  316930:	2201      	movs	r2, #1
  316932:	54e2      	strb	r2, [r4, r3]
  316934:	e7d6      	b.n	3168e4 <_ZN9Character11applyDamageEiiP11LevelObject+0x30>
  316936:	23af      	movs	r3, #175
  316938:	00db      	lsls	r3, r3, #3
  31693a:	58e2      	ldr	r2, [r4, r3]
  31693c:	4641      	mov	r1, r8
  31693e:	1a52      	subs	r2, r2, r1
  316940:	50e2      	str	r2, [r4, r3]
  316942:	2f00      	cmp	r7, #0
  316944:	d100      	bne.n	316948 <_ZN9Character11applyDamageEiiP11LevelObject+0x94>
  316946:	e0d8      	b.n	316afa <_ZN9Character11applyDamageEiiP11LevelObject+0x246>
  316948:	69fb      	ldr	r3, [r7, #28]
  31694a:	2b00      	cmp	r3, #0
  31694c:	d100      	bne.n	316950 <_ZN9Character11applyDamageEiiP11LevelObject+0x9c>
  31694e:	e0d4      	b.n	316afa <_ZN9Character11applyDamageEiiP11LevelObject+0x246>
  316950:	1c38      	adds	r0, r7, #0
  316952:	f786 ff75 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  316956:	2800      	cmp	r0, #0
  316958:	d100      	bne.n	31695c <_ZN9Character11applyDamageEiiP11LevelObject+0xa8>
  31695a:	e0ce      	b.n	316afa <_ZN9Character11applyDamageEiiP11LevelObject+0x246>
  31695c:	23bc      	movs	r3, #188
  31695e:	00db      	lsls	r3, r3, #3
  316960:	58fb      	ldr	r3, [r7, r3]
  316962:	2b00      	cmp	r3, #0
  316964:	d100      	bne.n	316968 <_ZN9Character11applyDamageEiiP11LevelObject+0xb4>
  316966:	e0c8      	b.n	316afa <_ZN9Character11applyDamageEiiP11LevelObject+0x246>
  316968:	4b6a      	ldr	r3, [pc, #424]	(316b14 <_ZN9Character11applyDamageEiiP11LevelObject+0x260>)
  31696a:	58eb      	ldr	r3, [r5, r3]
  31696c:	681b      	ldr	r3, [r3, #0]
  31696e:	2b00      	cmp	r3, #0
  316970:	d003      	beq.n	31697a <_ZN9Character11applyDamageEiiP11LevelObject+0xc6>
  316972:	3304      	adds	r3, #4
  316974:	429f      	cmp	r7, r3
  316976:	d100      	bne.n	31697a <_ZN9Character11applyDamageEiiP11LevelObject+0xc6>
  316978:	e0bf      	b.n	316afa <_ZN9Character11applyDamageEiiP11LevelObject+0x246>
  31697a:	2200      	movs	r2, #0
  31697c:	4b67      	ldr	r3, [pc, #412]	(316b1c <_ZN9Character11applyDamageEiiP11LevelObject+0x268>)
  31697e:	1c20      	adds	r0, r4, #0
  316980:	54e2      	strb	r2, [r4, r3]
  316982:	f777 fee5 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  316986:	2800      	cmp	r0, #0
  316988:	d0b4      	beq.n	3168f4 <_ZN9Character11applyDamageEiiP11LevelObject+0x40>
  31698a:	e063      	b.n	316a54 <_ZN9Character11applyDamageEiiP11LevelObject+0x1a0>
  31698c:	f76b fd3c 	bl	282408 <_ZN11Application11GetInstanceEv>
  316990:	4b63      	ldr	r3, [pc, #396]	(316b20 <_ZN9Character11applyDamageEiiP11LevelObject+0x26c>)
  316992:	58c3      	ldr	r3, [r0, r3]
  316994:	6a18      	ldr	r0, [r3, #32]
  316996:	6803      	ldr	r3, [r0, #0]
  316998:	691b      	ldr	r3, [r3, #16]
  31699a:	4798      	blx	r3
  31699c:	23b0      	movs	r3, #176
  31699e:	00db      	lsls	r3, r3, #3
  3169a0:	58e2      	ldr	r2, [r4, r3]
  3169a2:	21fa      	movs	r1, #250
  3169a4:	0089      	lsls	r1, r1, #2
  3169a6:	1852      	adds	r2, r2, r1
  3169a8:	4290      	cmp	r0, r2
  3169aa:	d3a3      	bcc.n	3168f4 <_ZN9Character11applyDamageEiiP11LevelObject+0x40>
  3169ac:	22af      	movs	r2, #175
  3169ae:	00d2      	lsls	r2, r2, #3
  3169b0:	58a1      	ldr	r1, [r4, r2]
  3169b2:	50e0      	str	r0, [r4, r3]
  3169b4:	390a      	subs	r1, #10
  3169b6:	50a1      	str	r1, [r4, r2]
  3169b8:	e79c      	b.n	3168f4 <_ZN9Character11applyDamageEiiP11LevelObject+0x40>
  3169ba:	23af      	movs	r3, #175
  3169bc:	00db      	lsls	r3, r3, #3
  3169be:	2200      	movs	r2, #0
  3169c0:	50e2      	str	r2, [r4, r3]
  3169c2:	1c20      	adds	r0, r4, #0
  3169c4:	f7f5 fd44 	bl	30c450 <_ZNK9Character8isPlayerEv>
  3169c8:	2800      	cmp	r0, #0
  3169ca:	d100      	bne.n	3169ce <_ZN9Character11applyDamageEiiP11LevelObject+0x11a>
  3169cc:	e792      	b.n	3168f4 <_ZN9Character11applyDamageEiiP11LevelObject+0x40>
  3169ce:	f7f2 f9db 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  3169d2:	f7f0 f9c1 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  3169d6:	2800      	cmp	r0, #0
  3169d8:	d000      	beq.n	3169dc <_ZN9Character11applyDamageEiiP11LevelObject+0x128>
  3169da:	e78b      	b.n	3168f4 <_ZN9Character11applyDamageEiiP11LevelObject+0x40>
  3169dc:	4b51      	ldr	r3, [pc, #324]	(316b24 <_ZN9Character11applyDamageEiiP11LevelObject+0x270>)
  3169de:	58eb      	ldr	r3, [r5, r3]
  3169e0:	6818      	ldr	r0, [r3, #0]
  3169e2:	f7b6 fdf1 	bl	2cd5c8 <_ZN18AchievementManager17recordFallToDeathEv>
  3169e6:	e785      	b.n	3168f4 <_ZN9Character11applyDamageEiiP11LevelObject+0x40>
  3169e8:	f76b fd0e 	bl	282408 <_ZN11Application11GetInstanceEv>
  3169ec:	4b4c      	ldr	r3, [pc, #304]	(316b20 <_ZN9Character11applyDamageEiiP11LevelObject+0x26c>)
  3169ee:	58c3      	ldr	r3, [r0, r3]
  3169f0:	6a18      	ldr	r0, [r3, #32]
  3169f2:	6803      	ldr	r3, [r0, #0]
  3169f4:	691b      	ldr	r3, [r3, #16]
  3169f6:	4798      	blx	r3
  3169f8:	23b0      	movs	r3, #176
  3169fa:	00db      	lsls	r3, r3, #3
  3169fc:	58e2      	ldr	r2, [r4, r3]
  3169fe:	32c8      	adds	r2, #200
  316a00:	4290      	cmp	r0, r2
  316a02:	d200      	bcs.n	316a06 <_ZN9Character11applyDamageEiiP11LevelObject+0x152>
  316a04:	e776      	b.n	3168f4 <_ZN9Character11applyDamageEiiP11LevelObject+0x40>
  316a06:	22af      	movs	r2, #175
  316a08:	00d2      	lsls	r2, r2, #3
  316a0a:	58a1      	ldr	r1, [r4, r2]
  316a0c:	50e0      	str	r0, [r4, r3]
  316a0e:	1c20      	adds	r0, r4, #0
  316a10:	3901      	subs	r1, #1
  316a12:	50a1      	str	r1, [r4, r2]
  316a14:	211c      	movs	r1, #28
  316a16:	f7f6 fdcb 	bl	30d5b0 <_ZN9Character5shoutEi>
  316a1a:	e76b      	b.n	3168f4 <_ZN9Character11applyDamageEiiP11LevelObject+0x40>
  316a1c:	f76b fcf4 	bl	282408 <_ZN11Application11GetInstanceEv>
  316a20:	4b3f      	ldr	r3, [pc, #252]	(316b20 <_ZN9Character11applyDamageEiiP11LevelObject+0x26c>)
  316a22:	25b0      	movs	r5, #176
  316a24:	00ed      	lsls	r5, r5, #3
  316a26:	58c3      	ldr	r3, [r0, r3]
  316a28:	6a18      	ldr	r0, [r3, #32]
  316a2a:	6803      	ldr	r3, [r0, #0]
  316a2c:	691b      	ldr	r3, [r3, #16]
  316a2e:	4798      	blx	r3
  316a30:	5963      	ldr	r3, [r4, r5]
  316a32:	1c06      	adds	r6, r0, #0
  316a34:	33c8      	adds	r3, #200
  316a36:	4298      	cmp	r0, r3
  316a38:	d30c      	bcc.n	316a54 <_ZN9Character11applyDamageEiiP11LevelObject+0x1a0>
  316a3a:	23af      	movs	r3, #175
  316a3c:	00db      	lsls	r3, r3, #3
  316a3e:	58e2      	ldr	r2, [r4, r3]
  316a40:	1c20      	adds	r0, r4, #0
  316a42:	210a      	movs	r1, #10
  316a44:	3a0a      	subs	r2, #10
  316a46:	50e2      	str	r2, [r4, r3]
  316a48:	6822      	ldr	r2, [r4, #0]
  316a4a:	23b2      	movs	r3, #178
  316a4c:	005b      	lsls	r3, r3, #1
  316a4e:	58d3      	ldr	r3, [r2, r3]
  316a50:	4798      	blx	r3
  316a52:	5166      	str	r6, [r4, r5]
  316a54:	4b2d      	ldr	r3, [pc, #180]	(316b0c <_ZN9Character11applyDamageEiiP11LevelObject+0x258>)
  316a56:	2200      	movs	r2, #0
  316a58:	54e2      	strb	r2, [r4, r3]
  316a5a:	e74b      	b.n	3168f4 <_ZN9Character11applyDamageEiiP11LevelObject+0x40>
  316a5c:	23af      	movs	r3, #175
  316a5e:	00db      	lsls	r3, r3, #3
  316a60:	58e2      	ldr	r2, [r4, r3]
  316a62:	4641      	mov	r1, r8
  316a64:	1c20      	adds	r0, r4, #0
  316a66:	1a52      	subs	r2, r2, r1
  316a68:	50e2      	str	r2, [r4, r3]
  316a6a:	6822      	ldr	r2, [r4, #0]
  316a6c:	23b2      	movs	r3, #178
  316a6e:	005b      	lsls	r3, r3, #1
  316a70:	58d3      	ldr	r3, [r2, r3]
  316a72:	4798      	blx	r3
  316a74:	4b2c      	ldr	r3, [pc, #176]	(316b28 <_ZN9Character11applyDamageEiiP11LevelObject+0x274>)
  316a76:	2201      	movs	r2, #1
  316a78:	1c38      	adds	r0, r7, #0
  316a7a:	54e2      	strb	r2, [r4, r3]
  316a7c:	f786 fee0 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  316a80:	4b26      	ldr	r3, [pc, #152]	(316b1c <_ZN9Character11applyDamageEiiP11LevelObject+0x268>)
  316a82:	54e0      	strb	r0, [r4, r3]
  316a84:	e736      	b.n	3168f4 <_ZN9Character11applyDamageEiiP11LevelObject+0x40>
  316a86:	23af      	movs	r3, #175
  316a88:	00db      	lsls	r3, r3, #3
  316a8a:	58e2      	ldr	r2, [r4, r3]
  316a8c:	4641      	mov	r1, r8
  316a8e:	1a52      	subs	r2, r2, r1
  316a90:	50e2      	str	r2, [r4, r3]
  316a92:	e72f      	b.n	3168f4 <_ZN9Character11applyDamageEiiP11LevelObject+0x40>
  316a94:	23af      	movs	r3, #175
  316a96:	00db      	lsls	r3, r3, #3
  316a98:	58e2      	ldr	r2, [r4, r3]
  316a9a:	4641      	mov	r1, r8
  316a9c:	1a52      	subs	r2, r2, r1
  316a9e:	50e2      	str	r2, [r4, r3]
  316aa0:	4b1e      	ldr	r3, [pc, #120]	(316b1c <_ZN9Character11applyDamageEiiP11LevelObject+0x268>)
  316aa2:	2201      	movs	r2, #1
  316aa4:	54e2      	strb	r2, [r4, r3]
  316aa6:	e725      	b.n	3168f4 <_ZN9Character11applyDamageEiiP11LevelObject+0x40>
  316aa8:	6822      	ldr	r2, [r4, #0]
  316aaa:	23b2      	movs	r3, #178
  316aac:	005b      	lsls	r3, r3, #1
  316aae:	58d3      	ldr	r3, [r2, r3]
  316ab0:	1c20      	adds	r0, r4, #0
  316ab2:	4641      	mov	r1, r8
  316ab4:	4798      	blx	r3
  316ab6:	23af      	movs	r3, #175
  316ab8:	00db      	lsls	r3, r3, #3
  316aba:	58e2      	ldr	r2, [r4, r3]
  316abc:	1a10      	subs	r0, r2, r0
  316abe:	4a1a      	ldr	r2, [pc, #104]	(316b28 <_ZN9Character11applyDamageEiiP11LevelObject+0x274>)
  316ac0:	50e0      	str	r0, [r4, r3]
  316ac2:	2301      	movs	r3, #1
  316ac4:	54a3      	strb	r3, [r4, r2]
  316ac6:	3a57      	subs	r2, #87
  316ac8:	3aff      	subs	r2, #255
  316aca:	54a3      	strb	r3, [r4, r2]
  316acc:	1c20      	adds	r0, r4, #0
  316ace:	f777 fe3f 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  316ad2:	2800      	cmp	r0, #0
  316ad4:	d000      	beq.n	316ad8 <_ZN9Character11applyDamageEiiP11LevelObject+0x224>
  316ad6:	e70d      	b.n	3168f4 <_ZN9Character11applyDamageEiiP11LevelObject+0x40>
  316ad8:	6822      	ldr	r2, [r4, #0]
  316ada:	23cc      	movs	r3, #204
  316adc:	1c20      	adds	r0, r4, #0
  316ade:	58d3      	ldr	r3, [r2, r3]
  316ae0:	210d      	movs	r1, #13
  316ae2:	4798      	blx	r3
  316ae4:	e706      	b.n	3168f4 <_ZN9Character11applyDamageEiiP11LevelObject+0x40>
  316ae6:	4b11      	ldr	r3, [pc, #68]	(316b2c <_ZN9Character11applyDamageEiiP11LevelObject+0x278>)
  316ae8:	58e3      	ldr	r3, [r4, r3]
  316aea:	02da      	lsls	r2, r3, #11
  316aec:	d500      	bpl.n	316af0 <_ZN9Character11applyDamageEiiP11LevelObject+0x23c>
  316aee:	e701      	b.n	3168f4 <_ZN9Character11applyDamageEiiP11LevelObject+0x40>
  316af0:	23af      	movs	r3, #175
  316af2:	00db      	lsls	r3, r3, #3
  316af4:	2200      	movs	r2, #0
  316af6:	50e2      	str	r2, [r4, r3]
  316af8:	e6fc      	b.n	3168f4 <_ZN9Character11applyDamageEiiP11LevelObject+0x40>
  316afa:	2201      	movs	r2, #1
  316afc:	e73e      	b.n	31697c <_ZN9Character11applyDamageEiiP11LevelObject+0xc8>
  316afe:	f00c fd81 	bl	323604 <_ZN4Lock11getInstanceEv>
  316b02:	f7f7 fcc7 	bl	30e494 <_ZN4Lock7animateEv>
  316b06:	e6f3      	b.n	3168f0 <_ZN9Character11applyDamageEiiP11LevelObject+0x3c>
  316b08:	0035d2c4 	.word	0x0035d2c4
  316b0c:	000005a6 	.word	0x000005a6
  316b10:	fff48f74 	.word	0xfff48f74
  316b14:	00002844 	.word	0x00002844
  316b18:	000005d4 	.word	0x000005d4
  316b1c:	00000451 	.word	0x00000451
  316b20:	000179bc 	.word	0x000179bc
  316b24:	00000950 	.word	0x00000950
  316b28:	000005a7 	.word	0x000005a7
  316b2c:	00000584 	.word	0x00000584
