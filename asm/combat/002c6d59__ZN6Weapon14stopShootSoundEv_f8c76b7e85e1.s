/* _ZN6Weapon14stopShootSoundEv
 * Weapon::stopShootSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69233
 * Address: 0x002c6d59  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69233
 * Status: analysis listing
 */

002c6d58 <_ZN6Weapon14stopShootSoundEv>:
  2c6d58:	b570      	push	{r4, r5, r6, lr}
  2c6d5a:	1c04      	adds	r4, r0, #0
  2c6d5c:	f7fe fbe2 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c6d60:	280a      	cmp	r0, #10
  2c6d62:	d10a      	bne.n	2c6d7a <_ZN6Weapon14stopShootSoundEv+0x22>
  2c6d64:	2588      	movs	r5, #136
  2c6d66:	f7be f919 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c6d6a:	4b04      	ldr	r3, [pc, #16]	(2c6d7c <_ZN6Weapon14stopShootSoundEv+0x24>)
  2c6d6c:	5962      	ldr	r2, [r4, r5]
  2c6d6e:	21e3      	movs	r1, #227
  2c6d70:	f0a8 fc6e 	bl	36f650 <_ZN12SoundManager4stopEiif>
  2c6d74:	2302      	movs	r3, #2
  2c6d76:	425b      	negs	r3, r3
  2c6d78:	5163      	str	r3, [r4, r5]
  2c6d7a:	bd70      	pop	{r4, r5, r6, pc}
  2c6d7c:	447a0000 	.word	0x447a0000
