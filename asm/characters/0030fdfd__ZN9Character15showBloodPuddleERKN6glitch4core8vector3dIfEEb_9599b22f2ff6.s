/* _ZN9Character15showBloodPuddleERKN6glitch4core8vector3dIfEEb
 * Character::showBloodPuddle(glitch::core::vector3d<float> const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46800
 * Address: 0x0030fdfd  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46800
 * Status: analysis listing
 */

0030fdfc <_ZN9Character15showBloodPuddleERKN6glitch4core8vector3dIfEEb>:
  30fdfc:	b5f0      	push	{r4, r5, r6, r7, lr}
  30fdfe:	4647      	mov	r7, r8
  30fe00:	b480      	push	{r7}
  30fe02:	4d2b      	ldr	r5, [pc, #172]	(30feb0 <_ZN9Character15showBloodPuddleERKN6glitch4core8vector3dIfEEb+0xb4>)
  30fe04:	4b2b      	ldr	r3, [pc, #172]	(30feb4 <_ZN9Character15showBloodPuddleERKN6glitch4core8vector3dIfEEb+0xb8>)
  30fe06:	b086      	sub	sp, #24
  30fe08:	447d      	add	r5, pc
  30fe0a:	58eb      	ldr	r3, [r5, r3]
  30fe0c:	1c04      	adds	r4, r0, #0
  30fe0e:	4690      	mov	r8, r2
  30fe10:	781b      	ldrb	r3, [r3, #0]
  30fe12:	2b00      	cmp	r3, #0
  30fe14:	d02e      	beq.n	30fe74 <_ZN9Character15showBloodPuddleERKN6glitch4core8vector3dIfEEb+0x78>
  30fe16:	26cd      	movs	r6, #205
  30fe18:	00f6      	lsls	r6, r6, #3
  30fe1a:	5987      	ldr	r7, [r0, r6]
  30fe1c:	2f00      	cmp	r7, #0
  30fe1e:	d039      	beq.n	30fe94 <_ZN9Character15showBloodPuddleERKN6glitch4core8vector3dIfEEb+0x98>
  30fe20:	6920      	ldr	r0, [r4, #16]
  30fe22:	25cd      	movs	r5, #205
  30fe24:	00ed      	lsls	r5, r5, #3
  30fe26:	6803      	ldr	r3, [r0, #0]
  30fe28:	1c39      	adds	r1, r7, #0
  30fe2a:	6ddb      	ldr	r3, [r3, #92]
  30fe2c:	4798      	blx	r3
  30fe2e:	5960      	ldr	r0, [r4, r5]
  30fe30:	2101      	movs	r1, #1
  30fe32:	6803      	ldr	r3, [r0, #0]
  30fe34:	6c9b      	ldr	r3, [r3, #72]
  30fe36:	4798      	blx	r3
  30fe38:	5960      	ldr	r0, [r4, r5]
  30fe3a:	f0d9 fb5b 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  30fe3e:	6803      	ldr	r3, [r0, #0]
  30fe40:	6898      	ldr	r0, [r3, #8]
  30fe42:	6803      	ldr	r3, [r0, #0]
  30fe44:	6c5b      	ldr	r3, [r3, #68]
  30fe46:	4798      	blx	r3
  30fe48:	4643      	mov	r3, r8
  30fe4a:	1c05      	adds	r5, r0, #0
  30fe4c:	2b00      	cmp	r3, #0
  30fe4e:	d01c      	beq.n	30fe8a <_ZN9Character15showBloodPuddleERKN6glitch4core8vector3dIfEEb+0x8e>
  30fe50:	682b      	ldr	r3, [r5, #0]
  30fe52:	1c28      	adds	r0, r5, #0
  30fe54:	2100      	movs	r1, #0
  30fe56:	6c1b      	ldr	r3, [r3, #64]
  30fe58:	4798      	blx	r3
  30fe5a:	23cd      	movs	r3, #205
  30fe5c:	00db      	lsls	r3, r3, #3
  30fe5e:	58e0      	ldr	r0, [r4, r3]
  30fe60:	23a4      	movs	r3, #164
  30fe62:	a903      	add	r1, sp, #12
  30fe64:	6802      	ldr	r2, [r0, #0]
  30fe66:	58d3      	ldr	r3, [r2, r3]
  30fe68:	2200      	movs	r2, #0
  30fe6a:	9203      	str	r2, [sp, #12]
  30fe6c:	604a      	str	r2, [r1, #4]
  30fe6e:	4a12      	ldr	r2, [pc, #72]	(30feb8 <_ZN9Character15showBloodPuddleERKN6glitch4core8vector3dIfEEb+0xbc>)
  30fe70:	608a      	str	r2, [r1, #8]
  30fe72:	4798      	blx	r3
  30fe74:	23bc      	movs	r3, #188
  30fe76:	009b      	lsls	r3, r3, #2
  30fe78:	58e0      	ldr	r0, [r4, r3]
  30fe7a:	2100      	movs	r1, #0
  30fe7c:	6803      	ldr	r3, [r0, #0]
  30fe7e:	6c9b      	ldr	r3, [r3, #72]
  30fe80:	4798      	blx	r3
  30fe82:	b006      	add	sp, #24
  30fe84:	bc04      	pop	{r2}
  30fe86:	4690      	mov	r8, r2
  30fe88:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30fe8a:	6803      	ldr	r3, [r0, #0]
  30fe8c:	6941      	ldr	r1, [r0, #20]
  30fe8e:	68db      	ldr	r3, [r3, #12]
  30fe90:	4798      	blx	r3
  30fe92:	e7dd      	b.n	30fe50 <_ZN9Character15showBloodPuddleERKN6glitch4core8vector3dIfEEb+0x54>
  30fe94:	f7a3 fd48 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  30fe98:	4b08      	ldr	r3, [pc, #32]	(30febc <_ZN9Character15showBloodPuddleERKN6glitch4core8vector3dIfEEb+0xc0>)
  30fe9a:	2200      	movs	r2, #0
  30fe9c:	58eb      	ldr	r3, [r5, r3]
  30fe9e:	6819      	ldr	r1, [r3, #0]
  30fea0:	2300      	movs	r3, #0
  30fea2:	9700      	str	r7, [sp, #0]
  30fea4:	f7a4 f85c 	bl	2b3f60 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv>
  30fea8:	1c07      	adds	r7, r0, #0
  30feaa:	51a0      	str	r0, [r4, r6]
  30feac:	e7b8      	b.n	30fe20 <_ZN9Character15showBloodPuddleERKN6glitch4core8vector3dIfEEb+0x24>
  30feae:	46c0      	nop			(mov r8, r8)
  30feb0:	00363d7c 	.word	0x00363d7c
  30feb4:	000022a8 	.word	0x000022a8
  30feb8:	40400000 	.word	0x40400000
  30febc:	00002a9c 	.word	0x00002a9c
