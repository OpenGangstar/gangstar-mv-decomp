/* _ZN9Character6UpdateEi
 * Character::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50563
 * Address: 0x003199d5  Size: 0xe48
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50563
 * Status: analysis listing
 */

003199d4 <_ZN9Character6UpdateEi>:
  3199d4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3199d6:	465f      	mov	r7, fp
  3199d8:	4656      	mov	r6, sl
  3199da:	464d      	mov	r5, r9
  3199dc:	4644      	mov	r4, r8
  3199de:	b4f0      	push	{r4, r5, r6, r7}
  3199e0:	4be0      	ldr	r3, [pc, #896]	(319d64 <_ZN9Character6UpdateEi+0x390>)
  3199e2:	4de1      	ldr	r5, [pc, #900]	(319d68 <_ZN9Character6UpdateEi+0x394>)
  3199e4:	b0c5      	sub	sp, #276
  3199e6:	5cc3      	ldrb	r3, [r0, r3]
  3199e8:	447d      	add	r5, pc
  3199ea:	1c04      	adds	r4, r0, #0
  3199ec:	4688      	mov	r8, r1
  3199ee:	2b00      	cmp	r3, #0
  3199f0:	d000      	beq.n	3199f4 <_ZN9Character6UpdateEi+0x20>
  3199f2:	e339      	b.n	31a068 <_ZN9Character6UpdateEi+0x694>
  3199f4:	23af      	movs	r3, #175
  3199f6:	00db      	lsls	r3, r3, #3
  3199f8:	58e3      	ldr	r3, [r4, r3]
  3199fa:	2b00      	cmp	r3, #0
  3199fc:	dc00      	bgt.n	319a00 <_ZN9Character6UpdateEi+0x2c>
  3199fe:	e33f      	b.n	31a080 <_ZN9Character6UpdateEi+0x6ac>
  319a00:	4fda      	ldr	r7, [pc, #872]	(319d6c <_ZN9Character6UpdateEi+0x398>)
  319a02:	1c20      	adds	r0, r4, #0
  319a04:	f7f3 fe7e 	bl	30d704 <_ZN9Character10fireUpdateEv>
  319a08:	59e2      	ldr	r2, [r4, r7]
  319a0a:	2380      	movs	r3, #128
  319a0c:	01db      	lsls	r3, r3, #7
  319a0e:	1c16      	adds	r6, r2, #0
  319a10:	401e      	ands	r6, r3
  319a12:	429e      	cmp	r6, r3
  319a14:	d100      	bne.n	319a18 <_ZN9Character6UpdateEi+0x44>
  319a16:	e39d      	b.n	31a154 <_ZN9Character6UpdateEi+0x780>
  319a18:	2380      	movs	r3, #128
  319a1a:	01db      	lsls	r3, r3, #7
  319a1c:	429e      	cmp	r6, r3
  319a1e:	d100      	bne.n	319a22 <_ZN9Character6UpdateEi+0x4e>
  319a20:	e342      	b.n	31a0a8 <_ZN9Character6UpdateEi+0x6d4>
  319a22:	6823      	ldr	r3, [r4, #0]
  319a24:	269e      	movs	r6, #158
  319a26:	0076      	lsls	r6, r6, #1
  319a28:	599b      	ldr	r3, [r3, r6]
  319a2a:	1c20      	adds	r0, r4, #0
  319a2c:	4798      	blx	r3
  319a2e:	2800      	cmp	r0, #0
  319a30:	d009      	beq.n	319a46 <_ZN9Character6UpdateEi+0x72>
  319a32:	6823      	ldr	r3, [r4, #0]
  319a34:	1c20      	adds	r0, r4, #0
  319a36:	599b      	ldr	r3, [r3, r6]
  319a38:	4798      	blx	r3
  319a3a:	f7ab fd73 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  319a3e:	280a      	cmp	r0, #10
  319a40:	d101      	bne.n	319a46 <_ZN9Character6UpdateEi+0x72>
  319a42:	f000 fc4e 	bl	31a2e2 <_ZN9Character6UpdateEi+0x90e>
  319a46:	6823      	ldr	r3, [r4, #0]
  319a48:	269e      	movs	r6, #158
  319a4a:	0076      	lsls	r6, r6, #1
  319a4c:	599b      	ldr	r3, [r3, r6]
  319a4e:	1c20      	adds	r0, r4, #0
  319a50:	4798      	blx	r3
  319a52:	1c27      	adds	r7, r4, #0
  319a54:	372c      	adds	r7, #44
  319a56:	2800      	cmp	r0, #0
  319a58:	d008      	beq.n	319a6c <_ZN9Character6UpdateEi+0x98>
  319a5a:	6823      	ldr	r3, [r4, #0]
  319a5c:	1c20      	adds	r0, r4, #0
  319a5e:	599b      	ldr	r3, [r3, r6]
  319a60:	4798      	blx	r3
  319a62:	f7ab fdcd 	bl	2c5600 <_ZNK6Weapon9isGrenadeEv>
  319a66:	2800      	cmp	r0, #0
  319a68:	d000      	beq.n	319a6c <_ZN9Character6UpdateEi+0x98>
  319a6a:	e264      	b.n	319f36 <_ZN9Character6UpdateEi+0x562>
  319a6c:	1c20      	adds	r0, r4, #0
  319a6e:	f774 fe6f 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  319a72:	2800      	cmp	r0, #0
  319a74:	d000      	beq.n	319a78 <_ZN9Character6UpdateEi+0xa4>
  319a76:	e2a4      	b.n	319fc2 <_ZN9Character6UpdateEi+0x5ee>
  319a78:	1c20      	adds	r0, r4, #0
  319a7a:	4641      	mov	r1, r8
  319a7c:	f7fc fcf0 	bl	316460 <_ZN9Character11filterSpeedEi>
  319a80:	1c20      	adds	r0, r4, #0
  319a82:	f784 fd89 	bl	29e598 <_ZN17GameObjectManager5isCopEPK9Character>
  319a86:	2800      	cmp	r0, #0
  319a88:	d106      	bne.n	319a98 <_ZN9Character6UpdateEi+0xc4>
  319a8a:	4bb9      	ldr	r3, [pc, #740]	(319d70 <_ZN9Character6UpdateEi+0x39c>)
  319a8c:	2100      	movs	r1, #0
  319a8e:	58e0      	ldr	r0, [r4, r3]
  319a90:	f764 eed2 	blx	27e838 <_stack+0x1fe838>
  319a94:	2800      	cmp	r0, #0
  319a96:	d029      	beq.n	319aec <_ZN9Character6UpdateEi+0x118>
  319a98:	6822      	ldr	r2, [r4, #0]
  319a9a:	2388      	movs	r3, #136
  319a9c:	1c20      	adds	r0, r4, #0
  319a9e:	58d3      	ldr	r3, [r2, r3]
  319aa0:	4798      	blx	r3
  319aa2:	2800      	cmp	r0, #0
  319aa4:	d122      	bne.n	319aec <_ZN9Character6UpdateEi+0x118>
  319aa6:	2300      	movs	r3, #0
  319aa8:	aa13      	add	r2, sp, #76
  319aaa:	9313      	str	r3, [sp, #76]
  319aac:	6053      	str	r3, [r2, #4]
  319aae:	6093      	str	r3, [r2, #8]
  319ab0:	4bb0      	ldr	r3, [pc, #704]	(319d74 <_ZN9Character6UpdateEi+0x3a0>)
  319ab2:	4eb1      	ldr	r6, [pc, #708]	(319d78 <_ZN9Character6UpdateEi+0x3a4>)
  319ab4:	58eb      	ldr	r3, [r5, r3]
  319ab6:	681b      	ldr	r3, [r3, #0]
  319ab8:	1d19      	adds	r1, r3, #4
  319aba:	1e58      	subs	r0, r3, #1
  319abc:	4183      	sbcs	r3, r0
  319abe:	425b      	negs	r3, r3
  319ac0:	4019      	ands	r1, r3
  319ac2:	1c20      	adds	r0, r4, #0
  319ac4:	f785 fe3e 	bl	29f744 <_ZN11LevelObject17canSeeLevelObjectEPS_RN6glitch4core8vector3dIfEE>
  319ac8:	55a0      	strb	r0, [r4, r6]
  319aca:	1c20      	adds	r0, r4, #0
  319acc:	f784 fd64 	bl	29e598 <_ZN17GameObjectManager5isCopEPK9Character>
  319ad0:	2800      	cmp	r0, #0
  319ad2:	d00b      	beq.n	319aec <_ZN9Character6UpdateEi+0x118>
  319ad4:	5da3      	ldrb	r3, [r4, r6]
  319ad6:	2b00      	cmp	r3, #0
  319ad8:	d001      	beq.n	319ade <_ZN9Character6UpdateEi+0x10a>
  319ada:	f000 fd22 	bl	31a522 <_ZN9Character6UpdateEi+0xb4e>
  319ade:	f76e fd9d 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  319ae2:	6843      	ldr	r3, [r0, #4]
  319ae4:	2b00      	cmp	r3, #0
  319ae6:	dc01      	bgt.n	319aec <_ZN9Character6UpdateEi+0x118>
  319ae8:	f000 fd22 	bl	31a530 <_ZN9Character6UpdateEi+0xb5c>
  319aec:	4ba3      	ldr	r3, [pc, #652]	(319d7c <_ZN9Character6UpdateEi+0x3a8>)
  319aee:	5ce3      	ldrb	r3, [r4, r3]
  319af0:	2b00      	cmp	r3, #0
  319af2:	d012      	beq.n	319b1a <_ZN9Character6UpdateEi+0x146>
  319af4:	1c20      	adds	r0, r4, #0
  319af6:	f7f5 fb11 	bl	30f11c <_ZNK9Character14isReadyToShootEv>
  319afa:	2800      	cmp	r0, #0
  319afc:	d00d      	beq.n	319b1a <_ZN9Character6UpdateEi+0x146>
  319afe:	1c20      	adds	r0, r4, #0
  319b00:	f7f2 fcb6 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  319b04:	2800      	cmp	r0, #0
  319b06:	d001      	beq.n	319b0c <_ZN9Character6UpdateEi+0x138>
  319b08:	f000 fd44 	bl	31a594 <_ZN9Character6UpdateEi+0xbc0>
  319b0c:	1c20      	adds	r0, r4, #0
  319b0e:	2100      	movs	r1, #0
  319b10:	f7fe f966 	bl	317de0 <_ZN9Character5shootEb>
  319b14:	4b99      	ldr	r3, [pc, #612]	(319d7c <_ZN9Character6UpdateEi+0x3a8>)
  319b16:	2200      	movs	r2, #0
  319b18:	54e2      	strb	r2, [r4, r3]
  319b1a:	f768 fc75 	bl	282408 <_ZN11Application11GetInstanceEv>
  319b1e:	1c20      	adds	r0, r4, #0
  319b20:	4641      	mov	r1, r8
  319b22:	f785 fdd9 	bl	29f6d8 <_ZN11LevelObject6UpdateEi>
  319b26:	2389      	movs	r3, #137
  319b28:	00db      	lsls	r3, r3, #3
  319b2a:	58e6      	ldr	r6, [r4, r3]
  319b2c:	2180      	movs	r1, #128
  319b2e:	05c9      	lsls	r1, r1, #23
  319b30:	1c30      	adds	r0, r6, #0
  319b32:	f764 ed26 	blx	27e580 <_stack+0x1fe580>
  319b36:	2800      	cmp	r0, #0
  319b38:	d100      	bne.n	319b3c <_ZN9Character6UpdateEi+0x168>
  319b3a:	e17e      	b.n	319e3a <_ZN9Character6UpdateEi+0x466>
  319b3c:	4b90      	ldr	r3, [pc, #576]	(319d80 <_ZN9Character6UpdateEi+0x3ac>)
  319b3e:	58eb      	ldr	r3, [r5, r3]
  319b40:	781b      	ldrb	r3, [r3, #0]
  319b42:	2b00      	cmp	r3, #0
  319b44:	d000      	beq.n	319b48 <_ZN9Character6UpdateEi+0x174>
  319b46:	e181      	b.n	319e4c <_ZN9Character6UpdateEi+0x478>
  319b48:	4b88      	ldr	r3, [pc, #544]	(319d6c <_ZN9Character6UpdateEi+0x398>)
  319b4a:	2140      	movs	r1, #64
  319b4c:	1c38      	adds	r0, r7, #0
  319b4e:	58e2      	ldr	r2, [r4, r3]
  319b50:	438a      	bics	r2, r1
  319b52:	50e2      	str	r2, [r4, r3]
  319b54:	f01b f838 	bl	334bc8 <_ZNK17CharacterAnimator20isMainAnimationEndedEv>
  319b58:	2800      	cmp	r0, #0
  319b5a:	d025      	beq.n	319ba8 <_ZN9Character6UpdateEi+0x1d4>
  319b5c:	23db      	movs	r3, #219
  319b5e:	009b      	lsls	r3, r3, #2
  319b60:	58e3      	ldr	r3, [r4, r3]
  319b62:	2b00      	cmp	r3, #0
  319b64:	db20      	blt.n	319ba8 <_ZN9Character6UpdateEi+0x1d4>
  319b66:	6821      	ldr	r1, [r4, #0]
  319b68:	26de      	movs	r6, #222
  319b6a:	00b6      	lsls	r6, r6, #2
  319b6c:	4688      	mov	r8, r1
  319b6e:	21da      	movs	r1, #218
  319b70:	0089      	lsls	r1, r1, #2
  319b72:	5861      	ldr	r1, [r4, r1]
  319b74:	59a2      	ldr	r2, [r4, r6]
  319b76:	20c4      	movs	r0, #196
  319b78:	9100      	str	r1, [sp, #0]
  319b7a:	21dc      	movs	r1, #220
  319b7c:	0089      	lsls	r1, r1, #2
  319b7e:	5861      	ldr	r1, [r4, r1]
  319b80:	0040      	lsls	r0, r0, #1
  319b82:	23dd      	movs	r3, #221
  319b84:	9101      	str	r1, [sp, #4]
  319b86:	2100      	movs	r1, #0
  319b88:	9102      	str	r1, [sp, #8]
  319b8a:	4641      	mov	r1, r8
  319b8c:	5808      	ldr	r0, [r1, r0]
  319b8e:	009b      	lsls	r3, r3, #2
  319b90:	4692      	mov	sl, r2
  319b92:	58e2      	ldr	r2, [r4, r3]
  319b94:	23d9      	movs	r3, #217
  319b96:	009b      	lsls	r3, r3, #2
  319b98:	5ce3      	ldrb	r3, [r4, r3]
  319b9a:	4684      	mov	ip, r0
  319b9c:	4651      	mov	r1, sl
  319b9e:	1c20      	adds	r0, r4, #0
  319ba0:	47e0      	blx	ip
  319ba2:	2301      	movs	r3, #1
  319ba4:	425b      	negs	r3, r3
  319ba6:	51a3      	str	r3, [r4, r6]
  319ba8:	1c38      	adds	r0, r7, #0
  319baa:	f01b f813 	bl	334bd4 <_ZNK17CharacterAnimator19isSubAnimationEndedEv>
  319bae:	2800      	cmp	r0, #0
  319bb0:	d02c      	beq.n	319c0c <_ZN9Character6UpdateEi+0x238>
  319bb2:	23e3      	movs	r3, #227
  319bb4:	009b      	lsls	r3, r3, #2
  319bb6:	58e3      	ldr	r3, [r4, r3]
  319bb8:	2b00      	cmp	r3, #0
  319bba:	db27      	blt.n	319c0c <_ZN9Character6UpdateEi+0x238>
  319bbc:	21e2      	movs	r1, #226
  319bbe:	0089      	lsls	r1, r1, #2
  319bc0:	5861      	ldr	r1, [r4, r1]
  319bc2:	26e6      	movs	r6, #230
  319bc4:	6822      	ldr	r2, [r4, #0]
  319bc6:	9100      	str	r1, [sp, #0]
  319bc8:	21e4      	movs	r1, #228
  319bca:	0089      	lsls	r1, r1, #2
  319bcc:	5861      	ldr	r1, [r4, r1]
  319bce:	00b6      	lsls	r6, r6, #2
  319bd0:	59a3      	ldr	r3, [r4, r6]
  319bd2:	9101      	str	r1, [sp, #4]
  319bd4:	4690      	mov	r8, r2
  319bd6:	2100      	movs	r1, #0
  319bd8:	20c4      	movs	r0, #196
  319bda:	9102      	str	r1, [sp, #8]
  319bdc:	469a      	mov	sl, r3
  319bde:	4641      	mov	r1, r8
  319be0:	0040      	lsls	r0, r0, #1
  319be2:	23e5      	movs	r3, #229
  319be4:	5808      	ldr	r0, [r1, r0]
  319be6:	009b      	lsls	r3, r3, #2
  319be8:	58e2      	ldr	r2, [r4, r3]
  319bea:	23e1      	movs	r3, #225
  319bec:	009b      	lsls	r3, r3, #2
  319bee:	5ce3      	ldrb	r3, [r4, r3]
  319bf0:	4684      	mov	ip, r0
  319bf2:	4651      	mov	r1, sl
  319bf4:	1c20      	adds	r0, r4, #0
  319bf6:	47e0      	blx	ip
  319bf8:	59a3      	ldr	r3, [r4, r6]
  319bfa:	2b5b      	cmp	r3, #91
  319bfc:	d101      	bne.n	319c02 <_ZN9Character6UpdateEi+0x22e>
  319bfe:	f000 fd1b 	bl	31a638 <_ZN9Character6UpdateEi+0xc64>
  319c02:	23e6      	movs	r3, #230
  319c04:	2201      	movs	r2, #1
  319c06:	009b      	lsls	r3, r3, #2
  319c08:	4252      	negs	r2, r2
  319c0a:	50e2      	str	r2, [r4, r3]
  319c0c:	4b57      	ldr	r3, [pc, #348]	(319d6c <_ZN9Character6UpdateEi+0x398>)
  319c0e:	58e3      	ldr	r3, [r4, r3]
  319c10:	051a      	lsls	r2, r3, #20
  319c12:	d405      	bmi.n	319c20 <_ZN9Character6UpdateEi+0x24c>
  319c14:	1c20      	adds	r0, r4, #0
  319c16:	f774 fd9b 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  319c1a:	2800      	cmp	r0, #0
  319c1c:	d000      	beq.n	319c20 <_ZN9Character6UpdateEi+0x24c>
  319c1e:	e3bb      	b.n	31a398 <_ZN9Character6UpdateEi+0x9c4>
  319c20:	69a3      	ldr	r3, [r4, #24]
  319c22:	6b1b      	ldr	r3, [r3, #48]
  319c24:	881a      	ldrh	r2, [r3, #0]
  319c26:	4b57      	ldr	r3, [pc, #348]	(319d84 <_ZN9Character6UpdateEi+0x3b0>)
  319c28:	58eb      	ldr	r3, [r5, r3]
  319c2a:	681b      	ldr	r3, [r3, #0]
  319c2c:	429a      	cmp	r2, r3
  319c2e:	d100      	bne.n	319c32 <_ZN9Character6UpdateEi+0x25e>
  319c30:	e33d      	b.n	31a2ae <_ZN9Character6UpdateEi+0x8da>
  319c32:	4b55      	ldr	r3, [pc, #340]	(319d88 <_ZN9Character6UpdateEi+0x3b4>)
  319c34:	5ce3      	ldrb	r3, [r4, r3]
  319c36:	2b00      	cmp	r3, #0
  319c38:	d000      	beq.n	319c3c <_ZN9Character6UpdateEi+0x268>
  319c3a:	e2fe      	b.n	31a23a <_ZN9Character6UpdateEi+0x866>
  319c3c:	4b53      	ldr	r3, [pc, #332]	(319d8c <_ZN9Character6UpdateEi+0x3b8>)
  319c3e:	4698      	mov	r8, r3
  319c40:	5ce3      	ldrb	r3, [r4, r3]
  319c42:	2b00      	cmp	r3, #0
  319c44:	d000      	beq.n	319c48 <_ZN9Character6UpdateEi+0x274>
  319c46:	e2cf      	b.n	31a1e8 <_ZN9Character6UpdateEi+0x814>
  319c48:	4e51      	ldr	r6, [pc, #324]	(319d90 <_ZN9Character6UpdateEi+0x3bc>)
  319c4a:	59a3      	ldr	r3, [r4, r6]
  319c4c:	2b00      	cmp	r3, #0
  319c4e:	d000      	beq.n	319c52 <_ZN9Character6UpdateEi+0x27e>
  319c50:	e29c      	b.n	31a18c <_ZN9Character6UpdateEi+0x7b8>
  319c52:	4b50      	ldr	r3, [pc, #320]	(319d94 <_ZN9Character6UpdateEi+0x3c0>)
  319c54:	5ce3      	ldrb	r3, [r4, r3]
  319c56:	2b00      	cmp	r3, #0
  319c58:	d000      	beq.n	319c5c <_ZN9Character6UpdateEi+0x288>
  319c5a:	e28a      	b.n	31a172 <_ZN9Character6UpdateEi+0x79e>
  319c5c:	6822      	ldr	r2, [r4, #0]
  319c5e:	2388      	movs	r3, #136
  319c60:	005b      	lsls	r3, r3, #1
  319c62:	58d3      	ldr	r3, [r2, r3]
  319c64:	1c20      	adds	r0, r4, #0
  319c66:	4798      	blx	r3
  319c68:	2800      	cmp	r0, #0
  319c6a:	d06a      	beq.n	319d42 <_ZN9Character6UpdateEi+0x36e>
  319c6c:	23f5      	movs	r3, #245
  319c6e:	009b      	lsls	r3, r3, #2
  319c70:	5ce3      	ldrb	r3, [r4, r3]
  319c72:	2b00      	cmp	r3, #0
  319c74:	d065      	beq.n	319d42 <_ZN9Character6UpdateEi+0x36e>
  319c76:	4b48      	ldr	r3, [pc, #288]	(319d98 <_ZN9Character6UpdateEi+0x3c4>)
  319c78:	5ce3      	ldrb	r3, [r4, r3]
  319c7a:	2b00      	cmp	r3, #0
  319c7c:	d061      	beq.n	319d42 <_ZN9Character6UpdateEi+0x36e>
  319c7e:	1c20      	adds	r0, r4, #0
  319c80:	f7f3 fe9e 	bl	30d9c0 <_ZNK9Character13isBehindCoverEv>
  319c84:	2800      	cmp	r0, #0
  319c86:	d101      	bne.n	319c8c <_ZN9Character6UpdateEi+0x2b8>
  319c88:	f000 fc16 	bl	31a4b8 <_ZN9Character6UpdateEi+0xae4>
  319c8c:	1c20      	adds	r0, r4, #0
  319c8e:	f7f8 fa6d 	bl	31216c <_ZN9Character17updateCoverFacingEv>
  319c92:	4b41      	ldr	r3, [pc, #260]	(319d98 <_ZN9Character6UpdateEi+0x3c4>)
  319c94:	2200      	movs	r2, #0
  319c96:	54e2      	strb	r2, [r4, r3]
  319c98:	4b40      	ldr	r3, [pc, #256]	(319d9c <_ZN9Character6UpdateEi+0x3c8>)
  319c9a:	50e2      	str	r2, [r4, r3]
  319c9c:	2395      	movs	r3, #149
  319c9e:	00db      	lsls	r3, r3, #3
  319ca0:	54e2      	strb	r2, [r4, r3]
  319ca2:	1c20      	adds	r0, r4, #0
  319ca4:	f7f2 fbe4 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  319ca8:	1e06      	subs	r6, r0, #0
  319caa:	d14a      	bne.n	319d42 <_ZN9Character6UpdateEi+0x36e>
  319cac:	4a3c      	ldr	r2, [pc, #240]	(319da0 <_ZN9Character6UpdateEi+0x3cc>)
  319cae:	58a3      	ldr	r3, [r4, r2]
  319cb0:	4690      	mov	r8, r2
  319cb2:	2b00      	cmp	r3, #0
  319cb4:	d045      	beq.n	319d42 <_ZN9Character6UpdateEi+0x36e>
  319cb6:	6823      	ldr	r3, [r4, #0]
  319cb8:	af13      	add	r7, sp, #76
  319cba:	1c38      	adds	r0, r7, #0
  319cbc:	6ddb      	ldr	r3, [r3, #92]
  319cbe:	1c21      	adds	r1, r4, #0
  319cc0:	4798      	blx	r3
  319cc2:	4643      	mov	r3, r8
  319cc4:	58e1      	ldr	r1, [r4, r3]
  319cc6:	aa10      	add	r2, sp, #64
  319cc8:	1c10      	adds	r0, r2, #0
  319cca:	680b      	ldr	r3, [r1, #0]
  319ccc:	4690      	mov	r8, r2
  319cce:	6ddb      	ldr	r3, [r3, #92]
  319cd0:	4798      	blx	r3
  319cd2:	68b8      	ldr	r0, [r7, #8]
  319cd4:	4933      	ldr	r1, [pc, #204]	(319da4 <_ZN9Character6UpdateEi+0x3d0>)
  319cd6:	f765 e982 	blx	27efdc <_stack+0x1fefdc>
  319cda:	4643      	mov	r3, r8
  319cdc:	4681      	mov	r9, r0
  319cde:	60b8      	str	r0, [r7, #8]
  319ce0:	4930      	ldr	r1, [pc, #192]	(319da4 <_ZN9Character6UpdateEi+0x3d0>)
  319ce2:	6898      	ldr	r0, [r3, #8]
  319ce4:	f765 e97a 	blx	27efdc <_stack+0x1fefdc>
  319ce8:	4641      	mov	r1, r8
  319cea:	6088      	str	r0, [r1, #8]
  319cec:	4682      	mov	sl, r0
  319cee:	6848      	ldr	r0, [r1, #4]
  319cf0:	6879      	ldr	r1, [r7, #4]
  319cf2:	9643      	str	r6, [sp, #268]
  319cf4:	f764 edd6 	blx	27e8a4 <_stack+0x1fe8a4>
  319cf8:	aa0d      	add	r2, sp, #52
  319cfa:	9913      	ldr	r1, [sp, #76]
  319cfc:	4683      	mov	fp, r0
  319cfe:	9810      	ldr	r0, [sp, #64]
  319d00:	4690      	mov	r8, r2
  319d02:	f764 edd0 	blx	27e8a4 <_stack+0x1fe8a4>
  319d06:	4643      	mov	r3, r8
  319d08:	4659      	mov	r1, fp
  319d0a:	6059      	str	r1, [r3, #4]
  319d0c:	900d      	str	r0, [sp, #52]
  319d0e:	4649      	mov	r1, r9
  319d10:	4650      	mov	r0, sl
  319d12:	f764 edc8 	blx	27e8a4 <_stack+0x1fe8a4>
  319d16:	4642      	mov	r2, r8
  319d18:	ab43      	add	r3, sp, #268
  319d1a:	6090      	str	r0, [r2, #8]
  319d1c:	1c39      	adds	r1, r7, #0
  319d1e:	9304      	str	r3, [sp, #16]
  319d20:	1c20      	adds	r0, r4, #0
  319d22:	2300      	movs	r3, #0
  319d24:	9600      	str	r6, [sp, #0]
  319d26:	9601      	str	r6, [sp, #4]
  319d28:	9602      	str	r6, [sp, #8]
  319d2a:	9603      	str	r6, [sp, #12]
  319d2c:	9605      	str	r6, [sp, #20]
  319d2e:	f785 ff61 	bl	29fbf4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_>
  319d32:	4b1d      	ldr	r3, [pc, #116]	(319da8 <_ZN9Character6UpdateEi+0x3d4>)
  319d34:	58e2      	ldr	r2, [r4, r3]
  319d36:	9b43      	ldr	r3, [sp, #268]
  319d38:	1ad2      	subs	r2, r2, r3
  319d3a:	4253      	negs	r3, r2
  319d3c:	415a      	adcs	r2, r3
  319d3e:	4b1b      	ldr	r3, [pc, #108]	(319dac <_ZN9Character6UpdateEi+0x3d8>)
  319d40:	54e2      	strb	r2, [r4, r3]
  319d42:	4b1b      	ldr	r3, [pc, #108]	(319db0 <_ZN9Character6UpdateEi+0x3dc>)
  319d44:	5ce3      	ldrb	r3, [r4, r3]
  319d46:	2b00      	cmp	r3, #0
  319d48:	d000      	beq.n	319d4c <_ZN9Character6UpdateEi+0x378>
  319d4a:	e0ea      	b.n	319f22 <_ZN9Character6UpdateEi+0x54e>
  319d4c:	4b07      	ldr	r3, [pc, #28]	(319d6c <_ZN9Character6UpdateEi+0x398>)
  319d4e:	58e3      	ldr	r3, [r4, r3]
  319d50:	045a      	lsls	r2, r3, #17
  319d52:	d500      	bpl.n	319d56 <_ZN9Character6UpdateEi+0x382>
  319d54:	e399      	b.n	31a48a <_ZN9Character6UpdateEi+0xab6>
  319d56:	1c20      	adds	r0, r4, #0
  319d58:	f7f2 f9f4 	bl	30c144 <_ZNK9Character9isInWaterEv>
  319d5c:	2800      	cmp	r0, #0
  319d5e:	d000      	beq.n	319d62 <_ZN9Character6UpdateEi+0x38e>
  319d60:	e2aa      	b.n	31a2b8 <_ZN9Character6UpdateEi+0x8e4>
  319d62:	e027      	b.n	319db4 <_ZN9Character6UpdateEi+0x3e0>
  319d64:	000004ac 	.word	0x000004ac
  319d68:	0035a19c 	.word	0x0035a19c
  319d6c:	00000584 	.word	0x00000584
  319d70:	0000063c 	.word	0x0000063c
  319d74:	00002844 	.word	0x00002844
  319d78:	000004a1 	.word	0x000004a1
  319d7c:	000006ab 	.word	0x000006ab
  319d80:	00001dac 	.word	0x00001dac
  319d84:	00003674 	.word	0x00003674
  319d88:	00000664 	.word	0x00000664
  319d8c:	00000649 	.word	0x00000649
  319d90:	0000048c 	.word	0x0000048c
  319d94:	0000047d 	.word	0x0000047d
  319d98:	000003d5 	.word	0x000003d5
  319d9c:	00000684 	.word	0x00000684
  319da0:	0000064c 	.word	0x0000064c
  319da4:	42480000 	.word	0x42480000
  319da8:	0000042c 	.word	0x0000042c
  319dac:	0000047e 	.word	0x0000047e
  319db0:	00000665 	.word	0x00000665
  319db4:	4bd4      	ldr	r3, [pc, #848]	(31a108 <_ZN9Character6UpdateEi+0x734>)
  319db6:	58e0      	ldr	r0, [r4, r3]
  319db8:	f7f4 fba2 	bl	30e500 <_ZN9Character15stopParticlesFXEPN6glitch5scene10ISceneNodeE>
  319dbc:	26bc      	movs	r6, #188
  319dbe:	00b6      	lsls	r6, r6, #2
  319dc0:	59a3      	ldr	r3, [r4, r6]
  319dc2:	278e      	movs	r7, #142
  319dc4:	007f      	lsls	r7, r7, #1
  319dc6:	59db      	ldr	r3, [r3, r7]
  319dc8:	2201      	movs	r2, #1
  319dca:	4690      	mov	r8, r2
  319dcc:	4213      	tst	r3, r2
  319dce:	d000      	beq.n	319dd2 <_ZN9Character6UpdateEi+0x3fe>
  319dd0:	e34d      	b.n	31a46e <_ZN9Character6UpdateEi+0xa9a>
  319dd2:	1c20      	adds	r0, r4, #0
  319dd4:	f7f2 f9b6 	bl	30c144 <_ZNK9Character9isInWaterEv>
  319dd8:	2800      	cmp	r0, #0
  319dda:	d101      	bne.n	319de0 <_ZN9Character6UpdateEi+0x40c>
  319ddc:	f000 fc05 	bl	31a5ea <_ZN9Character6UpdateEi+0xc16>
  319de0:	23bc      	movs	r3, #188
  319de2:	009b      	lsls	r3, r3, #2
  319de4:	58e0      	ldr	r0, [r4, r3]
  319de6:	2800      	cmp	r0, #0
  319de8:	d010      	beq.n	319e0c <_ZN9Character6UpdateEi+0x438>
  319dea:	238e      	movs	r3, #142
  319dec:	005b      	lsls	r3, r3, #1
  319dee:	58c3      	ldr	r3, [r0, r3]
  319df0:	07d9      	lsls	r1, r3, #31
  319df2:	d50b      	bpl.n	319e0c <_ZN9Character6UpdateEi+0x438>
  319df4:	4ac5      	ldr	r2, [pc, #788]	(31a10c <_ZN9Character6UpdateEi+0x738>)
  319df6:	6803      	ldr	r3, [r0, #0]
  319df8:	2100      	movs	r1, #0
  319dfa:	58aa      	ldr	r2, [r5, r2]
  319dfc:	6c9b      	ldr	r3, [r3, #72]
  319dfe:	7a12      	ldrb	r2, [r2, #8]
  319e00:	2a00      	cmp	r2, #0
  319e02:	d002      	beq.n	319e0a <_ZN9Character6UpdateEi+0x436>
  319e04:	4ac2      	ldr	r2, [pc, #776]	(31a110 <_ZN9Character6UpdateEi+0x73c>)
  319e06:	58aa      	ldr	r2, [r5, r2]
  319e08:	7811      	ldrb	r1, [r2, #0]
  319e0a:	4798      	blx	r3
  319e0c:	4bc1      	ldr	r3, [pc, #772]	(31a114 <_ZN9Character6UpdateEi+0x740>)
  319e0e:	5ce3      	ldrb	r3, [r4, r3]
  319e10:	2b00      	cmp	r3, #0
  319e12:	d00b      	beq.n	319e2c <_ZN9Character6UpdateEi+0x458>
  319e14:	4bc0      	ldr	r3, [pc, #768]	(31a118 <_ZN9Character6UpdateEi+0x744>)
  319e16:	58e3      	ldr	r3, [r4, r3]
  319e18:	2b00      	cmp	r3, #0
  319e1a:	d007      	beq.n	319e2c <_ZN9Character6UpdateEi+0x458>
  319e1c:	6822      	ldr	r2, [r4, #0]
  319e1e:	2388      	movs	r3, #136
  319e20:	1c20      	adds	r0, r4, #0
  319e22:	58d3      	ldr	r3, [r2, r3]
  319e24:	4798      	blx	r3
  319e26:	2800      	cmp	r0, #0
  319e28:	d100      	bne.n	319e2c <_ZN9Character6UpdateEi+0x458>
  319e2a:	e33b      	b.n	31a4a4 <_ZN9Character6UpdateEi+0xad0>
  319e2c:	b045      	add	sp, #276
  319e2e:	bc3c      	pop	{r2, r3, r4, r5}
  319e30:	4690      	mov	r8, r2
  319e32:	4699      	mov	r9, r3
  319e34:	46a2      	mov	sl, r4
  319e36:	46ab      	mov	fp, r5
  319e38:	bdf0      	pop	{r4, r5, r6, r7, pc}
  319e3a:	238f      	movs	r3, #143
  319e3c:	00db      	lsls	r3, r3, #3
  319e3e:	50e6      	str	r6, [r4, r3]
  319e40:	4bb6      	ldr	r3, [pc, #728]	(31a11c <_ZN9Character6UpdateEi+0x748>)
  319e42:	58eb      	ldr	r3, [r5, r3]
  319e44:	781b      	ldrb	r3, [r3, #0]
  319e46:	2b00      	cmp	r3, #0
  319e48:	d100      	bne.n	319e4c <_ZN9Character6UpdateEi+0x478>
  319e4a:	e67d      	b.n	319b48 <_ZN9Character6UpdateEi+0x174>
  319e4c:	1c20      	adds	r0, r4, #0
  319e4e:	f7f2 fb0f 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  319e52:	2800      	cmp	r0, #0
  319e54:	d100      	bne.n	319e58 <_ZN9Character6UpdateEi+0x484>
  319e56:	e2c3      	b.n	31a3e0 <_ZN9Character6UpdateEi+0xa0c>
  319e58:	1c20      	adds	r0, r4, #0
  319e5a:	f7f2 fb09 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  319e5e:	1e06      	subs	r6, r0, #0
  319e60:	d158      	bne.n	319f14 <_ZN9Character6UpdateEi+0x540>
  319e62:	4aaf      	ldr	r2, [pc, #700]	(31a120 <_ZN9Character6UpdateEi+0x74c>)
  319e64:	58a3      	ldr	r3, [r4, r2]
  319e66:	4693      	mov	fp, r2
  319e68:	2b00      	cmp	r3, #0
  319e6a:	d053      	beq.n	319f14 <_ZN9Character6UpdateEi+0x540>
  319e6c:	ab1c      	add	r3, sp, #112
  319e6e:	469a      	mov	sl, r3
  319e70:	6823      	ldr	r3, [r4, #0]
  319e72:	4650      	mov	r0, sl
  319e74:	1c21      	adds	r1, r4, #0
  319e76:	6ddb      	ldr	r3, [r3, #92]
  319e78:	4798      	blx	r3
  319e7a:	4baa      	ldr	r3, [pc, #680]	(31a124 <_ZN9Character6UpdateEi+0x750>)
  319e7c:	aa19      	add	r2, sp, #100
  319e7e:	1c10      	adds	r0, r2, #0
  319e80:	58eb      	ldr	r3, [r5, r3]
  319e82:	4691      	mov	r9, r2
  319e84:	681b      	ldr	r3, [r3, #0]
  319e86:	1d19      	adds	r1, r3, #4
  319e88:	685b      	ldr	r3, [r3, #4]
  319e8a:	6ddb      	ldr	r3, [r3, #92]
  319e8c:	4798      	blx	r3
  319e8e:	9919      	ldr	r1, [sp, #100]
  319e90:	981c      	ldr	r0, [sp, #112]
  319e92:	f764 ed08 	blx	27e8a4 <_stack+0x1fe8a4>
  319e96:	4653      	mov	r3, sl
  319e98:	464a      	mov	r2, r9
  319e9a:	9007      	str	r0, [sp, #28]
  319e9c:	6851      	ldr	r1, [r2, #4]
  319e9e:	6858      	ldr	r0, [r3, #4]
  319ea0:	f764 ed00 	blx	27e8a4 <_stack+0x1fe8a4>
  319ea4:	464a      	mov	r2, r9
  319ea6:	4653      	mov	r3, sl
  319ea8:	9008      	str	r0, [sp, #32]
  319eaa:	6891      	ldr	r1, [r2, #8]
  319eac:	6898      	ldr	r0, [r3, #8]
  319eae:	f764 ecfa 	blx	27e8a4 <_stack+0x1fe8a4>
  319eb2:	4b96      	ldr	r3, [pc, #600]	(31a10c <_ZN9Character6UpdateEi+0x738>)
  319eb4:	4681      	mov	r9, r0
  319eb6:	58eb      	ldr	r3, [r5, r3]
  319eb8:	68d8      	ldr	r0, [r3, #12]
  319eba:	f764 ef6a 	blx	27ed90 <_stack+0x1fed90>
  319ebe:	21fc      	movs	r1, #252
  319ec0:	0589      	lsls	r1, r1, #22
  319ec2:	4682      	mov	sl, r0
  319ec4:	f765 e962 	blx	27f18c <_stack+0x1ff18c>
  319ec8:	1c01      	adds	r1, r0, #0
  319eca:	4650      	mov	r0, sl
  319ecc:	f765 e886 	blx	27efdc <_stack+0x1fefdc>
  319ed0:	1c01      	adds	r1, r0, #0
  319ed2:	f765 e95c 	blx	27f18c <_stack+0x1ff18c>
  319ed6:	9009      	str	r0, [sp, #36]
  319ed8:	9807      	ldr	r0, [sp, #28]
  319eda:	1c01      	adds	r1, r0, #0
  319edc:	f765 e956 	blx	27f18c <_stack+0x1ff18c>
  319ee0:	4682      	mov	sl, r0
  319ee2:	9808      	ldr	r0, [sp, #32]
  319ee4:	1c01      	adds	r1, r0, #0
  319ee6:	f765 e952 	blx	27f18c <_stack+0x1ff18c>
  319eea:	1c01      	adds	r1, r0, #0
  319eec:	4650      	mov	r0, sl
  319eee:	f765 e876 	blx	27efdc <_stack+0x1fefdc>
  319ef2:	4649      	mov	r1, r9
  319ef4:	4682      	mov	sl, r0
  319ef6:	4648      	mov	r0, r9
  319ef8:	f765 e948 	blx	27f18c <_stack+0x1ff18c>
  319efc:	1c01      	adds	r1, r0, #0
  319efe:	4650      	mov	r0, sl
  319f00:	f765 e86c 	blx	27efdc <_stack+0x1fefdc>
  319f04:	1c01      	adds	r1, r0, #0
  319f06:	9809      	ldr	r0, [sp, #36]
  319f08:	f764 ee6a 	blx	27ebe0 <_stack+0x1febe0>
  319f0c:	2800      	cmp	r0, #0
  319f0e:	d001      	beq.n	319f14 <_ZN9Character6UpdateEi+0x540>
  319f10:	f000 fc4e 	bl	31a7b0 <_ZN9Character6UpdateEi+0xddc>
  319f14:	239d      	movs	r3, #157
  319f16:	00db      	lsls	r3, r3, #3
  319f18:	58e0      	ldr	r0, [r4, r3]
  319f1a:	4641      	mov	r1, r8
  319f1c:	f7ae f990 	bl	2c8240 <_ZN12AIController6updateEi>
  319f20:	e612      	b.n	319b48 <_ZN9Character6UpdateEi+0x174>
  319f22:	4b81      	ldr	r3, [pc, #516]	(31a128 <_ZN9Character6UpdateEi+0x754>)
  319f24:	58e3      	ldr	r3, [r4, r3]
  319f26:	07d9      	lsls	r1, r3, #31
  319f28:	d400      	bmi.n	319f2c <_ZN9Character6UpdateEi+0x558>
  319f2a:	e711      	b.n	319d50 <_ZN9Character6UpdateEi+0x37c>
  319f2c:	1c20      	adds	r0, r4, #0
  319f2e:	2100      	movs	r1, #0
  319f30:	f7f5 ffc6 	bl	30fec0 <_ZN9Character23triggerSmallWaterSplashEf>
  319f34:	e742      	b.n	319dbc <_ZN9Character6UpdateEi+0x3e8>
  319f36:	1c38      	adds	r0, r7, #0
  319f38:	217f      	movs	r1, #127
  319f3a:	f01b fb6d 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  319f3e:	2800      	cmp	r0, #0
  319f40:	d000      	beq.n	319f44 <_ZN9Character6UpdateEi+0x570>
  319f42:	e25e      	b.n	31a402 <_ZN9Character6UpdateEi+0xa2e>
  319f44:	1c38      	adds	r0, r7, #0
  319f46:	217f      	movs	r1, #127
  319f48:	f01b fb56 	bl	3355f8 <_ZNK17CharacterAnimator21isCurrentSubAnimationEi>
  319f4c:	2800      	cmp	r0, #0
  319f4e:	d005      	beq.n	319f5c <_ZN9Character6UpdateEi+0x588>
  319f50:	4b76      	ldr	r3, [pc, #472]	(31a12c <_ZN9Character6UpdateEi+0x758>)
  319f52:	2201      	movs	r2, #1
  319f54:	54e2      	strb	r2, [r4, r3]
  319f56:	2200      	movs	r2, #0
  319f58:	3301      	adds	r3, #1
  319f5a:	54e2      	strb	r2, [r4, r3]
  319f5c:	6822      	ldr	r2, [r4, #0]
  319f5e:	239e      	movs	r3, #158
  319f60:	005b      	lsls	r3, r3, #1
  319f62:	58d3      	ldr	r3, [r2, r3]
  319f64:	1c20      	adds	r0, r4, #0
  319f66:	4798      	blx	r3
  319f68:	6803      	ldr	r3, [r0, #0]
  319f6a:	ae3a      	add	r6, sp, #232
  319f6c:	1c01      	adds	r1, r0, #0
  319f6e:	6ddb      	ldr	r3, [r3, #92]
  319f70:	1c30      	adds	r0, r6, #0
  319f72:	4798      	blx	r3
  319f74:	ab37      	add	r3, sp, #220
  319f76:	469a      	mov	sl, r3
  319f78:	6823      	ldr	r3, [r4, #0]
  319f7a:	4650      	mov	r0, sl
  319f7c:	1c21      	adds	r1, r4, #0
  319f7e:	6ddb      	ldr	r3, [r3, #92]
  319f80:	4798      	blx	r3
  319f82:	4652      	mov	r2, sl
  319f84:	6851      	ldr	r1, [r2, #4]
  319f86:	6870      	ldr	r0, [r6, #4]
  319f88:	f764 ec8c 	blx	27e8a4 <_stack+0x1fe8a4>
  319f8c:	4653      	mov	r3, sl
  319f8e:	6899      	ldr	r1, [r3, #8]
  319f90:	4681      	mov	r9, r0
  319f92:	68b0      	ldr	r0, [r6, #8]
  319f94:	f764 ec86 	blx	27e8a4 <_stack+0x1fe8a4>
  319f98:	9937      	ldr	r1, [sp, #220]
  319f9a:	4682      	mov	sl, r0
  319f9c:	983a      	ldr	r0, [sp, #232]
  319f9e:	f764 ec82 	blx	27e8a4 <_stack+0x1fe8a4>
  319fa2:	4b63      	ldr	r3, [pc, #396]	(31a130 <_ZN9Character6UpdateEi+0x75c>)
  319fa4:	4649      	mov	r1, r9
  319fa6:	26b8      	movs	r6, #184
  319fa8:	50e1      	str	r1, [r4, r3]
  319faa:	23b9      	movs	r3, #185
  319fac:	00f6      	lsls	r6, r6, #3
  319fae:	00db      	lsls	r3, r3, #3
  319fb0:	4652      	mov	r2, sl
  319fb2:	51a0      	str	r0, [r4, r6]
  319fb4:	50e2      	str	r2, [r4, r3]
  319fb6:	1c20      	adds	r0, r4, #0
  319fb8:	f774 fbca 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  319fbc:	2800      	cmp	r0, #0
  319fbe:	d100      	bne.n	319fc2 <_ZN9Character6UpdateEi+0x5ee>
  319fc0:	e55a      	b.n	319a78 <_ZN9Character6UpdateEi+0xa4>
  319fc2:	26ab      	movs	r6, #171
  319fc4:	00f6      	lsls	r6, r6, #3
  319fc6:	59a0      	ldr	r0, [r4, r6]
  319fc8:	f784 faa8 	bl	29e51c <_ZN17GameObjectManager6isBoatEP11LevelObject>
  319fcc:	2800      	cmp	r0, #0
  319fce:	d100      	bne.n	319fd2 <_ZN9Character6UpdateEi+0x5fe>
  319fd0:	e245      	b.n	31a45e <_ZN9Character6UpdateEi+0xa8a>
  319fd2:	f785 f93b 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  319fd6:	1c39      	adds	r1, r7, #0
  319fd8:	2202      	movs	r2, #2
  319fda:	f015 ff11 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  319fde:	6823      	ldr	r3, [r4, #0]
  319fe0:	269e      	movs	r6, #158
  319fe2:	0076      	lsls	r6, r6, #1
  319fe4:	4681      	mov	r9, r0
  319fe6:	599b      	ldr	r3, [r3, r6]
  319fe8:	1c20      	adds	r0, r4, #0
  319fea:	4798      	blx	r3
  319fec:	2800      	cmp	r0, #0
  319fee:	d014      	beq.n	31a01a <_ZN9Character6UpdateEi+0x646>
  319ff0:	4b50      	ldr	r3, [pc, #320]	(31a134 <_ZN9Character6UpdateEi+0x760>)
  319ff2:	1c20      	adds	r0, r4, #0
  319ff4:	58eb      	ldr	r3, [r5, r3]
  319ff6:	681b      	ldr	r3, [r3, #0]
  319ff8:	469a      	mov	sl, r3
  319ffa:	6823      	ldr	r3, [r4, #0]
  319ffc:	599b      	ldr	r3, [r3, r6]
  319ffe:	4798      	blx	r3
  31a000:	1c21      	adds	r1, r4, #0
  31a002:	1c02      	adds	r2, r0, #0
  31a004:	4650      	mov	r0, sl
  31a006:	f7ad fdb7 	bl	2c7b78 <_ZN13WeaponManager25isWeaponUsableFromVehicleER9CharacterP6Weapon>
  31a00a:	2800      	cmp	r0, #0
  31a00c:	d005      	beq.n	31a01a <_ZN9Character6UpdateEi+0x646>
  31a00e:	23cf      	movs	r3, #207
  31a010:	009b      	lsls	r3, r3, #2
  31a012:	58e3      	ldr	r3, [r4, r3]
  31a014:	4599      	cmp	r9, r3
  31a016:	d100      	bne.n	31a01a <_ZN9Character6UpdateEi+0x646>
  31a018:	e318      	b.n	31a64c <_ZN9Character6UpdateEi+0xc78>
  31a01a:	26ab      	movs	r6, #171
  31a01c:	00f6      	lsls	r6, r6, #3
  31a01e:	59a0      	ldr	r0, [r4, r6]
  31a020:	f784 fa7c 	bl	29e51c <_ZN17GameObjectManager6isBoatEP11LevelObject>
  31a024:	2800      	cmp	r0, #0
  31a026:	d100      	bne.n	31a02a <_ZN9Character6UpdateEi+0x656>
  31a028:	e526      	b.n	319a78 <_ZN9Character6UpdateEi+0xa4>
  31a02a:	59a0      	ldr	r0, [r4, r6]
  31a02c:	2100      	movs	r1, #0
  31a02e:	f02c fabd 	bl	3465ac <_ZN7Vehicle8getWheelEi>
  31a032:	6a40      	ldr	r0, [r0, #36]
  31a034:	2101      	movs	r1, #1
  31a036:	4682      	mov	sl, r0
  31a038:	59a0      	ldr	r0, [r4, r6]
  31a03a:	f02c fab7 	bl	3465ac <_ZN7Vehicle8getWheelEi>
  31a03e:	493e      	ldr	r1, [pc, #248]	(31a138 <_ZN9Character6UpdateEi+0x764>)
  31a040:	6a46      	ldr	r6, [r0, #36]
  31a042:	4650      	mov	r0, sl
  31a044:	f764 ebf8 	blx	27e838 <_stack+0x1fe838>
  31a048:	2800      	cmp	r0, #0
  31a04a:	d000      	beq.n	31a04e <_ZN9Character6UpdateEi+0x67a>
  31a04c:	e2c6      	b.n	31a5dc <_ZN9Character6UpdateEi+0xc08>
  31a04e:	1c30      	adds	r0, r6, #0
  31a050:	4939      	ldr	r1, [pc, #228]	(31a138 <_ZN9Character6UpdateEi+0x764>)
  31a052:	f764 ebf2 	blx	27e838 <_stack+0x1fe838>
  31a056:	2800      	cmp	r0, #0
  31a058:	d000      	beq.n	31a05c <_ZN9Character6UpdateEi+0x688>
  31a05a:	e2bf      	b.n	31a5dc <_ZN9Character6UpdateEi+0xc08>
  31a05c:	4b32      	ldr	r3, [pc, #200]	(31a128 <_ZN9Character6UpdateEi+0x754>)
  31a05e:	2180      	movs	r1, #128
  31a060:	58e2      	ldr	r2, [r4, r3]
  31a062:	438a      	bics	r2, r1
  31a064:	50e2      	str	r2, [r4, r3]
  31a066:	e507      	b.n	319a78 <_ZN9Character6UpdateEi+0xa4>
  31a068:	6802      	ldr	r2, [r0, #0]
  31a06a:	23ae      	movs	r3, #174
  31a06c:	005b      	lsls	r3, r3, #1
  31a06e:	58d3      	ldr	r3, [r2, r3]
  31a070:	2101      	movs	r1, #1
  31a072:	4798      	blx	r3
  31a074:	23af      	movs	r3, #175
  31a076:	00db      	lsls	r3, r3, #3
  31a078:	58e3      	ldr	r3, [r4, r3]
  31a07a:	2b00      	cmp	r3, #0
  31a07c:	dd00      	ble.n	31a080 <_ZN9Character6UpdateEi+0x6ac>
  31a07e:	e4bf      	b.n	319a00 <_ZN9Character6UpdateEi+0x2c>
  31a080:	269d      	movs	r6, #157
  31a082:	00f6      	lsls	r6, r6, #3
  31a084:	59a0      	ldr	r0, [r4, r6]
  31a086:	f7ae f873 	bl	2c8170 <_ZNK12AIController11getBehaviorEv>
  31a08a:	4b2c      	ldr	r3, [pc, #176]	(31a13c <_ZN9Character6UpdateEi+0x768>)
  31a08c:	58eb      	ldr	r3, [r5, r3]
  31a08e:	6819      	ldr	r1, [r3, #0]
  31a090:	4288      	cmp	r0, r1
  31a092:	d100      	bne.n	31a096 <_ZN9Character6UpdateEi+0x6c2>
  31a094:	e4b4      	b.n	319a00 <_ZN9Character6UpdateEi+0x2c>
  31a096:	4b2a      	ldr	r3, [pc, #168]	(31a140 <_ZN9Character6UpdateEi+0x76c>)
  31a098:	58e3      	ldr	r3, [r4, r3]
  31a09a:	2b00      	cmp	r3, #0
  31a09c:	d000      	beq.n	31a0a0 <_ZN9Character6UpdateEi+0x6cc>
  31a09e:	e4af      	b.n	319a00 <_ZN9Character6UpdateEi+0x2c>
  31a0a0:	59a0      	ldr	r0, [r4, r6]
  31a0a2:	f7ae f863 	bl	2c816c <_ZN12AIController11setBehaviorEPK8Behavior>
  31a0a6:	e4ab      	b.n	319a00 <_ZN9Character6UpdateEi+0x2c>
  31a0a8:	0493      	lsls	r3, r2, #18
  31a0aa:	d500      	bpl.n	31a0ae <_ZN9Character6UpdateEi+0x6da>
  31a0ac:	e4b9      	b.n	319a22 <_ZN9Character6UpdateEi+0x4e>
  31a0ae:	6822      	ldr	r2, [r4, #0]
  31a0b0:	23ba      	movs	r3, #186
  31a0b2:	005b      	lsls	r3, r3, #1
  31a0b4:	58d3      	ldr	r3, [r2, r3]
  31a0b6:	1c20      	adds	r0, r4, #0
  31a0b8:	4798      	blx	r3
  31a0ba:	2800      	cmp	r0, #0
  31a0bc:	d000      	beq.n	31a0c0 <_ZN9Character6UpdateEi+0x6ec>
  31a0be:	e4b0      	b.n	319a22 <_ZN9Character6UpdateEi+0x4e>
  31a0c0:	69e3      	ldr	r3, [r4, #28]
  31a0c2:	2b00      	cmp	r3, #0
  31a0c4:	d000      	beq.n	31a0c8 <_ZN9Character6UpdateEi+0x6f4>
  31a0c6:	e4ac      	b.n	319a22 <_ZN9Character6UpdateEi+0x4e>
  31a0c8:	1c20      	adds	r0, r4, #0
  31a0ca:	f7f2 f9d1 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  31a0ce:	2800      	cmp	r0, #0
  31a0d0:	d000      	beq.n	31a0d4 <_ZN9Character6UpdateEi+0x700>
  31a0d2:	e4a6      	b.n	319a22 <_ZN9Character6UpdateEi+0x4e>
  31a0d4:	4b1b      	ldr	r3, [pc, #108]	(31a144 <_ZN9Character6UpdateEi+0x770>)
  31a0d6:	58e0      	ldr	r0, [r4, r3]
  31a0d8:	4440      	add	r0, r8
  31a0da:	50e0      	str	r0, [r4, r3]
  31a0dc:	f764 ee58 	blx	27ed90 <_stack+0x1fed90>
  31a0e0:	4919      	ldr	r1, [pc, #100]	(31a148 <_ZN9Character6UpdateEi+0x774>)
  31a0e2:	f764 efe8 	blx	27f0b4 <_stack+0x1ff0b4>
  31a0e6:	4919      	ldr	r1, [pc, #100]	(31a14c <_ZN9Character6UpdateEi+0x778>)
  31a0e8:	f765 e850 	blx	27f18c <_stack+0x1ff18c>
  31a0ec:	4918      	ldr	r1, [pc, #96]	(31a150 <_ZN9Character6UpdateEi+0x77c>)
  31a0ee:	f764 ef76 	blx	27efdc <_stack+0x1fefdc>
  31a0f2:	f764 ec50 	blx	27e994 <_stack+0x1fe994>
  31a0f6:	2800      	cmp	r0, #0
  31a0f8:	db00      	blt.n	31a0fc <_ZN9Character6UpdateEi+0x728>
  31a0fa:	e25f      	b.n	31a5bc <_ZN9Character6UpdateEi+0xbe8>
  31a0fc:	88a2      	ldrh	r2, [r4, #4]
  31a0fe:	2380      	movs	r3, #128
  31a100:	015b      	lsls	r3, r3, #5
  31a102:	4313      	orrs	r3, r2
  31a104:	80a3      	strh	r3, [r4, #4]
  31a106:	e691      	b.n	319e2c <_ZN9Character6UpdateEi+0x458>
  31a108:	000004cc 	.word	0x000004cc
  31a10c:	00001354 	.word	0x00001354
  31a110:	000034ec 	.word	0x000034ec
  31a114:	00000451 	.word	0x00000451
  31a118:	0000064c 	.word	0x0000064c
  31a11c:	00001dac 	.word	0x00001dac
  31a120:	0000042c 	.word	0x0000042c
  31a124:	00002844 	.word	0x00002844
  31a128:	00000584 	.word	0x00000584
  31a12c:	000006ab 	.word	0x000006ab
  31a130:	000005c4 	.word	0x000005c4
  31a134:	00001224 	.word	0x00001224
  31a138:	c37a0000 	.word	0xc37a0000
  31a13c:	00000a44 	.word	0x00000a44
  31a140:	00000564 	.word	0x00000564
  31a144:	000004a4 	.word	0x000004a4
  31a148:	453b8000 	.word	0x453b8000
  31a14c:	c37f0000 	.word	0xc37f0000
  31a150:	437f0000 	.word	0x437f0000
  31a154:	0491      	lsls	r1, r2, #18
  31a156:	d500      	bpl.n	31a15a <_ZN9Character6UpdateEi+0x786>
  31a158:	e45e      	b.n	319a18 <_ZN9Character6UpdateEi+0x44>
  31a15a:	6822      	ldr	r2, [r4, #0]
  31a15c:	23ba      	movs	r3, #186
  31a15e:	005b      	lsls	r3, r3, #1
  31a160:	58d3      	ldr	r3, [r2, r3]
  31a162:	1c20      	adds	r0, r4, #0
  31a164:	4798      	blx	r3
  31a166:	2800      	cmp	r0, #0
  31a168:	d100      	bne.n	31a16c <_ZN9Character6UpdateEi+0x798>
  31a16a:	e1cd      	b.n	31a508 <_ZN9Character6UpdateEi+0xb34>
  31a16c:	59e2      	ldr	r2, [r4, r7]
  31a16e:	4016      	ands	r6, r2
  31a170:	e452      	b.n	319a18 <_ZN9Character6UpdateEi+0x44>
  31a172:	1c20      	adds	r0, r4, #0
  31a174:	f774 faec 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  31a178:	2800      	cmp	r0, #0
  31a17a:	d000      	beq.n	31a17e <_ZN9Character6UpdateEi+0x7aa>
  31a17c:	e56e      	b.n	319c5c <_ZN9Character6UpdateEi+0x288>
  31a17e:	6822      	ldr	r2, [r4, #0]
  31a180:	238a      	movs	r3, #138
  31a182:	005b      	lsls	r3, r3, #1
  31a184:	58d3      	ldr	r3, [r2, r3]
  31a186:	1c20      	adds	r0, r4, #0
  31a188:	4798      	blx	r3
  31a18a:	e567      	b.n	319c5c <_ZN9Character6UpdateEi+0x288>
  31a18c:	1c38      	adds	r0, r7, #0
  31a18e:	214d      	movs	r1, #77
  31a190:	f01b fa42 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  31a194:	2800      	cmp	r0, #0
  31a196:	d000      	beq.n	31a19a <_ZN9Character6UpdateEi+0x7c6>
  31a198:	e55b      	b.n	319c52 <_ZN9Character6UpdateEi+0x27e>
  31a19a:	1c38      	adds	r0, r7, #0
  31a19c:	215e      	movs	r1, #94
  31a19e:	f01b fa3b 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  31a1a2:	2800      	cmp	r0, #0
  31a1a4:	d000      	beq.n	31a1a8 <_ZN9Character6UpdateEi+0x7d4>
  31a1a6:	e554      	b.n	319c52 <_ZN9Character6UpdateEi+0x27e>
  31a1a8:	1c38      	adds	r0, r7, #0
  31a1aa:	215f      	movs	r1, #95
  31a1ac:	f01b fa34 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  31a1b0:	2800      	cmp	r0, #0
  31a1b2:	d000      	beq.n	31a1b6 <_ZN9Character6UpdateEi+0x7e2>
  31a1b4:	e54d      	b.n	319c52 <_ZN9Character6UpdateEi+0x27e>
  31a1b6:	1c38      	adds	r0, r7, #0
  31a1b8:	2193      	movs	r1, #147
  31a1ba:	f01b fa2d 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  31a1be:	2800      	cmp	r0, #0
  31a1c0:	d000      	beq.n	31a1c4 <_ZN9Character6UpdateEi+0x7f0>
  31a1c2:	e546      	b.n	319c52 <_ZN9Character6UpdateEi+0x27e>
  31a1c4:	2391      	movs	r3, #145
  31a1c6:	00db      	lsls	r3, r3, #3
  31a1c8:	2200      	movs	r2, #0
  31a1ca:	51a0      	str	r0, [r4, r6]
  31a1cc:	50e2      	str	r2, [r4, r3]
  31a1ce:	1c20      	adds	r0, r4, #0
  31a1d0:	f7f2 f94e 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  31a1d4:	2800      	cmp	r0, #0
  31a1d6:	d100      	bne.n	31a1da <_ZN9Character6UpdateEi+0x806>
  31a1d8:	e53b      	b.n	319c52 <_ZN9Character6UpdateEi+0x27e>
  31a1da:	f768 f915 	bl	282408 <_ZN11Application11GetInstanceEv>
  31a1de:	4be1      	ldr	r3, [pc, #900]	(31a564 <_ZN9Character6UpdateEi+0xb90>)
  31a1e0:	58c0      	ldr	r0, [r0, r3]
  31a1e2:	f7a6 ffa1 	bl	2c1128 <_ZN15CControlManager6unlockEv>
  31a1e6:	e534      	b.n	319c52 <_ZN9Character6UpdateEi+0x27e>
  31a1e8:	1c38      	adds	r0, r7, #0
  31a1ea:	2193      	movs	r1, #147
  31a1ec:	f01b fa14 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  31a1f0:	2800      	cmp	r0, #0
  31a1f2:	d000      	beq.n	31a1f6 <_ZN9Character6UpdateEi+0x822>
  31a1f4:	e528      	b.n	319c48 <_ZN9Character6UpdateEi+0x274>
  31a1f6:	1c38      	adds	r0, r7, #0
  31a1f8:	2197      	movs	r1, #151
  31a1fa:	f01b fa0d 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  31a1fe:	2800      	cmp	r0, #0
  31a200:	d000      	beq.n	31a204 <_ZN9Character6UpdateEi+0x830>
  31a202:	e521      	b.n	319c48 <_ZN9Character6UpdateEi+0x274>
  31a204:	1c38      	adds	r0, r7, #0
  31a206:	2198      	movs	r1, #152
  31a208:	f01b fa06 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  31a20c:	2800      	cmp	r0, #0
  31a20e:	d000      	beq.n	31a212 <_ZN9Character6UpdateEi+0x83e>
  31a210:	e51a      	b.n	319c48 <_ZN9Character6UpdateEi+0x274>
  31a212:	1c38      	adds	r0, r7, #0
  31a214:	21a0      	movs	r1, #160
  31a216:	f01b f9ff 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  31a21a:	2800      	cmp	r0, #0
  31a21c:	d000      	beq.n	31a220 <_ZN9Character6UpdateEi+0x84c>
  31a21e:	e513      	b.n	319c48 <_ZN9Character6UpdateEi+0x274>
  31a220:	1c38      	adds	r0, r7, #0
  31a222:	21a1      	movs	r1, #161
  31a224:	f01b f9f8 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  31a228:	1e06      	subs	r6, r0, #0
  31a22a:	d000      	beq.n	31a22e <_ZN9Character6UpdateEi+0x85a>
  31a22c:	e50c      	b.n	319c48 <_ZN9Character6UpdateEi+0x274>
  31a22e:	1c20      	adds	r0, r4, #0
  31a230:	f7f6 fc48 	bl	310ac4 <_ZN9Character15resetCollisionsEv>
  31a234:	4641      	mov	r1, r8
  31a236:	5466      	strb	r6, [r4, r1]
  31a238:	e506      	b.n	319c48 <_ZN9Character6UpdateEi+0x274>
  31a23a:	6822      	ldr	r2, [r4, #0]
  31a23c:	2388      	movs	r3, #136
  31a23e:	1c20      	adds	r0, r4, #0
  31a240:	58d3      	ldr	r3, [r2, r3]
  31a242:	4798      	blx	r3
  31a244:	2800      	cmp	r0, #0
  31a246:	d000      	beq.n	31a24a <_ZN9Character6UpdateEi+0x876>
  31a248:	e4f8      	b.n	319c3c <_ZN9Character6UpdateEi+0x268>
  31a24a:	4bc7      	ldr	r3, [pc, #796]	(31a568 <_ZN9Character6UpdateEi+0xb94>)
  31a24c:	58e3      	ldr	r3, [r4, r3]
  31a24e:	0459      	lsls	r1, r3, #17
  31a250:	d500      	bpl.n	31a254 <_ZN9Character6UpdateEi+0x880>
  31a252:	e178      	b.n	31a546 <_ZN9Character6UpdateEi+0xb72>
  31a254:	1c20      	adds	r0, r4, #0
  31a256:	f774 fa7b 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  31a25a:	1e06      	subs	r6, r0, #0
  31a25c:	d122      	bne.n	31a2a4 <_ZN9Character6UpdateEi+0x8d0>
  31a25e:	4bc3      	ldr	r3, [pc, #780]	(31a56c <_ZN9Character6UpdateEi+0xb98>)
  31a260:	a916      	add	r1, sp, #88
  31a262:	1c20      	adds	r0, r4, #0
  31a264:	58e3      	ldr	r3, [r4, r3]
  31a266:	9316      	str	r3, [sp, #88]
  31a268:	23cb      	movs	r3, #203
  31a26a:	00db      	lsls	r3, r3, #3
  31a26c:	58e3      	ldr	r3, [r4, r3]
  31a26e:	604b      	str	r3, [r1, #4]
  31a270:	4bbf      	ldr	r3, [pc, #764]	(31a570 <_ZN9Character6UpdateEi+0xb9c>)
  31a272:	58e3      	ldr	r3, [r4, r3]
  31a274:	608b      	str	r3, [r1, #8]
  31a276:	23cc      	movs	r3, #204
  31a278:	00db      	lsls	r3, r3, #3
  31a27a:	58e2      	ldr	r2, [r4, r3]
  31a27c:	f7f9 f858 	bl	313330 <_ZN9Character10turnTowardEN6glitch4core8vector3dIfEEf>
  31a280:	2800      	cmp	r0, #0
  31a282:	d100      	bne.n	31a286 <_ZN9Character6UpdateEi+0x8b2>
  31a284:	e4da      	b.n	319c3c <_ZN9Character6UpdateEi+0x268>
  31a286:	6822      	ldr	r2, [r4, #0]
  31a288:	2106      	movs	r1, #6
  31a28a:	9100      	str	r1, [sp, #0]
  31a28c:	23c4      	movs	r3, #196
  31a28e:	217d      	movs	r1, #125
  31a290:	005b      	lsls	r3, r3, #1
  31a292:	9101      	str	r1, [sp, #4]
  31a294:	9602      	str	r6, [sp, #8]
  31a296:	58d6      	ldr	r6, [r2, r3]
  31a298:	22fe      	movs	r2, #254
  31a29a:	1c20      	adds	r0, r4, #0
  31a29c:	2153      	movs	r1, #83
  31a29e:	0592      	lsls	r2, r2, #22
  31a2a0:	2300      	movs	r3, #0
  31a2a2:	47b0      	blx	r6
  31a2a4:	1c20      	adds	r0, r4, #0
  31a2a6:	2100      	movs	r1, #0
  31a2a8:	f7f2 fff6 	bl	30d298 <_ZN9Character12resetTurningEb>
  31a2ac:	e4c6      	b.n	319c3c <_ZN9Character6UpdateEi+0x268>
  31a2ae:	23af      	movs	r3, #175
  31a2b0:	00db      	lsls	r3, r3, #3
  31a2b2:	2200      	movs	r2, #0
  31a2b4:	50e2      	str	r2, [r4, r3]
  31a2b6:	e4bc      	b.n	319c32 <_ZN9Character6UpdateEi+0x25e>
  31a2b8:	4bab      	ldr	r3, [pc, #684]	(31a568 <_ZN9Character6UpdateEi+0xb94>)
  31a2ba:	58e3      	ldr	r3, [r4, r3]
  31a2bc:	07d9      	lsls	r1, r3, #31
  31a2be:	d400      	bmi.n	31a2c2 <_ZN9Character6UpdateEi+0x8ee>
  31a2c0:	e578      	b.n	319db4 <_ZN9Character6UpdateEi+0x3e0>
  31a2c2:	23ba      	movs	r3, #186
  31a2c4:	009b      	lsls	r3, r3, #2
  31a2c6:	ae0a      	add	r6, sp, #40
  31a2c8:	58e1      	ldr	r1, [r4, r3]
  31a2ca:	1c30      	adds	r0, r6, #0
  31a2cc:	f0cf f968 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  31a2d0:	68b1      	ldr	r1, [r6, #8]
  31a2d2:	48a8      	ldr	r0, [pc, #672]	(31a574 <_ZN9Character6UpdateEi+0xba0>)
  31a2d4:	f764 eae6 	blx	27e8a4 <_stack+0x1fe8a4>
  31a2d8:	1c01      	adds	r1, r0, #0
  31a2da:	1c20      	adds	r0, r4, #0
  31a2dc:	f7f5 fdf0 	bl	30fec0 <_ZN9Character23triggerSmallWaterSplashEf>
  31a2e0:	e56c      	b.n	319dbc <_ZN9Character6UpdateEi+0x3e8>
  31a2e2:	6823      	ldr	r3, [r4, #0]
  31a2e4:	1c20      	adds	r0, r4, #0
  31a2e6:	599b      	ldr	r3, [r3, r6]
  31a2e8:	4798      	blx	r3
  31a2ea:	f7ab f923 	bl	2c5534 <_ZNK6Weapon7getClipEv>
  31a2ee:	2801      	cmp	r0, #1
  31a2f0:	d100      	bne.n	31a2f4 <_ZN9Character6UpdateEi+0x920>
  31a2f2:	e1a6      	b.n	31a642 <_ZN9Character6UpdateEi+0xc6e>
  31a2f4:	4ba0      	ldr	r3, [pc, #640]	(31a578 <_ZN9Character6UpdateEi+0xba4>)
  31a2f6:	5ce3      	ldrb	r3, [r4, r3]
  31a2f8:	2b00      	cmp	r3, #0
  31a2fa:	d100      	bne.n	31a2fe <_ZN9Character6UpdateEi+0x92a>
  31a2fc:	e0e5      	b.n	31a4ca <_ZN9Character6UpdateEi+0xaf6>
  31a2fe:	6823      	ldr	r3, [r4, #0]
  31a300:	279e      	movs	r7, #158
  31a302:	007f      	lsls	r7, r7, #1
  31a304:	59db      	ldr	r3, [r3, r7]
  31a306:	1c20      	adds	r0, r4, #0
  31a308:	4798      	blx	r3
  31a30a:	2190      	movs	r1, #144
  31a30c:	5846      	ldr	r6, [r0, r1]
  31a30e:	1c20      	adds	r0, r4, #0
  31a310:	468a      	mov	sl, r1
  31a312:	6833      	ldr	r3, [r6, #0]
  31a314:	68db      	ldr	r3, [r3, #12]
  31a316:	4699      	mov	r9, r3
  31a318:	6823      	ldr	r3, [r4, #0]
  31a31a:	59db      	ldr	r3, [r3, r7]
  31a31c:	4798      	blx	r3
  31a31e:	4652      	mov	r2, sl
  31a320:	5883      	ldr	r3, [r0, r2]
  31a322:	1c30      	adds	r0, r6, #0
  31a324:	6919      	ldr	r1, [r3, #16]
  31a326:	47c8      	blx	r9
  31a328:	4b93      	ldr	r3, [pc, #588]	(31a578 <_ZN9Character6UpdateEi+0xba4>)
  31a32a:	5ce3      	ldrb	r3, [r4, r3]
  31a32c:	2b00      	cmp	r3, #0
  31a32e:	d004      	beq.n	31a33a <_ZN9Character6UpdateEi+0x966>
  31a330:	4b92      	ldr	r3, [pc, #584]	(31a57c <_ZN9Character6UpdateEi+0xba8>)
  31a332:	5ce3      	ldrb	r3, [r4, r3]
  31a334:	2b00      	cmp	r3, #0
  31a336:	d100      	bne.n	31a33a <_ZN9Character6UpdateEi+0x966>
  31a338:	e171      	b.n	31a61e <_ZN9Character6UpdateEi+0xc4a>
  31a33a:	f7ee fd25 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  31a33e:	f7ec fd0b 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  31a342:	2800      	cmp	r0, #0
  31a344:	d101      	bne.n	31a34a <_ZN9Character6UpdateEi+0x976>
  31a346:	f7ff fb7e 	bl	319a46 <_ZN9Character6UpdateEi+0x72>
  31a34a:	6823      	ldr	r3, [r4, #0]
  31a34c:	279e      	movs	r7, #158
  31a34e:	007f      	lsls	r7, r7, #1
  31a350:	59db      	ldr	r3, [r3, r7]
  31a352:	1c20      	adds	r0, r4, #0
  31a354:	4798      	blx	r3
  31a356:	2390      	movs	r3, #144
  31a358:	58c6      	ldr	r6, [r0, r3]
  31a35a:	469a      	mov	sl, r3
  31a35c:	1c20      	adds	r0, r4, #0
  31a35e:	6833      	ldr	r3, [r6, #0]
  31a360:	68db      	ldr	r3, [r3, #12]
  31a362:	4699      	mov	r9, r3
  31a364:	6823      	ldr	r3, [r4, #0]
  31a366:	59db      	ldr	r3, [r3, r7]
  31a368:	4798      	blx	r3
  31a36a:	4651      	mov	r1, sl
  31a36c:	5843      	ldr	r3, [r0, r1]
  31a36e:	1c30      	adds	r0, r6, #0
  31a370:	6919      	ldr	r1, [r3, #16]
  31a372:	47c8      	blx	r9
  31a374:	6823      	ldr	r3, [r4, #0]
  31a376:	1c20      	adds	r0, r4, #0
  31a378:	59db      	ldr	r3, [r3, r7]
  31a37a:	4798      	blx	r3
  31a37c:	238c      	movs	r3, #140
  31a37e:	58c0      	ldr	r0, [r0, r3]
  31a380:	2100      	movs	r1, #0
  31a382:	6803      	ldr	r3, [r0, #0]
  31a384:	6c9b      	ldr	r3, [r3, #72]
  31a386:	4798      	blx	r3
  31a388:	4b7b      	ldr	r3, [pc, #492]	(31a578 <_ZN9Character6UpdateEi+0xba4>)
  31a38a:	2201      	movs	r2, #1
  31a38c:	54e2      	strb	r2, [r4, r3]
  31a38e:	2200      	movs	r2, #0
  31a390:	3301      	adds	r3, #1
  31a392:	54e2      	strb	r2, [r4, r3]
  31a394:	f7ff fb57 	bl	319a46 <_ZN9Character6UpdateEi+0x72>
  31a398:	26ab      	movs	r6, #171
  31a39a:	00f6      	lsls	r6, r6, #3
  31a39c:	59a0      	ldr	r0, [r4, r6]
  31a39e:	239e      	movs	r3, #158
  31a3a0:	005b      	lsls	r3, r3, #1
  31a3a2:	6802      	ldr	r2, [r0, #0]
  31a3a4:	58d3      	ldr	r3, [r2, r3]
  31a3a6:	4798      	blx	r3
  31a3a8:	2800      	cmp	r0, #0
  31a3aa:	d000      	beq.n	31a3ae <_ZN9Character6UpdateEi+0x9da>
  31a3ac:	e438      	b.n	319c20 <_ZN9Character6UpdateEi+0x24c>
  31a3ae:	59a0      	ldr	r0, [r4, r6]
  31a3b0:	23a0      	movs	r3, #160
  31a3b2:	005b      	lsls	r3, r3, #1
  31a3b4:	6802      	ldr	r2, [r0, #0]
  31a3b6:	58d3      	ldr	r3, [r2, r3]
  31a3b8:	4798      	blx	r3
  31a3ba:	2800      	cmp	r0, #0
  31a3bc:	d000      	beq.n	31a3c0 <_ZN9Character6UpdateEi+0x9ec>
  31a3be:	e42f      	b.n	319c20 <_ZN9Character6UpdateEi+0x24c>
  31a3c0:	4b6f      	ldr	r3, [pc, #444]	(31a580 <_ZN9Character6UpdateEi+0xbac>)
  31a3c2:	5ce3      	ldrb	r3, [r4, r3]
  31a3c4:	2b00      	cmp	r3, #0
  31a3c6:	d100      	bne.n	31a3ca <_ZN9Character6UpdateEi+0x9f6>
  31a3c8:	e101      	b.n	31a5ce <_ZN9Character6UpdateEi+0xbfa>
  31a3ca:	238e      	movs	r3, #142
  31a3cc:	00db      	lsls	r3, r3, #3
  31a3ce:	58e1      	ldr	r1, [r4, r3]
  31a3d0:	238f      	movs	r3, #143
  31a3d2:	00db      	lsls	r3, r3, #3
  31a3d4:	58e2      	ldr	r2, [r4, r3]
  31a3d6:	1c20      	adds	r0, r4, #0
  31a3d8:	f7f4 ff3e 	bl	30f258 <_ZN9Character4leanEff>
  31a3dc:	f7ff fc20 	bl	319c20 <_ZN9Character6UpdateEi+0x24c>
  31a3e0:	6922      	ldr	r2, [r4, #16]
  31a3e2:	2a00      	cmp	r2, #0
  31a3e4:	d005      	beq.n	31a3f2 <_ZN9Character6UpdateEi+0xa1e>
  31a3e6:	238e      	movs	r3, #142
  31a3e8:	005b      	lsls	r3, r3, #1
  31a3ea:	58d3      	ldr	r3, [r2, r3]
  31a3ec:	07d9      	lsls	r1, r3, #31
  31a3ee:	d500      	bpl.n	31a3f2 <_ZN9Character6UpdateEi+0xa1e>
  31a3f0:	e532      	b.n	319e58 <_ZN9Character6UpdateEi+0x484>
  31a3f2:	1c20      	adds	r0, r4, #0
  31a3f4:	f774 f9ac 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  31a3f8:	2800      	cmp	r0, #0
  31a3fa:	d000      	beq.n	31a3fe <_ZN9Character6UpdateEi+0xa2a>
  31a3fc:	e52c      	b.n	319e58 <_ZN9Character6UpdateEi+0x484>
  31a3fe:	f7ff fba3 	bl	319b48 <_ZN9Character6UpdateEi+0x174>
  31a402:	6823      	ldr	r3, [r4, #0]
  31a404:	1c20      	adds	r0, r4, #0
  31a406:	599b      	ldr	r3, [r3, r6]
  31a408:	4798      	blx	r3
  31a40a:	2280      	movs	r2, #128
  31a40c:	6803      	ldr	r3, [r0, #0]
  31a40e:	0052      	lsls	r2, r2, #1
  31a410:	446a      	add	r2, sp
  31a412:	1c01      	adds	r1, r0, #0
  31a414:	6ddb      	ldr	r3, [r3, #92]
  31a416:	1c10      	adds	r0, r2, #0
  31a418:	4692      	mov	sl, r2
  31a41a:	4798      	blx	r3
  31a41c:	ab3d      	add	r3, sp, #244
  31a41e:	4699      	mov	r9, r3
  31a420:	6823      	ldr	r3, [r4, #0]
  31a422:	4648      	mov	r0, r9
  31a424:	1c21      	adds	r1, r4, #0
  31a426:	6ddb      	ldr	r3, [r3, #92]
  31a428:	4798      	blx	r3
  31a42a:	4651      	mov	r1, sl
  31a42c:	464a      	mov	r2, r9
  31a42e:	6888      	ldr	r0, [r1, #8]
  31a430:	6891      	ldr	r1, [r2, #8]
  31a432:	f764 ea38 	blx	27e8a4 <_stack+0x1fe8a4>
  31a436:	26b9      	movs	r6, #185
  31a438:	00f6      	lsls	r6, r6, #3
  31a43a:	1c01      	adds	r1, r0, #0
  31a43c:	59a0      	ldr	r0, [r4, r6]
  31a43e:	f764 e9fc 	blx	27e838 <_stack+0x1fe838>
  31a442:	2800      	cmp	r0, #0
  31a444:	d100      	bne.n	31a448 <_ZN9Character6UpdateEi+0xa74>
  31a446:	e57d      	b.n	319f44 <_ZN9Character6UpdateEi+0x570>
  31a448:	4b4e      	ldr	r3, [pc, #312]	(31a584 <_ZN9Character6UpdateEi+0xbb0>)
  31a44a:	5ce2      	ldrb	r2, [r4, r3]
  31a44c:	2a00      	cmp	r2, #0
  31a44e:	d100      	bne.n	31a452 <_ZN9Character6UpdateEi+0xa7e>
  31a450:	e578      	b.n	319f44 <_ZN9Character6UpdateEi+0x570>
  31a452:	4a4d      	ldr	r2, [pc, #308]	(31a588 <_ZN9Character6UpdateEi+0xbb4>)
  31a454:	2101      	movs	r1, #1
  31a456:	54a1      	strb	r1, [r4, r2]
  31a458:	2200      	movs	r2, #0
  31a45a:	54e2      	strb	r2, [r4, r3]
  31a45c:	e572      	b.n	319f44 <_ZN9Character6UpdateEi+0x570>
  31a45e:	59a0      	ldr	r0, [r4, r6]
  31a460:	f784 f850 	bl	29e504 <_ZN17GameObjectManager6isMotoEP11LevelObject>
  31a464:	2800      	cmp	r0, #0
  31a466:	d101      	bne.n	31a46c <_ZN9Character6UpdateEi+0xa98>
  31a468:	f7ff fb06 	bl	319a78 <_ZN9Character6UpdateEi+0xa4>
  31a46c:	e5b1      	b.n	319fd2 <_ZN9Character6UpdateEi+0x5fe>
  31a46e:	1c20      	adds	r0, r4, #0
  31a470:	f7f1 fe68 	bl	30c144 <_ZNK9Character9isInWaterEv>
  31a474:	2800      	cmp	r0, #0
  31a476:	d034      	beq.n	31a4e2 <_ZN9Character6UpdateEi+0xb0e>
  31a478:	26bc      	movs	r6, #188
  31a47a:	00b6      	lsls	r6, r6, #2
  31a47c:	59a0      	ldr	r0, [r4, r6]
  31a47e:	2100      	movs	r1, #0
  31a480:	6803      	ldr	r3, [r0, #0]
  31a482:	6c9b      	ldr	r3, [r3, #72]
  31a484:	4798      	blx	r3
  31a486:	59a0      	ldr	r0, [r4, r6]
  31a488:	e4ad      	b.n	319de6 <_ZN9Character6UpdateEi+0x412>
  31a48a:	049a      	lsls	r2, r3, #18
  31a48c:	d500      	bpl.n	31a490 <_ZN9Character6UpdateEi+0xabc>
  31a48e:	e462      	b.n	319d56 <_ZN9Character6UpdateEi+0x382>
  31a490:	6822      	ldr	r2, [r4, #0]
  31a492:	23ba      	movs	r3, #186
  31a494:	005b      	lsls	r3, r3, #1
  31a496:	58d3      	ldr	r3, [r2, r3]
  31a498:	1c20      	adds	r0, r4, #0
  31a49a:	4798      	blx	r3
  31a49c:	2800      	cmp	r0, #0
  31a49e:	d000      	beq.n	31a4a2 <_ZN9Character6UpdateEi+0xace>
  31a4a0:	e459      	b.n	319d56 <_ZN9Character6UpdateEi+0x382>
  31a4a2:	e487      	b.n	319db4 <_ZN9Character6UpdateEi+0x3e0>
  31a4a4:	1c20      	adds	r0, r4, #0
  31a4a6:	f7f2 f9d9 	bl	30c85c <_ZNK9Character12isKnockedOutEv>
  31a4aa:	2800      	cmp	r0, #0
  31a4ac:	d000      	beq.n	31a4b0 <_ZN9Character6UpdateEi+0xadc>
  31a4ae:	e4bd      	b.n	319e2c <_ZN9Character6UpdateEi+0x458>
  31a4b0:	1c20      	adds	r0, r4, #0
  31a4b2:	f7f3 f8a9 	bl	30d608 <_ZN9Character10onAttackedEv>
  31a4b6:	e4b9      	b.n	319e2c <_ZN9Character6UpdateEi+0x458>
  31a4b8:	1c20      	adds	r0, r4, #0
  31a4ba:	f7f3 fa71 	bl	30d9a0 <_ZNK9Character18isGoingBehindCoverEv>
  31a4be:	2800      	cmp	r0, #0
  31a4c0:	d101      	bne.n	31a4c6 <_ZN9Character6UpdateEi+0xaf2>
  31a4c2:	f7ff fbee 	bl	319ca2 <_ZN9Character6UpdateEi+0x2ce>
  31a4c6:	f7ff fbe1 	bl	319c8c <_ZN9Character6UpdateEi+0x2b8>
  31a4ca:	6822      	ldr	r2, [r4, #0]
  31a4cc:	239e      	movs	r3, #158
  31a4ce:	005b      	lsls	r3, r3, #1
  31a4d0:	58d3      	ldr	r3, [r2, r3]
  31a4d2:	1c20      	adds	r0, r4, #0
  31a4d4:	4798      	blx	r3
  31a4d6:	f7ab f82d 	bl	2c5534 <_ZNK6Weapon7getClipEv>
  31a4da:	2800      	cmp	r0, #0
  31a4dc:	d000      	beq.n	31a4e0 <_ZN9Character6UpdateEi+0xb0c>
  31a4de:	e723      	b.n	31a328 <_ZN9Character6UpdateEi+0x954>
  31a4e0:	e70d      	b.n	31a2fe <_ZN9Character6UpdateEi+0x92a>
  31a4e2:	1c20      	adds	r0, r4, #0
  31a4e4:	f774 f934 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  31a4e8:	2800      	cmp	r0, #0
  31a4ea:	d1c5      	bne.n	31a478 <_ZN9Character6UpdateEi+0xaa4>
  31a4ec:	6822      	ldr	r2, [r4, #0]
  31a4ee:	2388      	movs	r3, #136
  31a4f0:	1c20      	adds	r0, r4, #0
  31a4f2:	58d3      	ldr	r3, [r2, r3]
  31a4f4:	4798      	blx	r3
  31a4f6:	2800      	cmp	r0, #0
  31a4f8:	d1be      	bne.n	31a478 <_ZN9Character6UpdateEi+0xaa4>
  31a4fa:	59a0      	ldr	r0, [r4, r6]
  31a4fc:	4641      	mov	r1, r8
  31a4fe:	59c3      	ldr	r3, [r0, r7]
  31a500:	420b      	tst	r3, r1
  31a502:	d000      	beq.n	31a506 <_ZN9Character6UpdateEi+0xb32>
  31a504:	e46f      	b.n	319de6 <_ZN9Character6UpdateEi+0x412>
  31a506:	e464      	b.n	319dd2 <_ZN9Character6UpdateEi+0x3fe>
  31a508:	4b20      	ldr	r3, [pc, #128]	(31a58c <_ZN9Character6UpdateEi+0xbb8>)
  31a50a:	58e0      	ldr	r0, [r4, r3]
  31a50c:	2800      	cmp	r0, #0
  31a50e:	d100      	bne.n	31a512 <_ZN9Character6UpdateEi+0xb3e>
  31a510:	e62c      	b.n	31a16c <_ZN9Character6UpdateEi+0x798>
  31a512:	6803      	ldr	r3, [r0, #0]
  31a514:	2100      	movs	r1, #0
  31a516:	6c9b      	ldr	r3, [r3, #72]
  31a518:	4798      	blx	r3
  31a51a:	1c20      	adds	r0, r4, #0
  31a51c:	f7f5 fd42 	bl	30ffa4 <_ZN9Character15freeFireObjectsEv>
  31a520:	e624      	b.n	31a16c <_ZN9Character6UpdateEi+0x798>
  31a522:	f76e f87b 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  31a526:	2201      	movs	r2, #1
  31a528:	2363      	movs	r3, #99
  31a52a:	54c2      	strb	r2, [r0, r3]
  31a52c:	f7ff fad7 	bl	319ade <_ZN9Character6UpdateEi+0x10a>
  31a530:	4b17      	ldr	r3, [pc, #92]	(31a590 <_ZN9Character6UpdateEi+0xbbc>)
  31a532:	2200      	movs	r2, #0
  31a534:	2140      	movs	r1, #64
  31a536:	54e2      	strb	r2, [r4, r3]
  31a538:	238c      	movs	r3, #140
  31a53a:	00db      	lsls	r3, r3, #3
  31a53c:	58e2      	ldr	r2, [r4, r3]
  31a53e:	438a      	bics	r2, r1
  31a540:	50e2      	str	r2, [r4, r3]
  31a542:	f7ff fad3 	bl	319aec <_ZN9Character6UpdateEi+0x118>
  31a546:	049a      	lsls	r2, r3, #18
  31a548:	d500      	bpl.n	31a54c <_ZN9Character6UpdateEi+0xb78>
  31a54a:	e683      	b.n	31a254 <_ZN9Character6UpdateEi+0x880>
  31a54c:	6822      	ldr	r2, [r4, #0]
  31a54e:	23ba      	movs	r3, #186
  31a550:	005b      	lsls	r3, r3, #1
  31a552:	58d3      	ldr	r3, [r2, r3]
  31a554:	1c20      	adds	r0, r4, #0
  31a556:	4798      	blx	r3
  31a558:	2800      	cmp	r0, #0
  31a55a:	d000      	beq.n	31a55e <_ZN9Character6UpdateEi+0xb8a>
  31a55c:	e67a      	b.n	31a254 <_ZN9Character6UpdateEi+0x880>
  31a55e:	f7ff fb6d 	bl	319c3c <_ZN9Character6UpdateEi+0x268>
  31a562:	46c0      	nop			(mov r8, r8)
  31a564:	000179e4 	.word	0x000179e4
  31a568:	00000584 	.word	0x00000584
  31a56c:	00000654 	.word	0x00000654
  31a570:	0000065c 	.word	0x0000065c
  31a574:	c2480000 	.word	0xc2480000
  31a578:	00000444 	.word	0x00000444
  31a57c:	00000445 	.word	0x00000445
  31a580:	00000474 	.word	0x00000474
  31a584:	000006ac 	.word	0x000006ac
  31a588:	000006ab 	.word	0x000006ab
  31a58c:	000004c4 	.word	0x000004c4
  31a590:	00000451 	.word	0x00000451
  31a594:	6823      	ldr	r3, [r4, #0]
  31a596:	269e      	movs	r6, #158
  31a598:	0076      	lsls	r6, r6, #1
  31a59a:	599b      	ldr	r3, [r3, r6]
  31a59c:	1c20      	adds	r0, r4, #0
  31a59e:	4798      	blx	r3
  31a5a0:	f7aa ffc0 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  31a5a4:	280e      	cmp	r0, #14
  31a5a6:	d000      	beq.n	31a5aa <_ZN9Character6UpdateEi+0xbd6>
  31a5a8:	e0f7      	b.n	31a79a <_ZN9Character6UpdateEi+0xdc6>
  31a5aa:	f767 ff2d 	bl	282408 <_ZN11Application11GetInstanceEv>
  31a5ae:	4b95      	ldr	r3, [pc, #596]	(31a804 <_ZN9Character6UpdateEi+0xe30>)
  31a5b0:	2101      	movs	r1, #1
  31a5b2:	58c0      	ldr	r0, [r0, r3]
  31a5b4:	f7a6 fe8c 	bl	2c12d0 <_ZN15CControlManager12enterSnipingEb>
  31a5b8:	f7ff faac 	bl	319b14 <_ZN9Character6UpdateEi+0x140>
  31a5bc:	28fe      	cmp	r0, #254
  31a5be:	dd01      	ble.n	31a5c4 <_ZN9Character6UpdateEi+0xbf0>
  31a5c0:	f7ff fa2f 	bl	319a22 <_ZN9Character6UpdateEi+0x4e>
  31a5c4:	2800      	cmp	r0, #0
  31a5c6:	d001      	beq.n	31a5cc <_ZN9Character6UpdateEi+0xbf8>
  31a5c8:	f7ff fa2b 	bl	319a22 <_ZN9Character6UpdateEi+0x4e>
  31a5cc:	e596      	b.n	31a0fc <_ZN9Character6UpdateEi+0x728>
  31a5ce:	238e      	movs	r3, #142
  31a5d0:	00db      	lsls	r3, r3, #3
  31a5d2:	58e1      	ldr	r1, [r4, r3]
  31a5d4:	2380      	movs	r3, #128
  31a5d6:	061b      	lsls	r3, r3, #24
  31a5d8:	18c9      	adds	r1, r1, r3
  31a5da:	e6f9      	b.n	31a3d0 <_ZN9Character6UpdateEi+0x9fc>
  31a5dc:	4b8a      	ldr	r3, [pc, #552]	(31a808 <_ZN9Character6UpdateEi+0xe34>)
  31a5de:	2280      	movs	r2, #128
  31a5e0:	58e1      	ldr	r1, [r4, r3]
  31a5e2:	430a      	orrs	r2, r1
  31a5e4:	50e2      	str	r2, [r4, r3]
  31a5e6:	f7ff fa47 	bl	319a78 <_ZN9Character6UpdateEi+0xa4>
  31a5ea:	1c20      	adds	r0, r4, #0
  31a5ec:	f774 f8b0 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  31a5f0:	2800      	cmp	r0, #0
  31a5f2:	d001      	beq.n	31a5f8 <_ZN9Character6UpdateEi+0xc24>
  31a5f4:	f7ff fbf4 	bl	319de0 <_ZN9Character6UpdateEi+0x40c>
  31a5f8:	6822      	ldr	r2, [r4, #0]
  31a5fa:	2388      	movs	r3, #136
  31a5fc:	1c20      	adds	r0, r4, #0
  31a5fe:	58d3      	ldr	r3, [r2, r3]
  31a600:	4798      	blx	r3
  31a602:	2800      	cmp	r0, #0
  31a604:	d001      	beq.n	31a60a <_ZN9Character6UpdateEi+0xc36>
  31a606:	f7ff fbeb 	bl	319de0 <_ZN9Character6UpdateEi+0x40c>
  31a60a:	26bc      	movs	r6, #188
  31a60c:	00b6      	lsls	r6, r6, #2
  31a60e:	59a0      	ldr	r0, [r4, r6]
  31a610:	2101      	movs	r1, #1
  31a612:	6803      	ldr	r3, [r0, #0]
  31a614:	6c9b      	ldr	r3, [r3, #72]
  31a616:	4798      	blx	r3
  31a618:	59a0      	ldr	r0, [r4, r6]
  31a61a:	f7ff fbe4 	bl	319de6 <_ZN9Character6UpdateEi+0x412>
  31a61e:	6822      	ldr	r2, [r4, #0]
  31a620:	239e      	movs	r3, #158
  31a622:	005b      	lsls	r3, r3, #1
  31a624:	58d3      	ldr	r3, [r2, r3]
  31a626:	1c20      	adds	r0, r4, #0
  31a628:	4798      	blx	r3
  31a62a:	238c      	movs	r3, #140
  31a62c:	58c0      	ldr	r0, [r0, r3]
  31a62e:	2100      	movs	r1, #0
  31a630:	6803      	ldr	r3, [r0, #0]
  31a632:	6c9b      	ldr	r3, [r3, #72]
  31a634:	4798      	blx	r3
  31a636:	e680      	b.n	31a33a <_ZN9Character6UpdateEi+0x966>
  31a638:	1c20      	adds	r0, r4, #0
  31a63a:	f7f4 fbc3 	bl	30edc4 <_ZN9Character18updateSubAnimationEv>
  31a63e:	f7ff fae0 	bl	319c02 <_ZN9Character6UpdateEi+0x22e>
  31a642:	1c20      	adds	r0, r4, #0
  31a644:	2100      	movs	r1, #0
  31a646:	f7fd fbcb 	bl	317de0 <_ZN9Character5shootEb>
  31a64a:	e653      	b.n	31a2f4 <_ZN9Character6UpdateEi+0x920>
  31a64c:	4b6f      	ldr	r3, [pc, #444]	(31a80c <_ZN9Character6UpdateEi+0xe38>)
  31a64e:	58e1      	ldr	r1, [r4, r3]
  31a650:	2900      	cmp	r1, #0
  31a652:	d100      	bne.n	31a656 <_ZN9Character6UpdateEi+0xc82>
  31a654:	e092      	b.n	31a77c <_ZN9Character6UpdateEi+0xda8>
  31a656:	680b      	ldr	r3, [r1, #0]
  31a658:	ae34      	add	r6, sp, #208
  31a65a:	1c30      	adds	r0, r6, #0
  31a65c:	6ddb      	ldr	r3, [r3, #92]
  31a65e:	4798      	blx	r3
  31a660:	6823      	ldr	r3, [r4, #0]
  31a662:	a931      	add	r1, sp, #196
  31a664:	468a      	mov	sl, r1
  31a666:	6ddb      	ldr	r3, [r3, #92]
  31a668:	1c08      	adds	r0, r1, #0
  31a66a:	1c21      	adds	r1, r4, #0
  31a66c:	4798      	blx	r3
  31a66e:	4652      	mov	r2, sl
  31a670:	6851      	ldr	r1, [r2, #4]
  31a672:	6870      	ldr	r0, [r6, #4]
  31a674:	f764 e916 	blx	27e8a4 <_stack+0x1fe8a4>
  31a678:	4653      	mov	r3, sl
  31a67a:	6899      	ldr	r1, [r3, #8]
  31a67c:	4681      	mov	r9, r0
  31a67e:	68b0      	ldr	r0, [r6, #8]
  31a680:	f764 e910 	blx	27e8a4 <_stack+0x1fe8a4>
  31a684:	9931      	ldr	r1, [sp, #196]
  31a686:	4682      	mov	sl, r0
  31a688:	9834      	ldr	r0, [sp, #208]
  31a68a:	f764 e90c 	blx	27e8a4 <_stack+0x1fe8a4>
  31a68e:	ae2e      	add	r6, sp, #184
  31a690:	4652      	mov	r2, sl
  31a692:	4649      	mov	r1, r9
  31a694:	60b2      	str	r2, [r6, #8]
  31a696:	902e      	str	r0, [sp, #184]
  31a698:	6071      	str	r1, [r6, #4]
  31a69a:	1c30      	adds	r0, r6, #0
  31a69c:	f775 fbec 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  31a6a0:	ab2b      	add	r3, sp, #172
  31a6a2:	469a      	mov	sl, r3
  31a6a4:	6823      	ldr	r3, [r4, #0]
  31a6a6:	1c06      	adds	r6, r0, #0
  31a6a8:	1c21      	adds	r1, r4, #0
  31a6aa:	6e9b      	ldr	r3, [r3, #104]
  31a6ac:	4650      	mov	r0, sl
  31a6ae:	4798      	blx	r3
  31a6b0:	992b      	ldr	r1, [sp, #172]
  31a6b2:	6830      	ldr	r0, [r6, #0]
  31a6b4:	f764 ed6a 	blx	27f18c <_stack+0x1ff18c>
  31a6b8:	4652      	mov	r2, sl
  31a6ba:	6851      	ldr	r1, [r2, #4]
  31a6bc:	4681      	mov	r9, r0
  31a6be:	6870      	ldr	r0, [r6, #4]
  31a6c0:	f764 ed64 	blx	27f18c <_stack+0x1ff18c>
  31a6c4:	1c01      	adds	r1, r0, #0
  31a6c6:	4648      	mov	r0, r9
  31a6c8:	f764 ec88 	blx	27efdc <_stack+0x1fefdc>
  31a6cc:	4653      	mov	r3, sl
  31a6ce:	6899      	ldr	r1, [r3, #8]
  31a6d0:	4681      	mov	r9, r0
  31a6d2:	68b0      	ldr	r0, [r6, #8]
  31a6d4:	f764 ed5a 	blx	27f18c <_stack+0x1ff18c>
  31a6d8:	1c01      	adds	r1, r0, #0
  31a6da:	4648      	mov	r0, r9
  31a6dc:	f764 ec7e 	blx	27efdc <_stack+0x1fefdc>
  31a6e0:	f764 e8f8 	blx	27e8d4 <_stack+0x1fe8d4>
  31a6e4:	4a49      	ldr	r2, [pc, #292]	(31a80c <_ZN9Character6UpdateEi+0xe38>)
  31a6e6:	ae28      	add	r6, sp, #160
  31a6e8:	4683      	mov	fp, r0
  31a6ea:	58a1      	ldr	r1, [r4, r2]
  31a6ec:	1c30      	adds	r0, r6, #0
  31a6ee:	680b      	ldr	r3, [r1, #0]
  31a6f0:	6ddb      	ldr	r3, [r3, #92]
  31a6f2:	4798      	blx	r3
  31a6f4:	ab25      	add	r3, sp, #148
  31a6f6:	469a      	mov	sl, r3
  31a6f8:	6823      	ldr	r3, [r4, #0]
  31a6fa:	4650      	mov	r0, sl
  31a6fc:	1c21      	adds	r1, r4, #0
  31a6fe:	6ddb      	ldr	r3, [r3, #92]
  31a700:	4798      	blx	r3
  31a702:	4652      	mov	r2, sl
  31a704:	6851      	ldr	r1, [r2, #4]
  31a706:	6870      	ldr	r0, [r6, #4]
  31a708:	f764 e8cc 	blx	27e8a4 <_stack+0x1fe8a4>
  31a70c:	4653      	mov	r3, sl
  31a70e:	6899      	ldr	r1, [r3, #8]
  31a710:	4681      	mov	r9, r0
  31a712:	68b0      	ldr	r0, [r6, #8]
  31a714:	f764 e8c6 	blx	27e8a4 <_stack+0x1fe8a4>
  31a718:	9925      	ldr	r1, [sp, #148]
  31a71a:	4682      	mov	sl, r0
  31a71c:	9828      	ldr	r0, [sp, #160]
  31a71e:	f764 e8c2 	blx	27e8a4 <_stack+0x1fe8a4>
  31a722:	ae22      	add	r6, sp, #136
  31a724:	4652      	mov	r2, sl
  31a726:	4649      	mov	r1, r9
  31a728:	60b2      	str	r2, [r6, #8]
  31a72a:	9022      	str	r0, [sp, #136]
  31a72c:	6071      	str	r1, [r6, #4]
  31a72e:	1c30      	adds	r0, r6, #0
  31a730:	f775 fba2 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  31a734:	ab1f      	add	r3, sp, #124
  31a736:	469a      	mov	sl, r3
  31a738:	6823      	ldr	r3, [r4, #0]
  31a73a:	1c06      	adds	r6, r0, #0
  31a73c:	1c21      	adds	r1, r4, #0
  31a73e:	6e9b      	ldr	r3, [r3, #104]
  31a740:	4650      	mov	r0, sl
  31a742:	4798      	blx	r3
  31a744:	4658      	mov	r0, fp
  31a746:	4932      	ldr	r1, [pc, #200]	(31a810 <_ZN9Character6UpdateEi+0xe3c>)
  31a748:	f764 ed20 	blx	27f18c <_stack+0x1ff18c>
  31a74c:	4681      	mov	r9, r0
  31a74e:	6830      	ldr	r0, [r6, #0]
  31a750:	2180      	movs	r1, #128
  31a752:	4652      	mov	r2, sl
  31a754:	0609      	lsls	r1, r1, #24
  31a756:	1840      	adds	r0, r0, r1
  31a758:	6851      	ldr	r1, [r2, #4]
  31a75a:	f764 ed18 	blx	27f18c <_stack+0x1ff18c>
  31a75e:	991f      	ldr	r1, [sp, #124]
  31a760:	4682      	mov	sl, r0
  31a762:	6870      	ldr	r0, [r6, #4]
  31a764:	f764 ed12 	blx	27f18c <_stack+0x1ff18c>
  31a768:	1c01      	adds	r1, r0, #0
  31a76a:	4650      	mov	r0, sl
  31a76c:	f764 ec36 	blx	27efdc <_stack+0x1fefdc>
  31a770:	4649      	mov	r1, r9
  31a772:	1c02      	adds	r2, r0, #0
  31a774:	1c20      	adds	r0, r4, #0
  31a776:	f7fd f813 	bl	3177a0 <_ZN9Character3aimEff>
  31a77a:	e44e      	b.n	31a01a <_ZN9Character6UpdateEi+0x646>
  31a77c:	23c0      	movs	r3, #192
  31a77e:	009b      	lsls	r3, r3, #2
  31a780:	58e6      	ldr	r6, [r4, r3]
  31a782:	f784 fd63 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  31a786:	4648      	mov	r0, r9
  31a788:	f015 fae6 	bl	32fd58 <_ZN16AnimationManager22getAnimationDescriptorEi>
  31a78c:	2200      	movs	r2, #0
  31a78e:	6841      	ldr	r1, [r0, #4]
  31a790:	1c13      	adds	r3, r2, #0
  31a792:	1c30      	adds	r0, r6, #0
  31a794:	f018 fc7e 	bl	333094 <_ZN20AnimatorTreeSelector18setBlend2_5WeightsEiff>
  31a798:	e43f      	b.n	31a01a <_ZN9Character6UpdateEi+0x646>
  31a79a:	6823      	ldr	r3, [r4, #0]
  31a79c:	1c20      	adds	r0, r4, #0
  31a79e:	599b      	ldr	r3, [r3, r6]
  31a7a0:	4798      	blx	r3
  31a7a2:	f7aa febf 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  31a7a6:	280f      	cmp	r0, #15
  31a7a8:	d001      	beq.n	31a7ae <_ZN9Character6UpdateEi+0xdda>
  31a7aa:	f7ff f9af 	bl	319b0c <_ZN9Character6UpdateEi+0x138>
  31a7ae:	e6fc      	b.n	31a5aa <_ZN9Character6UpdateEi+0xbd6>
  31a7b0:	6822      	ldr	r2, [r4, #0]
  31a7b2:	238e      	movs	r3, #142
  31a7b4:	005b      	lsls	r3, r3, #1
  31a7b6:	58d3      	ldr	r3, [r2, r3]
  31a7b8:	1c20      	adds	r0, r4, #0
  31a7ba:	4798      	blx	r3
  31a7bc:	238c      	movs	r3, #140
  31a7be:	00db      	lsls	r3, r3, #3
  31a7c0:	58e2      	ldr	r2, [r4, r3]
  31a7c2:	2180      	movs	r1, #128
  31a7c4:	438a      	bics	r2, r1
  31a7c6:	50e2      	str	r2, [r4, r3]
  31a7c8:	23f5      	movs	r3, #245
  31a7ca:	009b      	lsls	r3, r3, #2
  31a7cc:	54e6      	strb	r6, [r4, r3]
  31a7ce:	4b11      	ldr	r3, [pc, #68]	(31a814 <_ZN9Character6UpdateEi+0xe40>)
  31a7d0:	2201      	movs	r2, #1
  31a7d2:	54e2      	strb	r2, [r4, r3]
  31a7d4:	23f6      	movs	r3, #246
  31a7d6:	009b      	lsls	r3, r3, #2
  31a7d8:	54e6      	strb	r6, [r4, r3]
  31a7da:	4b0f      	ldr	r3, [pc, #60]	(31a818 <_ZN9Character6UpdateEi+0xe44>)
  31a7dc:	2204      	movs	r2, #4
  31a7de:	54e6      	strb	r6, [r4, r3]
  31a7e0:	23f7      	movs	r3, #247
  31a7e2:	009b      	lsls	r3, r3, #2
  31a7e4:	50e2      	str	r2, [r4, r3]
  31a7e6:	23f8      	movs	r3, #248
  31a7e8:	2201      	movs	r2, #1
  31a7ea:	009b      	lsls	r3, r3, #2
  31a7ec:	4252      	negs	r2, r2
  31a7ee:	50e2      	str	r2, [r4, r3]
  31a7f0:	23f9      	movs	r3, #249
  31a7f2:	009b      	lsls	r3, r3, #2
  31a7f4:	2200      	movs	r2, #0
  31a7f6:	50e2      	str	r2, [r4, r3]
  31a7f8:	465b      	mov	r3, fp
  31a7fa:	50e6      	str	r6, [r4, r3]
  31a7fc:	3351      	adds	r3, #81
  31a7fe:	54e6      	strb	r6, [r4, r3]
  31a800:	f7ff fb88 	bl	319f14 <_ZN9Character6UpdateEi+0x540>
  31a804:	000179e4 	.word	0x000179e4
  31a808:	00000584 	.word	0x00000584
  31a80c:	0000064c 	.word	0x0000064c
  31a810:	42652ee0 	.word	0x42652ee0
  31a814:	000003d7 	.word	0x000003d7
  31a818:	000003d9 	.word	0x000003d9
