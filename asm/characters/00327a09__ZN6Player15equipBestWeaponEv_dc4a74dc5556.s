/* _ZN6Player15equipBestWeaponEv
 * Player::equipBestWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53792
 * Address: 0x00327a09  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53792
 * Status: analysis listing
 */

00327a08 <_ZN6Player15equipBestWeaponEv>:
  327a08:	b570      	push	{r4, r5, r6, lr}
  327a0a:	4b09      	ldr	r3, [pc, #36]	(327a30 <_ZN6Player15equipBestWeaponEv+0x28>)
  327a0c:	4909      	ldr	r1, [pc, #36]	(327a34 <_ZN6Player15equipBestWeaponEv+0x2c>)
  327a0e:	6802      	ldr	r2, [r0, #0]
  327a10:	447b      	add	r3, pc
  327a12:	585b      	ldr	r3, [r3, r1]
  327a14:	6f55      	ldr	r5, [r2, #116]
  327a16:	1c04      	adds	r4, r0, #0
  327a18:	681e      	ldr	r6, [r3, #0]
  327a1a:	2390      	movs	r3, #144
  327a1c:	58d3      	ldr	r3, [r2, r3]
  327a1e:	4798      	blx	r3
  327a20:	1c01      	adds	r1, r0, #0
  327a22:	1c30      	adds	r0, r6, #0
  327a24:	f79f ffe0 	bl	2c79e8 <_ZN13WeaponManager21getBestUnlockedWeaponER11WeaponInfos>
  327a28:	1c01      	adds	r1, r0, #0
  327a2a:	1c20      	adds	r0, r4, #0
  327a2c:	47a8      	blx	r5
  327a2e:	bd70      	pop	{r4, r5, r6, pc}
  327a30:	0034c174 	.word	0x0034c174
  327a34:	00001224 	.word	0x00001224
