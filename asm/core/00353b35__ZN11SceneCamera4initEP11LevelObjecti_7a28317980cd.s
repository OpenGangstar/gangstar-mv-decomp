/* _ZN11SceneCamera4initEP11LevelObjecti
 * SceneCamera::init(LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46759
 * Address: 0x00353b35  Size: 0xb4
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneCamera
 * Source file candidate: SceneCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46759
 * Status: analysis listing
 */

00353b34 <_ZN11SceneCamera4initEP11LevelObjecti>:
  353b34:	b5f0      	push	{r4, r5, r6, r7, lr}
  353b36:	4647      	mov	r7, r8
  353b38:	b480      	push	{r7}
  353b3a:	b08a      	sub	sp, #40
  353b3c:	1c04      	adds	r4, r0, #0
  353b3e:	1e0d      	subs	r5, r1, #0
  353b40:	d004      	beq.n	353b4c <_ZN11SceneCamera4initEP11LevelObjecti+0x18>
  353b42:	1c28      	adds	r0, r5, #0
  353b44:	f749 fe7c 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  353b48:	2800      	cmp	r0, #0
  353b4a:	d140      	bne.n	353bce <_ZN11SceneCamera4initEP11LevelObjecti+0x9a>
  353b4c:	1c20      	adds	r0, r4, #0
  353b4e:	1c29      	adds	r1, r5, #0
  353b50:	2200      	movs	r2, #0
  353b52:	f7fc fa8f 	bl	350074 <_ZN6Camera4initEP11LevelObjecti>
  353b56:	6863      	ldr	r3, [r4, #4]
  353b58:	2b00      	cmp	r3, #0
  353b5a:	d034      	beq.n	353bc6 <_ZN11SceneCamera4initEP11LevelObjecti+0x92>
  353b5c:	6918      	ldr	r0, [r3, #16]
  353b5e:	2598      	movs	r5, #152
  353b60:	af07      	add	r7, sp, #28
  353b62:	6803      	ldr	r3, [r0, #0]
  353b64:	ae04      	add	r6, sp, #16
  353b66:	595b      	ldr	r3, [r3, r5]
  353b68:	4798      	blx	r3
  353b6a:	6ae3      	ldr	r3, [r4, #44]
  353b6c:	1c21      	adds	r1, r4, #0
  353b6e:	4680      	mov	r8, r0
  353b70:	6ddb      	ldr	r3, [r3, #92]
  353b72:	312c      	adds	r1, #44
  353b74:	1c38      	adds	r0, r7, #0
  353b76:	4798      	blx	r3
  353b78:	1c30      	adds	r0, r6, #0
  353b7a:	4641      	mov	r1, r8
  353b7c:	1c3a      	adds	r2, r7, #0
  353b7e:	f73a fce1 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  353b82:	9a04      	ldr	r2, [sp, #16]
  353b84:	2384      	movs	r3, #132
  353b86:	50e2      	str	r2, [r4, r3]
  353b88:	6872      	ldr	r2, [r6, #4]
  353b8a:	2388      	movs	r3, #136
  353b8c:	50e2      	str	r2, [r4, r3]
  353b8e:	68b2      	ldr	r2, [r6, #8]
  353b90:	238c      	movs	r3, #140
  353b92:	ae01      	add	r6, sp, #4
  353b94:	50e2      	str	r2, [r4, r3]
  353b96:	6863      	ldr	r3, [r4, #4]
  353b98:	6918      	ldr	r0, [r3, #16]
  353b9a:	6803      	ldr	r3, [r0, #0]
  353b9c:	595b      	ldr	r3, [r3, r5]
  353b9e:	4798      	blx	r3
  353ba0:	1c22      	adds	r2, r4, #0
  353ba2:	1c01      	adds	r1, r0, #0
  353ba4:	3278      	adds	r2, #120
  353ba6:	1c30      	adds	r0, r6, #0
  353ba8:	f73a fccc 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  353bac:	9a01      	ldr	r2, [sp, #4]
  353bae:	2390      	movs	r3, #144
  353bb0:	1c20      	adds	r0, r4, #0
  353bb2:	50e2      	str	r2, [r4, r3]
  353bb4:	6872      	ldr	r2, [r6, #4]
  353bb6:	2394      	movs	r3, #148
  353bb8:	2100      	movs	r1, #0
  353bba:	50e2      	str	r2, [r4, r3]
  353bbc:	68b3      	ldr	r3, [r6, #8]
  353bbe:	5163      	str	r3, [r4, r5]
  353bc0:	6823      	ldr	r3, [r4, #0]
  353bc2:	689b      	ldr	r3, [r3, #8]
  353bc4:	4798      	blx	r3
  353bc6:	b00a      	add	sp, #40
  353bc8:	bc04      	pop	{r2}
  353bca:	4690      	mov	r8, r2
  353bcc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  353bce:	1c28      	adds	r0, r5, #0
  353bd0:	f73a fdbe 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  353bd4:	2800      	cmp	r0, #0
  353bd6:	d0b9      	beq.n	353b4c <_ZN11SceneCamera4initEP11LevelObjecti+0x18>
  353bd8:	682a      	ldr	r2, [r5, #0]
  353bda:	2386      	movs	r3, #134
  353bdc:	005b      	lsls	r3, r3, #1
  353bde:	1c28      	adds	r0, r5, #0
  353be0:	58d3      	ldr	r3, [r2, r3]
  353be2:	4798      	blx	r3
  353be4:	1c05      	adds	r5, r0, #0
  353be6:	e7b1      	b.n	353b4c <_ZN11SceneCamera4initEP11LevelObjecti+0x18>
