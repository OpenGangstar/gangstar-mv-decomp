/* _ZN9Character6enableEv
 * Character::enable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57841
 * Address: 0x00310e4d  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57841
 * Status: analysis listing
 */

00310e4c <_ZN9Character6enableEv>:
  310e4c:	b5f0      	push	{r4, r5, r6, r7, lr}
  310e4e:	b085      	sub	sp, #20
  310e50:	1c04      	adds	r4, r0, #0
  310e52:	f78e fc65 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  310e56:	1c05      	adds	r5, r0, #0
  310e58:	1c20      	adds	r0, r4, #0
  310e5a:	f790 fed7 	bl	2a1c0c <_ZN11LevelObject6enableEv>
  310e5e:	4b17      	ldr	r3, [pc, #92]	(310ebc <_ZN9Character6enableEv+0x70>)
  310e60:	2200      	movs	r2, #0
  310e62:	2601      	movs	r6, #1
  310e64:	54e2      	strb	r2, [r4, r3]
  310e66:	330e      	adds	r3, #14
  310e68:	54e6      	strb	r6, [r4, r3]
  310e6a:	238c      	movs	r3, #140
  310e6c:	00db      	lsls	r3, r3, #3
  310e6e:	50e2      	str	r2, [r4, r3]
  310e70:	2d00      	cmp	r5, #0
  310e72:	d11d      	bne.n	310eb0 <_ZN9Character6enableEv+0x64>
  310e74:	6822      	ldr	r2, [r4, #0]
  310e76:	23b0      	movs	r3, #176
  310e78:	1c20      	adds	r0, r4, #0
  310e7a:	58d3      	ldr	r3, [r2, r3]
  310e7c:	4798      	blx	r3
  310e7e:	6823      	ldr	r3, [r4, #0]
  310e80:	27c4      	movs	r7, #196
  310e82:	9501      	str	r5, [sp, #4]
  310e84:	9502      	str	r5, [sp, #8]
  310e86:	007f      	lsls	r7, r7, #1
  310e88:	9600      	str	r6, [sp, #0]
  310e8a:	59db      	ldr	r3, [r3, r7]
  310e8c:	22fe      	movs	r2, #254
  310e8e:	2153      	movs	r1, #83
  310e90:	469c      	mov	ip, r3
  310e92:	0592      	lsls	r2, r2, #22
  310e94:	2300      	movs	r3, #0
  310e96:	1c20      	adds	r0, r4, #0
  310e98:	47e0      	blx	ip
  310e9a:	6823      	ldr	r3, [r4, #0]
  310e9c:	9600      	str	r6, [sp, #0]
  310e9e:	9501      	str	r5, [sp, #4]
  310ea0:	9502      	str	r5, [sp, #8]
  310ea2:	22fe      	movs	r2, #254
  310ea4:	59dd      	ldr	r5, [r3, r7]
  310ea6:	1c20      	adds	r0, r4, #0
  310ea8:	215b      	movs	r1, #91
  310eaa:	0592      	lsls	r2, r2, #22
  310eac:	2300      	movs	r3, #0
  310eae:	47a8      	blx	r5
  310eb0:	69a0      	ldr	r0, [r4, #24]
  310eb2:	f792 fb8f 	bl	2a35d4 <_ZN16PhysicAttributes17ResetPlaneGroundsEv>
  310eb6:	b005      	add	sp, #20
  310eb8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  310eba:	46c0      	nop			(mov r8, r8)
  310ebc:	00000451 	.word	0x00000451
