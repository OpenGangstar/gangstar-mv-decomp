/* _ZNK13WeaponManager18releaseWeaponInfosEP11WeaponInfos
 * WeaponManager::releaseWeaponInfos(WeaponInfos*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47455
 * Address: 0x002c7b51  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47455
 * Status: analysis listing
 */

002c7b50 <_ZNK13WeaponManager18releaseWeaponInfosEP11WeaponInfos>:
  2c7b50:	b570      	push	{r4, r5, r6, lr}
  2c7b52:	1e0d      	subs	r5, r1, #0
  2c7b54:	d00e      	beq.n	2c7b74 <_ZNK13WeaponManager18releaseWeaponInfosEP11WeaponInfos+0x24>
  2c7b56:	2400      	movs	r4, #0
  2c7b58:	2600      	movs	r6, #0
  2c7b5a:	5928      	ldr	r0, [r5, r4]
  2c7b5c:	2800      	cmp	r0, #0
  2c7b5e:	d002      	beq.n	2c7b66 <_ZNK13WeaponManager18releaseWeaponInfosEP11WeaponInfos+0x16>
  2c7b60:	6803      	ldr	r3, [r0, #0]
  2c7b62:	691b      	ldr	r3, [r3, #16]
  2c7b64:	4798      	blx	r3
  2c7b66:	512e      	str	r6, [r5, r4]
  2c7b68:	3404      	adds	r4, #4
  2c7b6a:	2c40      	cmp	r4, #64
  2c7b6c:	d1f5      	bne.n	2c7b5a <_ZNK13WeaponManager18releaseWeaponInfosEP11WeaponInfos+0xa>
  2c7b6e:	1c28      	adds	r0, r5, #0
  2c7b70:	f7b9 fc58 	bl	281424 <_ZdlPv>
  2c7b74:	bd70      	pop	{r4, r5, r6, pc}
