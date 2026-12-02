/* _ZN9Character11SetPositionERKN6glitch4core8vector3dIfEE
 * Character::SetPosition(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67496
 * Address: 0x00310a2d  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67496
 * Status: analysis listing
 */

00310a2c <_ZN9Character11SetPositionERKN6glitch4core8vector3dIfEE>:
  310a2c:	b5f0      	push	{r4, r5, r6, r7, lr}
  310a2e:	4647      	mov	r7, r8
  310a30:	b480      	push	{r7}
  310a32:	25aa      	movs	r5, #170
  310a34:	1c04      	adds	r4, r0, #0
  310a36:	b086      	sub	sp, #24
  310a38:	00ed      	lsls	r5, r5, #3
  310a3a:	4e1d      	ldr	r6, [pc, #116]	(310ab0 <_ZN9Character11SetPositionERKN6glitch4core8vector3dIfEE+0x84>)
  310a3c:	f78e fec4 	bl	29f7c8 <_ZN11LevelObject11SetPositionERKN6glitch4core8vector3dIfEE>
  310a40:	5963      	ldr	r3, [r4, r5]
  310a42:	447e      	add	r6, pc
  310a44:	2b00      	cmp	r3, #0
  310a46:	d02a      	beq.n	310a9e <_ZN9Character11SetPositionERKN6glitch4core8vector3dIfEE+0x72>
  310a48:	4b1a      	ldr	r3, [pc, #104]	(310ab4 <_ZN9Character11SetPositionERKN6glitch4core8vector3dIfEE+0x88>)
  310a4a:	2201      	movs	r2, #1
  310a4c:	af01      	add	r7, sp, #4
  310a4e:	54e2      	strb	r2, [r4, r3]
  310a50:	2396      	movs	r3, #150
  310a52:	00db      	lsls	r3, r3, #3
  310a54:	50e2      	str	r2, [r4, r3]
  310a56:	6823      	ldr	r3, [r4, #0]
  310a58:	1c38      	adds	r0, r7, #0
  310a5a:	1c21      	adds	r1, r4, #0
  310a5c:	6ddb      	ldr	r3, [r3, #92]
  310a5e:	4798      	blx	r3
  310a60:	6878      	ldr	r0, [r7, #4]
  310a62:	4915      	ldr	r1, [pc, #84]	(310ab8 <_ZN9Character11SetPositionERKN6glitch4core8vector3dIfEE+0x8c>)
  310a64:	f76e eb26 	blx	27f0b4 <_stack+0x1ff0b4>
  310a68:	4913      	ldr	r1, [pc, #76]	(310ab8 <_ZN9Character11SetPositionERKN6glitch4core8vector3dIfEE+0x8c>)
  310a6a:	4680      	mov	r8, r0
  310a6c:	9801      	ldr	r0, [sp, #4]
  310a6e:	f76e eb22 	blx	27f0b4 <_stack+0x1ff0b4>
  310a72:	af04      	add	r7, sp, #16
  310a74:	4643      	mov	r3, r8
  310a76:	607b      	str	r3, [r7, #4]
  310a78:	9004      	str	r0, [sp, #16]
  310a7a:	5960      	ldr	r0, [r4, r5]
  310a7c:	1c39      	adds	r1, r7, #0
  310a7e:	6b82      	ldr	r2, [r0, #56]
  310a80:	f256 fd70 	bl	567564 <_ZN6b2Body8SetXFormERK6b2Vec2f>
  310a84:	5963      	ldr	r3, [r4, r5]
  310a86:	6e5d      	ldr	r5, [r3, #100]
  310a88:	2d00      	cmp	r5, #0
  310a8a:	d008      	beq.n	310a9e <_ZN9Character11SetPositionERKN6glitch4core8vector3dIfEE+0x72>
  310a8c:	4b0b      	ldr	r3, [pc, #44]	(310abc <_ZN9Character11SetPositionERKN6glitch4core8vector3dIfEE+0x90>)
  310a8e:	58f6      	ldr	r6, [r6, r3]
  310a90:	1c29      	adds	r1, r5, #0
  310a92:	6830      	ldr	r0, [r6, #0]
  310a94:	f25b ff8e 	bl	56c9b4 <_ZN7b2World8RefilterEP7b2Shape>
  310a98:	68ad      	ldr	r5, [r5, #8]
  310a9a:	2d00      	cmp	r5, #0
  310a9c:	d1f8      	bne.n	310a90 <_ZN9Character11SetPositionERKN6glitch4core8vector3dIfEE+0x64>
  310a9e:	4b08      	ldr	r3, [pc, #32]	(310ac0 <_ZN9Character11SetPositionERKN6glitch4core8vector3dIfEE+0x94>)
  310aa0:	2110      	movs	r1, #16
  310aa2:	b006      	add	sp, #24
  310aa4:	58e2      	ldr	r2, [r4, r3]
  310aa6:	438a      	bics	r2, r1
  310aa8:	50e2      	str	r2, [r4, r3]
  310aaa:	bc04      	pop	{r2}
  310aac:	4690      	mov	r8, r2
  310aae:	bdf0      	pop	{r4, r5, r6, r7, pc}
  310ab0:	00363142 	.word	0x00363142
  310ab4:	0000045c 	.word	0x0000045c
  310ab8:	42c80000 	.word	0x42c80000
  310abc:	000012ac 	.word	0x000012ac
  310ac0:	00000584 	.word	0x00000584
