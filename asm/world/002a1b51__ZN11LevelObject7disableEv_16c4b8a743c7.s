/* _ZN11LevelObject7disableEv
 * LevelObject::disable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53859
 * Address: 0x002a1b51  Size: 0xbc
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53859
 * Status: analysis listing
 */

002a1b50 <_ZN11LevelObject7disableEv>:
  2a1b50:	b570      	push	{r4, r5, r6, lr}
  2a1b52:	4d28      	ldr	r5, [pc, #160]	(2a1bf4 <_ZN11LevelObject7disableEv+0xa4>)
  2a1b54:	1c04      	adds	r4, r0, #0
  2a1b56:	447d      	add	r5, pc
  2a1b58:	f7fd fde2 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  2a1b5c:	2800      	cmp	r0, #0
  2a1b5e:	d03b      	beq.n	2a1bd8 <_ZN11LevelObject7disableEv+0x88>
  2a1b60:	4b25      	ldr	r3, [pc, #148]	(2a1bf8 <_ZN11LevelObject7disableEv+0xa8>)
  2a1b62:	58eb      	ldr	r3, [r5, r3]
  2a1b64:	681a      	ldr	r2, [r3, #0]
  2a1b66:	23ca      	movs	r3, #202
  2a1b68:	00db      	lsls	r3, r3, #3
  2a1b6a:	58d1      	ldr	r1, [r2, r3]
  2a1b6c:	428c      	cmp	r4, r1
  2a1b6e:	d034      	beq.n	2a1bda <_ZN11LevelObject7disableEv+0x8a>
  2a1b70:	4b22      	ldr	r3, [pc, #136]	(2a1bfc <_ZN11LevelObject7disableEv+0xac>)
  2a1b72:	88a2      	ldrh	r2, [r4, #4]
  2a1b74:	6920      	ldr	r0, [r4, #16]
  2a1b76:	58eb      	ldr	r3, [r5, r3]
  2a1b78:	681e      	ldr	r6, [r3, #0]
  2a1b7a:	4b21      	ldr	r3, [pc, #132]	(2a1c00 <_ZN11LevelObject7disableEv+0xb0>)
  2a1b7c:	4013      	ands	r3, r2
  2a1b7e:	80a3      	strh	r3, [r4, #4]
  2a1b80:	2800      	cmp	r0, #0
  2a1b82:	d00e      	beq.n	2a1ba2 <_ZN11LevelObject7disableEv+0x52>
  2a1b84:	6803      	ldr	r3, [r0, #0]
  2a1b86:	2100      	movs	r1, #0
  2a1b88:	6c9b      	ldr	r3, [r3, #72]
  2a1b8a:	4798      	blx	r3
  2a1b8c:	4b1d      	ldr	r3, [pc, #116]	(2a1c04 <_ZN11LevelObject7disableEv+0xb4>)
  2a1b8e:	58ea      	ldr	r2, [r5, r3]
  2a1b90:	2324      	movs	r3, #36
  2a1b92:	5ce3      	ldrb	r3, [r4, r3]
  2a1b94:	5cd3      	ldrb	r3, [r2, r3]
  2a1b96:	2bff      	cmp	r3, #255
  2a1b98:	d003      	beq.n	2a1ba2 <_ZN11LevelObject7disableEv+0x52>
  2a1b9a:	6823      	ldr	r3, [r4, #0]
  2a1b9c:	1c20      	adds	r0, r4, #0
  2a1b9e:	685b      	ldr	r3, [r3, #4]
  2a1ba0:	4798      	blx	r3
  2a1ba2:	6833      	ldr	r3, [r6, #0]
  2a1ba4:	1c21      	adds	r1, r4, #0
  2a1ba6:	1c30      	adds	r0, r6, #0
  2a1ba8:	689b      	ldr	r3, [r3, #8]
  2a1baa:	4798      	blx	r3
  2a1bac:	2202      	movs	r2, #2
  2a1bae:	1c21      	adds	r1, r4, #0
  2a1bb0:	1c30      	adds	r0, r6, #0
  2a1bb2:	f7fb ff6d 	bl	29da90 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  2a1bb6:	6823      	ldr	r3, [r4, #0]
  2a1bb8:	1c20      	adds	r0, r4, #0
  2a1bba:	6d1b      	ldr	r3, [r3, #80]
  2a1bbc:	4798      	blx	r3
  2a1bbe:	1c01      	adds	r1, r0, #0
  2a1bc0:	1c30      	adds	r0, r6, #0
  2a1bc2:	f7fb fe7b 	bl	29d8bc <_ZN17GameObjectManager22RemoveGameObjectOfTypeEi>
  2a1bc6:	4a10      	ldr	r2, [pc, #64]	(2a1c08 <_ZN11LevelObject7disableEv+0xb8>)
  2a1bc8:	6823      	ldr	r3, [r4, #0]
  2a1bca:	1c20      	adds	r0, r4, #0
  2a1bcc:	58a9      	ldr	r1, [r5, r2]
  2a1bce:	2224      	movs	r2, #36
  2a1bd0:	5ca2      	ldrb	r2, [r4, r2]
  2a1bd2:	6cdb      	ldr	r3, [r3, #76]
  2a1bd4:	5689      	ldrsb	r1, [r1, r2]
  2a1bd6:	4798      	blx	r3
  2a1bd8:	bd70      	pop	{r4, r5, r6, pc}
  2a1bda:	2100      	movs	r1, #0
  2a1bdc:	50d1      	str	r1, [r2, r3]
  2a1bde:	f081 fd11 	bl	323604 <_ZN4Lock11getInstanceEv>
  2a1be2:	6843      	ldr	r3, [r0, #4]
  2a1be4:	429c      	cmp	r4, r3
  2a1be6:	d1c3      	bne.n	2a1b70 <_ZN11LevelObject7disableEv+0x20>
  2a1be8:	f081 fd0c 	bl	323604 <_ZN4Lock11getInstanceEv>
  2a1bec:	2100      	movs	r1, #0
  2a1bee:	f081 faa5 	bl	32313c <_ZN4Lock9setTargetEP11LevelObject>
  2a1bf2:	e7bd      	b.n	2a1b70 <_ZN11LevelObject7disableEv+0x20>
  2a1bf4:	003d202e 	.word	0x003d202e
  2a1bf8:	00002844 	.word	0x00002844
  2a1bfc:	000021ac 	.word	0x000021ac
  2a1c00:	fffff7fc 	.word	0xfffff7fc
  2a1c04:	00001e74 	.word	0x00001e74
  2a1c08:	000005a4 	.word	0x000005a4
