/* _ZNK19CharacterSFXManager12getRandomSFXEiiRi
 * CharacterSFXManager::getRandomSFX(int, int, int&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51570
 * Address: 0x0036c945  Size: 0x354
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterSFXManager
 * Source file candidate: CharacterSFXManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51570
 * Status: analysis listing
 */

0036c944 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi>:
  36c944:	b570      	push	{r4, r5, r6, lr}
  36c946:	4cc2      	ldr	r4, [pc, #776]	(36cc50 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x30c>)
  36c948:	1c15      	adds	r5, r2, #0
  36c94a:	3d15      	subs	r5, #21
  36c94c:	447c      	add	r4, pc
  36c94e:	2d10      	cmp	r5, #16
  36c950:	d905      	bls.n	36c95e <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x1a>
  36c952:	2900      	cmp	r1, #0
  36c954:	db00      	blt.n	36c958 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x14>
  36c956:	e079      	b.n	36ca4c <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x108>
  36c958:	2001      	movs	r0, #1
  36c95a:	4240      	negs	r0, r0
  36c95c:	bd70      	pop	{r4, r5, r6, pc}
  36c95e:	4ebd      	ldr	r6, [pc, #756]	(36cc54 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x310>)
  36c960:	00ad      	lsls	r5, r5, #2
  36c962:	19a6      	adds	r6, r4, r6
  36c964:	5975      	ldr	r5, [r6, r5]
  36c966:	19ae      	adds	r6, r5, r6
  36c968:	46b7      	mov	pc, r6
  36c96a:	68c6      	ldr	r6, [r0, #12]
  36c96c:	6eb5      	ldr	r5, [r6, #104]
  36c96e:	2d00      	cmp	r5, #0
  36c970:	d0ef      	beq.n	36c952 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0xe>
  36c972:	6ef4      	ldr	r4, [r6, #108]
  36c974:	1c19      	adds	r1, r3, #0
  36c976:	1c2a      	adds	r2, r5, #0
  36c978:	f7ff ffa8 	bl	36c8cc <_ZNK19CharacterSFXManager13randomExcludeERii>
  36c97c:	0080      	lsls	r0, r0, #2
  36c97e:	5900      	ldr	r0, [r0, r4]
  36c980:	e7ec      	b.n	36c95c <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x18>
  36c982:	68c6      	ldr	r6, [r0, #12]
  36c984:	6cb5      	ldr	r5, [r6, #72]
  36c986:	2d00      	cmp	r5, #0
  36c988:	d0e3      	beq.n	36c952 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0xe>
  36c98a:	6cf4      	ldr	r4, [r6, #76]
  36c98c:	e7f2      	b.n	36c974 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x30>
  36c98e:	68c6      	ldr	r6, [r0, #12]
  36c990:	6a35      	ldr	r5, [r6, #32]
  36c992:	2d00      	cmp	r5, #0
  36c994:	d0dd      	beq.n	36c952 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0xe>
  36c996:	6a74      	ldr	r4, [r6, #36]
  36c998:	e7ec      	b.n	36c974 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x30>
  36c99a:	68c6      	ldr	r6, [r0, #12]
  36c99c:	6f35      	ldr	r5, [r6, #112]
  36c99e:	2d00      	cmp	r5, #0
  36c9a0:	d0d7      	beq.n	36c952 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0xe>
  36c9a2:	6f74      	ldr	r4, [r6, #116]
  36c9a4:	e7e6      	b.n	36c974 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x30>
  36c9a6:	68c6      	ldr	r6, [r0, #12]
  36c9a8:	6e35      	ldr	r5, [r6, #96]
  36c9aa:	2d00      	cmp	r5, #0
  36c9ac:	d0d1      	beq.n	36c952 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0xe>
  36c9ae:	6e74      	ldr	r4, [r6, #100]
  36c9b0:	e7e0      	b.n	36c974 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x30>
  36c9b2:	68c6      	ldr	r6, [r0, #12]
  36c9b4:	69b5      	ldr	r5, [r6, #24]
  36c9b6:	2d00      	cmp	r5, #0
  36c9b8:	d0cb      	beq.n	36c952 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0xe>
  36c9ba:	69f4      	ldr	r4, [r6, #28]
  36c9bc:	e7da      	b.n	36c974 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x30>
  36c9be:	68c6      	ldr	r6, [r0, #12]
  36c9c0:	6c35      	ldr	r5, [r6, #64]
  36c9c2:	2d00      	cmp	r5, #0
  36c9c4:	d0c5      	beq.n	36c952 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0xe>
  36c9c6:	6c74      	ldr	r4, [r6, #68]
  36c9c8:	e7d4      	b.n	36c974 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x30>
  36c9ca:	68c6      	ldr	r6, [r0, #12]
  36c9cc:	6bb5      	ldr	r5, [r6, #56]
  36c9ce:	2d00      	cmp	r5, #0
  36c9d0:	d0bf      	beq.n	36c952 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0xe>
  36c9d2:	6bf4      	ldr	r4, [r6, #60]
  36c9d4:	e7ce      	b.n	36c974 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x30>
  36c9d6:	68c6      	ldr	r6, [r0, #12]
  36c9d8:	6b35      	ldr	r5, [r6, #48]
  36c9da:	2d00      	cmp	r5, #0
  36c9dc:	d0b9      	beq.n	36c952 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0xe>
  36c9de:	6b74      	ldr	r4, [r6, #52]
  36c9e0:	e7c8      	b.n	36c974 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x30>
  36c9e2:	68c6      	ldr	r6, [r0, #12]
  36c9e4:	6ab5      	ldr	r5, [r6, #40]
  36c9e6:	2d00      	cmp	r5, #0
  36c9e8:	d0b3      	beq.n	36c952 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0xe>
  36c9ea:	6af4      	ldr	r4, [r6, #44]
  36c9ec:	e7c2      	b.n	36c974 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x30>
  36c9ee:	68c6      	ldr	r6, [r0, #12]
  36c9f0:	6d35      	ldr	r5, [r6, #80]
  36c9f2:	2d00      	cmp	r5, #0
  36c9f4:	d0ad      	beq.n	36c952 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0xe>
  36c9f6:	6d74      	ldr	r4, [r6, #84]
  36c9f8:	e7bc      	b.n	36c974 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x30>
  36c9fa:	68c6      	ldr	r6, [r0, #12]
  36c9fc:	6db5      	ldr	r5, [r6, #88]
  36c9fe:	2d00      	cmp	r5, #0
  36ca00:	d0a7      	beq.n	36c952 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0xe>
  36ca02:	6df4      	ldr	r4, [r6, #92]
  36ca04:	e7b6      	b.n	36c974 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x30>
  36ca06:	68c6      	ldr	r6, [r0, #12]
  36ca08:	68b5      	ldr	r5, [r6, #8]
  36ca0a:	2d00      	cmp	r5, #0
  36ca0c:	d0a1      	beq.n	36c952 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0xe>
  36ca0e:	68f4      	ldr	r4, [r6, #12]
  36ca10:	e7b0      	b.n	36c974 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x30>
  36ca12:	68c6      	ldr	r6, [r0, #12]
  36ca14:	6935      	ldr	r5, [r6, #16]
  36ca16:	2d00      	cmp	r5, #0
  36ca18:	d09b      	beq.n	36c952 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0xe>
  36ca1a:	6974      	ldr	r4, [r6, #20]
  36ca1c:	e7aa      	b.n	36c974 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x30>
  36ca1e:	68c6      	ldr	r6, [r0, #12]
  36ca20:	6835      	ldr	r5, [r6, #0]
  36ca22:	2d00      	cmp	r5, #0
  36ca24:	d100      	bne.n	36ca28 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0xe4>
  36ca26:	e794      	b.n	36c952 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0xe>
  36ca28:	6874      	ldr	r4, [r6, #4]
  36ca2a:	e7a3      	b.n	36c974 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x30>
  36ca2c:	68c6      	ldr	r6, [r0, #12]
  36ca2e:	6fb5      	ldr	r5, [r6, #120]
  36ca30:	2d00      	cmp	r5, #0
  36ca32:	d100      	bne.n	36ca36 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0xf2>
  36ca34:	e78d      	b.n	36c952 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0xe>
  36ca36:	6ff4      	ldr	r4, [r6, #124]
  36ca38:	e79c      	b.n	36c974 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x30>
  36ca3a:	68c6      	ldr	r6, [r0, #12]
  36ca3c:	2580      	movs	r5, #128
  36ca3e:	5975      	ldr	r5, [r6, r5]
  36ca40:	2d00      	cmp	r5, #0
  36ca42:	d100      	bne.n	36ca46 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x102>
  36ca44:	e785      	b.n	36c952 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0xe>
  36ca46:	2284      	movs	r2, #132
  36ca48:	58b4      	ldr	r4, [r6, r2]
  36ca4a:	e793      	b.n	36c974 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x30>
  36ca4c:	6805      	ldr	r5, [r0, #0]
  36ca4e:	42a9      	cmp	r1, r5
  36ca50:	db00      	blt.n	36ca54 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x110>
  36ca52:	e781      	b.n	36c958 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x14>
  36ca54:	2a14      	cmp	r2, #20
  36ca56:	d900      	bls.n	36ca5a <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x116>
  36ca58:	e77e      	b.n	36c958 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x14>
  36ca5a:	4d7f      	ldr	r5, [pc, #508]	(36cc58 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x314>)
  36ca5c:	0092      	lsls	r2, r2, #2
  36ca5e:	1964      	adds	r4, r4, r5
  36ca60:	58a2      	ldr	r2, [r4, r2]
  36ca62:	1914      	adds	r4, r2, r4
  36ca64:	46a7      	mov	pc, r4
  36ca66:	6882      	ldr	r2, [r0, #8]
  36ca68:	0089      	lsls	r1, r1, #2
  36ca6a:	5889      	ldr	r1, [r1, r2]
  36ca6c:	6e0a      	ldr	r2, [r1, #96]
  36ca6e:	2a00      	cmp	r2, #0
  36ca70:	d100      	bne.n	36ca74 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x130>
  36ca72:	e771      	b.n	36c958 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x14>
  36ca74:	6e4c      	ldr	r4, [r1, #100]
  36ca76:	1c19      	adds	r1, r3, #0
  36ca78:	f7ff ff28 	bl	36c8cc <_ZNK19CharacterSFXManager13randomExcludeERii>
  36ca7c:	0080      	lsls	r0, r0, #2
  36ca7e:	5900      	ldr	r0, [r0, r4]
  36ca80:	e76c      	b.n	36c95c <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x18>
  36ca82:	6882      	ldr	r2, [r0, #8]
  36ca84:	0089      	lsls	r1, r1, #2
  36ca86:	5889      	ldr	r1, [r1, r2]
  36ca88:	6a0a      	ldr	r2, [r1, #32]
  36ca8a:	2a00      	cmp	r2, #0
  36ca8c:	d100      	bne.n	36ca90 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x14c>
  36ca8e:	e763      	b.n	36c958 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x14>
  36ca90:	6a4c      	ldr	r4, [r1, #36]
  36ca92:	1c19      	adds	r1, r3, #0
  36ca94:	f7ff ff1a 	bl	36c8cc <_ZNK19CharacterSFXManager13randomExcludeERii>
  36ca98:	0080      	lsls	r0, r0, #2
  36ca9a:	5900      	ldr	r0, [r0, r4]
  36ca9c:	e75e      	b.n	36c95c <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x18>
  36ca9e:	6882      	ldr	r2, [r0, #8]
  36caa0:	0089      	lsls	r1, r1, #2
  36caa2:	5889      	ldr	r1, [r1, r2]
  36caa4:	6a8a      	ldr	r2, [r1, #40]
  36caa6:	2a00      	cmp	r2, #0
  36caa8:	d100      	bne.n	36caac <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x168>
  36caaa:	e755      	b.n	36c958 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x14>
  36caac:	6acc      	ldr	r4, [r1, #44]
  36caae:	1c19      	adds	r1, r3, #0
  36cab0:	f7ff ff0c 	bl	36c8cc <_ZNK19CharacterSFXManager13randomExcludeERii>
  36cab4:	0080      	lsls	r0, r0, #2
  36cab6:	5900      	ldr	r0, [r0, r4]
  36cab8:	e750      	b.n	36c95c <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x18>
  36caba:	6882      	ldr	r2, [r0, #8]
  36cabc:	0089      	lsls	r1, r1, #2
  36cabe:	5889      	ldr	r1, [r1, r2]
  36cac0:	6b8a      	ldr	r2, [r1, #56]
  36cac2:	2a00      	cmp	r2, #0
  36cac4:	d100      	bne.n	36cac8 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x184>
  36cac6:	e747      	b.n	36c958 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x14>
  36cac8:	6bcc      	ldr	r4, [r1, #60]
  36caca:	1c19      	adds	r1, r3, #0
  36cacc:	f7ff fefe 	bl	36c8cc <_ZNK19CharacterSFXManager13randomExcludeERii>
  36cad0:	0080      	lsls	r0, r0, #2
  36cad2:	5900      	ldr	r0, [r0, r4]
  36cad4:	e742      	b.n	36c95c <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x18>
  36cad6:	6882      	ldr	r2, [r0, #8]
  36cad8:	0089      	lsls	r1, r1, #2
  36cada:	5889      	ldr	r1, [r1, r2]
  36cadc:	6d0a      	ldr	r2, [r1, #80]
  36cade:	2a00      	cmp	r2, #0
  36cae0:	d100      	bne.n	36cae4 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x1a0>
  36cae2:	e739      	b.n	36c958 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x14>
  36cae4:	6d4c      	ldr	r4, [r1, #84]
  36cae6:	1c19      	adds	r1, r3, #0
  36cae8:	f7ff fef0 	bl	36c8cc <_ZNK19CharacterSFXManager13randomExcludeERii>
  36caec:	0080      	lsls	r0, r0, #2
  36caee:	5900      	ldr	r0, [r0, r4]
  36caf0:	e734      	b.n	36c95c <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x18>
  36caf2:	6882      	ldr	r2, [r0, #8]
  36caf4:	0089      	lsls	r1, r1, #2
  36caf6:	5889      	ldr	r1, [r1, r2]
  36caf8:	6f4a      	ldr	r2, [r1, #116]
  36cafa:	2a00      	cmp	r2, #0
  36cafc:	d100      	bne.n	36cb00 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x1bc>
  36cafe:	e72b      	b.n	36c958 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x14>
  36cb00:	6f8c      	ldr	r4, [r1, #120]
  36cb02:	1c19      	adds	r1, r3, #0
  36cb04:	f7ff fee2 	bl	36c8cc <_ZNK19CharacterSFXManager13randomExcludeERii>
  36cb08:	0080      	lsls	r0, r0, #2
  36cb0a:	5900      	ldr	r0, [r0, r4]
  36cb0c:	e726      	b.n	36c95c <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x18>
  36cb0e:	6882      	ldr	r2, [r0, #8]
  36cb10:	0089      	lsls	r1, r1, #2
  36cb12:	5889      	ldr	r1, [r1, r2]
  36cb14:	6e8a      	ldr	r2, [r1, #104]
  36cb16:	2a00      	cmp	r2, #0
  36cb18:	d100      	bne.n	36cb1c <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x1d8>
  36cb1a:	e71d      	b.n	36c958 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x14>
  36cb1c:	6ecc      	ldr	r4, [r1, #108]
  36cb1e:	1c19      	adds	r1, r3, #0
  36cb20:	f7ff fed4 	bl	36c8cc <_ZNK19CharacterSFXManager13randomExcludeERii>
  36cb24:	0080      	lsls	r0, r0, #2
  36cb26:	5900      	ldr	r0, [r0, r4]
  36cb28:	e718      	b.n	36c95c <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x18>
  36cb2a:	6882      	ldr	r2, [r0, #8]
  36cb2c:	0089      	lsls	r1, r1, #2
  36cb2e:	5889      	ldr	r1, [r1, r2]
  36cb30:	6d8a      	ldr	r2, [r1, #88]
  36cb32:	2a00      	cmp	r2, #0
  36cb34:	d100      	bne.n	36cb38 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x1f4>
  36cb36:	e70f      	b.n	36c958 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x14>
  36cb38:	6dcc      	ldr	r4, [r1, #92]
  36cb3a:	1c19      	adds	r1, r3, #0
  36cb3c:	f7ff fec6 	bl	36c8cc <_ZNK19CharacterSFXManager13randomExcludeERii>
  36cb40:	0080      	lsls	r0, r0, #2
  36cb42:	5900      	ldr	r0, [r0, r4]
  36cb44:	e70a      	b.n	36c95c <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x18>
  36cb46:	6882      	ldr	r2, [r0, #8]
  36cb48:	0089      	lsls	r1, r1, #2
  36cb4a:	5889      	ldr	r1, [r1, r2]
  36cb4c:	6fca      	ldr	r2, [r1, #124]
  36cb4e:	2a00      	cmp	r2, #0
  36cb50:	d100      	bne.n	36cb54 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x210>
  36cb52:	e701      	b.n	36c958 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x14>
  36cb54:	2480      	movs	r4, #128
  36cb56:	590c      	ldr	r4, [r1, r4]
  36cb58:	1c19      	adds	r1, r3, #0
  36cb5a:	f7ff feb7 	bl	36c8cc <_ZNK19CharacterSFXManager13randomExcludeERii>
  36cb5e:	0080      	lsls	r0, r0, #2
  36cb60:	5900      	ldr	r0, [r0, r4]
  36cb62:	e6fb      	b.n	36c95c <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x18>
  36cb64:	6882      	ldr	r2, [r0, #8]
  36cb66:	0089      	lsls	r1, r1, #2
  36cb68:	5889      	ldr	r1, [r1, r2]
  36cb6a:	6b0a      	ldr	r2, [r1, #48]
  36cb6c:	2a00      	cmp	r2, #0
  36cb6e:	d100      	bne.n	36cb72 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x22e>
  36cb70:	e6f2      	b.n	36c958 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x14>
  36cb72:	6b4c      	ldr	r4, [r1, #52]
  36cb74:	1c19      	adds	r1, r3, #0
  36cb76:	f7ff fea9 	bl	36c8cc <_ZNK19CharacterSFXManager13randomExcludeERii>
  36cb7a:	0080      	lsls	r0, r0, #2
  36cb7c:	5900      	ldr	r0, [r0, r4]
  36cb7e:	e6ed      	b.n	36c95c <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x18>
  36cb80:	6882      	ldr	r2, [r0, #8]
  36cb82:	0089      	lsls	r1, r1, #2
  36cb84:	5889      	ldr	r1, [r1, r2]
  36cb86:	6c8a      	ldr	r2, [r1, #72]
  36cb88:	2a00      	cmp	r2, #0
  36cb8a:	d100      	bne.n	36cb8e <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x24a>
  36cb8c:	e6e4      	b.n	36c958 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x14>
  36cb8e:	6ccc      	ldr	r4, [r1, #76]
  36cb90:	1c19      	adds	r1, r3, #0
  36cb92:	f7ff fe9b 	bl	36c8cc <_ZNK19CharacterSFXManager13randomExcludeERii>
  36cb96:	0080      	lsls	r0, r0, #2
  36cb98:	5900      	ldr	r0, [r0, r4]
  36cb9a:	e6df      	b.n	36c95c <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x18>
  36cb9c:	6882      	ldr	r2, [r0, #8]
  36cb9e:	0089      	lsls	r1, r1, #2
  36cba0:	5889      	ldr	r1, [r1, r2]
  36cba2:	6c0a      	ldr	r2, [r1, #64]
  36cba4:	2a00      	cmp	r2, #0
  36cba6:	d100      	bne.n	36cbaa <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x266>
  36cba8:	e6d6      	b.n	36c958 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x14>
  36cbaa:	6c4c      	ldr	r4, [r1, #68]
  36cbac:	1c19      	adds	r1, r3, #0
  36cbae:	f7ff fe8d 	bl	36c8cc <_ZNK19CharacterSFXManager13randomExcludeERii>
  36cbb2:	0080      	lsls	r0, r0, #2
  36cbb4:	5900      	ldr	r0, [r0, r4]
  36cbb6:	e6d1      	b.n	36c95c <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x18>
  36cbb8:	6882      	ldr	r2, [r0, #8]
  36cbba:	0089      	lsls	r1, r1, #2
  36cbbc:	5889      	ldr	r1, [r1, r2]
  36cbbe:	688a      	ldr	r2, [r1, #8]
  36cbc0:	2a00      	cmp	r2, #0
  36cbc2:	d100      	bne.n	36cbc6 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x282>
  36cbc4:	e6c8      	b.n	36c958 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x14>
  36cbc6:	68cc      	ldr	r4, [r1, #12]
  36cbc8:	1c19      	adds	r1, r3, #0
  36cbca:	f7ff fe7f 	bl	36c8cc <_ZNK19CharacterSFXManager13randomExcludeERii>
  36cbce:	0080      	lsls	r0, r0, #2
  36cbd0:	5900      	ldr	r0, [r0, r4]
  36cbd2:	e6c3      	b.n	36c95c <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x18>
  36cbd4:	6882      	ldr	r2, [r0, #8]
  36cbd6:	0089      	lsls	r1, r1, #2
  36cbd8:	5889      	ldr	r1, [r1, r2]
  36cbda:	698a      	ldr	r2, [r1, #24]
  36cbdc:	2a00      	cmp	r2, #0
  36cbde:	d100      	bne.n	36cbe2 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x29e>
  36cbe0:	e6ba      	b.n	36c958 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x14>
  36cbe2:	69cc      	ldr	r4, [r1, #28]
  36cbe4:	1c19      	adds	r1, r3, #0
  36cbe6:	f7ff fe71 	bl	36c8cc <_ZNK19CharacterSFXManager13randomExcludeERii>
  36cbea:	0080      	lsls	r0, r0, #2
  36cbec:	5900      	ldr	r0, [r0, r4]
  36cbee:	e6b5      	b.n	36c95c <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x18>
  36cbf0:	6882      	ldr	r2, [r0, #8]
  36cbf2:	0089      	lsls	r1, r1, #2
  36cbf4:	5889      	ldr	r1, [r1, r2]
  36cbf6:	690a      	ldr	r2, [r1, #16]
  36cbf8:	2a00      	cmp	r2, #0
  36cbfa:	d100      	bne.n	36cbfe <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x2ba>
  36cbfc:	e6ac      	b.n	36c958 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x14>
  36cbfe:	694c      	ldr	r4, [r1, #20]
  36cc00:	1c19      	adds	r1, r3, #0
  36cc02:	f7ff fe63 	bl	36c8cc <_ZNK19CharacterSFXManager13randomExcludeERii>
  36cc06:	0080      	lsls	r0, r0, #2
  36cc08:	5900      	ldr	r0, [r0, r4]
  36cc0a:	e6a7      	b.n	36c95c <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x18>
  36cc0c:	6882      	ldr	r2, [r0, #8]
  36cc0e:	0089      	lsls	r1, r1, #2
  36cc10:	5889      	ldr	r1, [r1, r2]
  36cc12:	680a      	ldr	r2, [r1, #0]
  36cc14:	2a00      	cmp	r2, #0
  36cc16:	d100      	bne.n	36cc1a <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x2d6>
  36cc18:	e69e      	b.n	36c958 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x14>
  36cc1a:	684c      	ldr	r4, [r1, #4]
  36cc1c:	1c19      	adds	r1, r3, #0
  36cc1e:	f7ff fe55 	bl	36c8cc <_ZNK19CharacterSFXManager13randomExcludeERii>
  36cc22:	0080      	lsls	r0, r0, #2
  36cc24:	5900      	ldr	r0, [r0, r4]
  36cc26:	e699      	b.n	36c95c <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x18>
  36cc28:	6882      	ldr	r2, [r0, #8]
  36cc2a:	0089      	lsls	r1, r1, #2
  36cc2c:	24a0      	movs	r4, #160
  36cc2e:	5889      	ldr	r1, [r1, r2]
  36cc30:	229c      	movs	r2, #156
  36cc32:	588a      	ldr	r2, [r1, r2]
  36cc34:	2a00      	cmp	r2, #0
  36cc36:	d100      	bne.n	36cc3a <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x2f6>
  36cc38:	e68e      	b.n	36c958 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x14>
  36cc3a:	e78c      	b.n	36cb56 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x212>
  36cc3c:	6882      	ldr	r2, [r0, #8]
  36cc3e:	0089      	lsls	r1, r1, #2
  36cc40:	2490      	movs	r4, #144
  36cc42:	5889      	ldr	r1, [r1, r2]
  36cc44:	228c      	movs	r2, #140
  36cc46:	588a      	ldr	r2, [r1, r2]
  36cc48:	2a00      	cmp	r2, #0
  36cc4a:	d100      	bne.n	36cc4e <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x30a>
  36cc4c:	e684      	b.n	36c958 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x14>
  36cc4e:	e782      	b.n	36cb56 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x212>
  36cc50:	00307238 	.word	0x00307238
  36cc54:	fff514f4 	.word	0xfff514f4
  36cc58:	fff51538 	.word	0xfff51538
  36cc5c:	6882      	ldr	r2, [r0, #8]
  36cc5e:	0089      	lsls	r1, r1, #2
  36cc60:	2488      	movs	r4, #136
  36cc62:	5889      	ldr	r1, [r1, r2]
  36cc64:	2284      	movs	r2, #132
  36cc66:	588a      	ldr	r2, [r1, r2]
  36cc68:	2a00      	cmp	r2, #0
  36cc6a:	d100      	bne.n	36cc6e <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x32a>
  36cc6c:	e674      	b.n	36c958 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x14>
  36cc6e:	e772      	b.n	36cb56 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x212>
  36cc70:	6882      	ldr	r2, [r0, #8]
  36cc72:	0089      	lsls	r1, r1, #2
  36cc74:	24a8      	movs	r4, #168
  36cc76:	5889      	ldr	r1, [r1, r2]
  36cc78:	22a4      	movs	r2, #164
  36cc7a:	588a      	ldr	r2, [r1, r2]
  36cc7c:	2a00      	cmp	r2, #0
  36cc7e:	d100      	bne.n	36cc82 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x33e>
  36cc80:	e66a      	b.n	36c958 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x14>
  36cc82:	e768      	b.n	36cb56 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x212>
  36cc84:	6882      	ldr	r2, [r0, #8]
  36cc86:	0089      	lsls	r1, r1, #2
  36cc88:	2498      	movs	r4, #152
  36cc8a:	5889      	ldr	r1, [r1, r2]
  36cc8c:	2294      	movs	r2, #148
  36cc8e:	588a      	ldr	r2, [r1, r2]
  36cc90:	2a00      	cmp	r2, #0
  36cc92:	d100      	bne.n	36cc96 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x352>
  36cc94:	e660      	b.n	36c958 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x14>
  36cc96:	e75e      	b.n	36cb56 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi+0x212>
