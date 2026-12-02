/* _ZNK6Player6hasGunEv
 * Player::hasGun() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59774
 * Address: 0x00327a4d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59774
 * Status: analysis listing
 */

00327a4c <_ZNK6Player6hasGunEv>:
  327a4c:	b510      	push	{r4, lr}
  327a4e:	4b07      	ldr	r3, [pc, #28]	(327a6c <_ZNK6Player6hasGunEv+0x20>)
  327a50:	4a07      	ldr	r2, [pc, #28]	(327a70 <_ZNK6Player6hasGunEv+0x24>)
  327a52:	447b      	add	r3, pc
  327a54:	589b      	ldr	r3, [r3, r2]
  327a56:	6802      	ldr	r2, [r0, #0]
  327a58:	681c      	ldr	r4, [r3, #0]
  327a5a:	2390      	movs	r3, #144
  327a5c:	58d3      	ldr	r3, [r2, r3]
  327a5e:	4798      	blx	r3
  327a60:	1c01      	adds	r1, r0, #0
  327a62:	1c20      	adds	r0, r4, #0
  327a64:	f7a0 f85e 	bl	2c7b24 <_ZN13WeaponManager14hasUnlockedGunER11WeaponInfos>
  327a68:	bd10      	pop	{r4, pc}
  327a6a:	46c0      	nop			(mov r8, r8)
  327a6c:	0034c132 	.word	0x0034c132
  327a70:	00001224 	.word	0x00001224
