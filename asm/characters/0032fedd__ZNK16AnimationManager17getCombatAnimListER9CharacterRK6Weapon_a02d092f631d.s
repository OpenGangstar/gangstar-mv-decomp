/* _ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon
 * AnimationManager::getCombatAnimList(Character&, Weapon const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51735
 * Address: 0x0032fedd  Size: 0xa4
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: AnimationManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51735
 * Status: analysis listing
 */

0032fedc <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon>:
  32fedc:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  32fede:	4657      	mov	r7, sl
  32fee0:	4646      	mov	r6, r8
  32fee2:	b4c0      	push	{r6, r7}
  32fee4:	1c0c      	adds	r4, r1, #0
  32fee6:	4692      	mov	sl, r2
  32fee8:	6822      	ldr	r2, [r4, #0]
  32feea:	4d22      	ldr	r5, [pc, #136]	(32ff74 <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon+0x98>)
  32feec:	2388      	movs	r3, #136
  32feee:	212c      	movs	r1, #44
  32fef0:	005b      	lsls	r3, r3, #1
  32fef2:	1c07      	adds	r7, r0, #0
  32fef4:	1909      	adds	r1, r1, r4
  32fef6:	58d3      	ldr	r3, [r2, r3]
  32fef8:	1c20      	adds	r0, r4, #0
  32fefa:	447d      	add	r5, pc
  32fefc:	4688      	mov	r8, r1
  32fefe:	4798      	blx	r3
  32ff00:	2800      	cmp	r0, #0
  32ff02:	d11f      	bne.n	32ff44 <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon+0x68>
  32ff04:	4b1c      	ldr	r3, [pc, #112]	(32ff78 <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon+0x9c>)
  32ff06:	1c38      	adds	r0, r7, #0
  32ff08:	4641      	mov	r1, r8
  32ff0a:	58ee      	ldr	r6, [r5, r3]
  32ff0c:	23b8      	movs	r3, #184
  32ff0e:	009b      	lsls	r3, r3, #2
  32ff10:	58e2      	ldr	r2, [r4, r3]
  32ff12:	25ad      	movs	r5, #173
  32ff14:	00ad      	lsls	r5, r5, #2
  32ff16:	6833      	ldr	r3, [r6, #0]
  32ff18:	436a      	muls	r2, r5
  32ff1a:	189a      	adds	r2, r3, r2
  32ff1c:	f7ff ff9c 	bl	32fe58 <_ZNK16AnimationManager16switchAnimationsERN4Data12AnimationSetERKS1_>
  32ff20:	23b1      	movs	r3, #177
  32ff22:	00db      	lsls	r3, r3, #3
  32ff24:	58e3      	ldr	r3, [r4, r3]
  32ff26:	2b01      	cmp	r3, #1
  32ff28:	d021      	beq.n	32ff6e <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon+0x92>
  32ff2a:	4651      	mov	r1, sl
  32ff2c:	6b0a      	ldr	r2, [r1, #48]
  32ff2e:	4355      	muls	r5, r2
  32ff30:	6832      	ldr	r2, [r6, #0]
  32ff32:	1c38      	adds	r0, r7, #0
  32ff34:	4641      	mov	r1, r8
  32ff36:	1952      	adds	r2, r2, r5
  32ff38:	f7ff ff8e 	bl	32fe58 <_ZNK16AnimationManager16switchAnimationsERN4Data12AnimationSetERKS1_>
  32ff3c:	bc0c      	pop	{r2, r3}
  32ff3e:	4690      	mov	r8, r2
  32ff40:	469a      	mov	sl, r3
  32ff42:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  32ff44:	4b0c      	ldr	r3, [pc, #48]	(32ff78 <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon+0x9c>)
  32ff46:	1c38      	adds	r0, r7, #0
  32ff48:	4641      	mov	r1, r8
  32ff4a:	58ec      	ldr	r4, [r5, r3]
  32ff4c:	4b0b      	ldr	r3, [pc, #44]	(32ff7c <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon+0xa0>)
  32ff4e:	6822      	ldr	r2, [r4, #0]
  32ff50:	18d2      	adds	r2, r2, r3
  32ff52:	f7ff ff81 	bl	32fe58 <_ZNK16AnimationManager16switchAnimationsERN4Data12AnimationSetERKS1_>
  32ff56:	4651      	mov	r1, sl
  32ff58:	6b4a      	ldr	r2, [r1, #52]
  32ff5a:	23ad      	movs	r3, #173
  32ff5c:	009b      	lsls	r3, r3, #2
  32ff5e:	4353      	muls	r3, r2
  32ff60:	6822      	ldr	r2, [r4, #0]
  32ff62:	1c38      	adds	r0, r7, #0
  32ff64:	4641      	mov	r1, r8
  32ff66:	18d2      	adds	r2, r2, r3
  32ff68:	f7ff ff76 	bl	32fe58 <_ZNK16AnimationManager16switchAnimationsERN4Data12AnimationSetERKS1_>
  32ff6c:	e7e6      	b.n	32ff3c <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon+0x60>
  32ff6e:	4653      	mov	r3, sl
  32ff70:	6ada      	ldr	r2, [r3, #44]
  32ff72:	e7dc      	b.n	32ff2e <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon+0x52>
  32ff74:	00343c8a 	.word	0x00343c8a
  32ff78:	00003040 	.word	0x00003040
  32ff7c:	0000288c 	.word	0x0000288c
