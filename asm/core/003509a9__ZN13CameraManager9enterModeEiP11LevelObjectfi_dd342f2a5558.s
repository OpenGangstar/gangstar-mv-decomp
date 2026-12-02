/* _ZN13CameraManager9enterModeEiP11LevelObjectfi
 * CameraManager::enterMode(int, LevelObject*, float, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54597
 * Address: 0x003509a9  Size: 0x20c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54597
 * Status: analysis listing
 */

003509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>:
  3509a8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3509aa:	465f      	mov	r7, fp
  3509ac:	4656      	mov	r6, sl
  3509ae:	464d      	mov	r5, r9
  3509b0:	4644      	mov	r4, r8
  3509b2:	b4f0      	push	{r4, r5, r6, r7}
  3509b4:	4d7c      	ldr	r5, [pc, #496]	(350ba8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x200>)
  3509b6:	4699      	mov	r9, r3
  3509b8:	4b7c      	ldr	r3, [pc, #496]	(350bac <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x204>)
  3509ba:	447d      	add	r5, pc
  3509bc:	4690      	mov	r8, r2
  3509be:	58eb      	ldr	r3, [r5, r3]
  3509c0:	1c04      	adds	r4, r0, #0
  3509c2:	b085      	sub	sp, #20
  3509c4:	681a      	ldr	r2, [r3, #0]
  3509c6:	2390      	movs	r3, #144
  3509c8:	1c0e      	adds	r6, r1, #0
  3509ca:	58d0      	ldr	r0, [r2, r3]
  3509cc:	f76c fdb2 	bl	2bd534 <_ZN9HudScreen10resetTouchEv>
  3509d0:	68a0      	ldr	r0, [r4, #8]
  3509d2:	2200      	movs	r2, #0
  3509d4:	2324      	movs	r3, #36
  3509d6:	54e2      	strb	r2, [r4, r3]
  3509d8:	6066      	str	r6, [r4, #4]
  3509da:	2800      	cmp	r0, #0
  3509dc:	d100      	bne.n	3509e0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x38>
  3509de:	e08e      	b.n	350afe <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x156>
  3509e0:	f7ff fada 	bl	34ff98 <_ZNK6Camera11getPositionEv>
  3509e4:	6843      	ldr	r3, [r0, #4]
  3509e6:	6802      	ldr	r2, [r0, #0]
  3509e8:	9302      	str	r3, [sp, #8]
  3509ea:	6880      	ldr	r0, [r0, #8]
  3509ec:	4693      	mov	fp, r2
  3509ee:	9003      	str	r0, [sp, #12]
  3509f0:	68a0      	ldr	r0, [r4, #8]
  3509f2:	f7ff fad3 	bl	34ff9c <_ZNK6Camera9getLookAtEv>
  3509f6:	6842      	ldr	r2, [r0, #4]
  3509f8:	6807      	ldr	r7, [r0, #0]
  3509fa:	9200      	str	r2, [sp, #0]
  3509fc:	6880      	ldr	r0, [r0, #8]
  3509fe:	9001      	str	r0, [sp, #4]
  350a00:	68a0      	ldr	r0, [r4, #8]
  350a02:	6803      	ldr	r3, [r0, #0]
  350a04:	691b      	ldr	r3, [r3, #16]
  350a06:	4798      	blx	r3
  350a08:	6866      	ldr	r6, [r4, #4]
  350a0a:	2301      	movs	r3, #1
  350a0c:	469a      	mov	sl, r3
  350a0e:	2e05      	cmp	r6, #5
  350a10:	d800      	bhi.n	350a14 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x6c>
  350a12:	e06e      	b.n	350af2 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x14a>
  350a14:	68a0      	ldr	r0, [r4, #8]
  350a16:	6803      	ldr	r3, [r0, #0]
  350a18:	4641      	mov	r1, r8
  350a1a:	9a0e      	ldr	r2, [sp, #56]
  350a1c:	685b      	ldr	r3, [r3, #4]
  350a1e:	4798      	blx	r3
  350a20:	4650      	mov	r0, sl
  350a22:	2800      	cmp	r0, #0
  350a24:	d006      	beq.n	350a34 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x8c>
  350a26:	2500      	movs	r5, #0
  350a28:	4648      	mov	r0, r9
  350a2a:	1c29      	adds	r1, r5, #0
  350a2c:	f72d efa6 	blx	27e97c <_stack+0x1fe97c>
  350a30:	2800      	cmp	r0, #0
  350a32:	d16c      	bne.n	350b0e <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x166>
  350a34:	6825      	ldr	r5, [r4, #0]
  350a36:	23a4      	movs	r3, #164
  350a38:	68a0      	ldr	r0, [r4, #8]
  350a3a:	682a      	ldr	r2, [r5, #0]
  350a3c:	58d6      	ldr	r6, [r2, r3]
  350a3e:	f7ff faab 	bl	34ff98 <_ZNK6Camera11getPositionEv>
  350a42:	1c01      	adds	r1, r0, #0
  350a44:	1c28      	adds	r0, r5, #0
  350a46:	47b0      	blx	r6
  350a48:	6825      	ldr	r5, [r4, #0]
  350a4a:	2382      	movs	r3, #130
  350a4c:	005b      	lsls	r3, r3, #1
  350a4e:	682a      	ldr	r2, [r5, #0]
  350a50:	68a0      	ldr	r0, [r4, #8]
  350a52:	58d6      	ldr	r6, [r2, r3]
  350a54:	f7ff faa2 	bl	34ff9c <_ZNK6Camera9getLookAtEv>
  350a58:	1c01      	adds	r1, r0, #0
  350a5a:	1c28      	adds	r0, r5, #0
  350a5c:	47b0      	blx	r6
  350a5e:	68a0      	ldr	r0, [r4, #8]
  350a60:	f7ff fa9a 	bl	34ff98 <_ZNK6Camera11getPositionEv>
  350a64:	6806      	ldr	r6, [r0, #0]
  350a66:	6845      	ldr	r5, [r0, #4]
  350a68:	6887      	ldr	r7, [r0, #8]
  350a6a:	68a0      	ldr	r0, [r4, #8]
  350a6c:	f7ff fa94 	bl	34ff98 <_ZNK6Camera11getPositionEv>
  350a70:	6883      	ldr	r3, [r0, #8]
  350a72:	6801      	ldr	r1, [r0, #0]
  350a74:	6842      	ldr	r2, [r0, #4]
  350a76:	63e3      	str	r3, [r4, #60]
  350a78:	2300      	movs	r3, #0
  350a7a:	62e5      	str	r5, [r4, #44]
  350a7c:	6465      	str	r5, [r4, #68]
  350a7e:	469a      	mov	sl, r3
  350a80:	2501      	movs	r5, #1
  350a82:	64e3      	str	r3, [r4, #76]
  350a84:	4648      	mov	r0, r9
  350a86:	2354      	movs	r3, #84
  350a88:	6361      	str	r1, [r4, #52]
  350a8a:	63a2      	str	r2, [r4, #56]
  350a8c:	54e5      	strb	r5, [r4, r3]
  350a8e:	62a6      	str	r6, [r4, #40]
  350a90:	6327      	str	r7, [r4, #48]
  350a92:	6426      	str	r6, [r4, #64]
  350a94:	64a7      	str	r7, [r4, #72]
  350a96:	65a0      	str	r0, [r4, #88]
  350a98:	6525      	str	r5, [r4, #80]
  350a9a:	68a0      	ldr	r0, [r4, #8]
  350a9c:	f7ff fa7e 	bl	34ff9c <_ZNK6Camera9getLookAtEv>
  350aa0:	6806      	ldr	r6, [r0, #0]
  350aa2:	6847      	ldr	r7, [r0, #4]
  350aa4:	6880      	ldr	r0, [r0, #8]
  350aa6:	4680      	mov	r8, r0
  350aa8:	68a0      	ldr	r0, [r4, #8]
  350aaa:	f7ff fa77 	bl	34ff9c <_ZNK6Camera9getLookAtEv>
  350aae:	6842      	ldr	r2, [r0, #4]
  350ab0:	6883      	ldr	r3, [r0, #8]
  350ab2:	6801      	ldr	r1, [r0, #0]
  350ab4:	66e2      	str	r2, [r4, #108]
  350ab6:	6723      	str	r3, [r4, #112]
  350ab8:	4652      	mov	r2, sl
  350aba:	2380      	movs	r3, #128
  350abc:	4640      	mov	r0, r8
  350abe:	50e2      	str	r2, [r4, r3]
  350ac0:	2384      	movs	r3, #132
  350ac2:	6660      	str	r0, [r4, #100]
  350ac4:	67e0      	str	r0, [r4, #124]
  350ac6:	50e5      	str	r5, [r4, r3]
  350ac8:	4648      	mov	r0, r9
  350aca:	238c      	movs	r3, #140
  350acc:	50e0      	str	r0, [r4, r3]
  350ace:	68a0      	ldr	r0, [r4, #8]
  350ad0:	2388      	movs	r3, #136
  350ad2:	65e6      	str	r6, [r4, #92]
  350ad4:	6627      	str	r7, [r4, #96]
  350ad6:	6766      	str	r6, [r4, #116]
  350ad8:	67a7      	str	r7, [r4, #120]
  350ada:	66a1      	str	r1, [r4, #104]
  350adc:	54e5      	strb	r5, [r4, r3]
  350ade:	6803      	ldr	r3, [r0, #0]
  350ae0:	68db      	ldr	r3, [r3, #12]
  350ae2:	4798      	blx	r3
  350ae4:	b005      	add	sp, #20
  350ae6:	bc3c      	pop	{r2, r3, r4, r5}
  350ae8:	4690      	mov	r8, r2
  350aea:	4699      	mov	r9, r3
  350aec:	46a2      	mov	sl, r4
  350aee:	46ab      	mov	fp, r5
  350af0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  350af2:	4b2f      	ldr	r3, [pc, #188]	(350bb0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x208>)
  350af4:	00b6      	lsls	r6, r6, #2
  350af6:	18ed      	adds	r5, r5, r3
  350af8:	59ab      	ldr	r3, [r5, r6]
  350afa:	195d      	adds	r5, r3, r5
  350afc:	46af      	mov	pc, r5
  350afe:	2700      	movs	r7, #0
  350b00:	9700      	str	r7, [sp, #0]
  350b02:	9701      	str	r7, [sp, #4]
  350b04:	46bb      	mov	fp, r7
  350b06:	9702      	str	r7, [sp, #8]
  350b08:	9703      	str	r7, [sp, #12]
  350b0a:	4692      	mov	sl, r2
  350b0c:	e77f      	b.n	350a0e <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x66>
  350b0e:	68a0      	ldr	r0, [r4, #8]
  350b10:	f7ff fa42 	bl	34ff98 <_ZNK6Camera11getPositionEv>
  350b14:	6801      	ldr	r1, [r0, #0]
  350b16:	6842      	ldr	r2, [r0, #4]
  350b18:	6883      	ldr	r3, [r0, #8]
  350b1a:	4658      	mov	r0, fp
  350b1c:	62a0      	str	r0, [r4, #40]
  350b1e:	9802      	ldr	r0, [sp, #8]
  350b20:	2601      	movs	r6, #1
  350b22:	63a2      	str	r2, [r4, #56]
  350b24:	62e0      	str	r0, [r4, #44]
  350b26:	9803      	ldr	r0, [sp, #12]
  350b28:	464a      	mov	r2, r9
  350b2a:	63e3      	str	r3, [r4, #60]
  350b2c:	6320      	str	r0, [r4, #48]
  350b2e:	4658      	mov	r0, fp
  350b30:	6420      	str	r0, [r4, #64]
  350b32:	9802      	ldr	r0, [sp, #8]
  350b34:	2354      	movs	r3, #84
  350b36:	6361      	str	r1, [r4, #52]
  350b38:	6460      	str	r0, [r4, #68]
  350b3a:	9803      	ldr	r0, [sp, #12]
  350b3c:	65a2      	str	r2, [r4, #88]
  350b3e:	54e6      	strb	r6, [r4, r3]
  350b40:	64a0      	str	r0, [r4, #72]
  350b42:	64e5      	str	r5, [r4, #76]
  350b44:	6526      	str	r6, [r4, #80]
  350b46:	68a0      	ldr	r0, [r4, #8]
  350b48:	f7ff fa28 	bl	34ff9c <_ZNK6Camera9getLookAtEv>
  350b4c:	6842      	ldr	r2, [r0, #4]
  350b4e:	6883      	ldr	r3, [r0, #8]
  350b50:	6801      	ldr	r1, [r0, #0]
  350b52:	9800      	ldr	r0, [sp, #0]
  350b54:	6723      	str	r3, [r4, #112]
  350b56:	2380      	movs	r3, #128
  350b58:	6620      	str	r0, [r4, #96]
  350b5a:	9801      	ldr	r0, [sp, #4]
  350b5c:	50e5      	str	r5, [r4, r3]
  350b5e:	2384      	movs	r3, #132
  350b60:	6660      	str	r0, [r4, #100]
  350b62:	9800      	ldr	r0, [sp, #0]
  350b64:	66e2      	str	r2, [r4, #108]
  350b66:	50e6      	str	r6, [r4, r3]
  350b68:	67a0      	str	r0, [r4, #120]
  350b6a:	238c      	movs	r3, #140
  350b6c:	9801      	ldr	r0, [sp, #4]
  350b6e:	464a      	mov	r2, r9
  350b70:	50e2      	str	r2, [r4, r3]
  350b72:	2388      	movs	r3, #136
  350b74:	54e6      	strb	r6, [r4, r3]
  350b76:	2325      	movs	r3, #37
  350b78:	65e7      	str	r7, [r4, #92]
  350b7a:	6767      	str	r7, [r4, #116]
  350b7c:	67e0      	str	r0, [r4, #124]
  350b7e:	66a1      	str	r1, [r4, #104]
  350b80:	54e6      	strb	r6, [r4, r3]
  350b82:	e7af      	b.n	350ae4 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x13c>
  350b84:	69a0      	ldr	r0, [r4, #24]
  350b86:	60a0      	str	r0, [r4, #8]
  350b88:	e745      	b.n	350a16 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x6e>
  350b8a:	69e0      	ldr	r0, [r4, #28]
  350b8c:	60a0      	str	r0, [r4, #8]
  350b8e:	e742      	b.n	350a16 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x6e>
  350b90:	68e0      	ldr	r0, [r4, #12]
  350b92:	60a0      	str	r0, [r4, #8]
  350b94:	e73f      	b.n	350a16 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x6e>
  350b96:	6920      	ldr	r0, [r4, #16]
  350b98:	60a0      	str	r0, [r4, #8]
  350b9a:	e73c      	b.n	350a16 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x6e>
  350b9c:	6960      	ldr	r0, [r4, #20]
  350b9e:	60a0      	str	r0, [r4, #8]
  350ba0:	e739      	b.n	350a16 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x6e>
  350ba2:	6a20      	ldr	r0, [r4, #32]
  350ba4:	60a0      	str	r0, [r4, #8]
  350ba6:	e736      	b.n	350a16 <_ZN13CameraManager9enterModeEiP11LevelObjectfi+0x6e>
  350ba8:	003231ca 	.word	0x003231ca
  350bac:	000034a4 	.word	0x000034a4
  350bb0:	fff4efc0 	.word	0xfff4efc0
