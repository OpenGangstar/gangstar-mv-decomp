/* _ZNK6Weapon19playStartShootSoundEN6glitch4core8vector3dIfEE
 * Weapon::playStartShootSound(glitch::core::vector3d<float>) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49199
 * Address: 0x002c6045  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49199
 * Status: analysis listing
 */

002c6044 <_ZNK6Weapon19playStartShootSoundEN6glitch4core8vector3dIfEE>:
  2c6044:	b510      	push	{r4, lr}
  2c6046:	b082      	sub	sp, #8
  2c6048:	1c0c      	adds	r4, r1, #0
  2c604a:	f7ff fa6b 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c604e:	280a      	cmp	r0, #10
  2c6050:	d107      	bne.n	2c6062 <_ZNK6Weapon19playStartShootSoundEN6glitch4core8vector3dIfEE+0x1e>
  2c6052:	f7be ffa3 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c6056:	2300      	movs	r3, #0
  2c6058:	21e5      	movs	r1, #229
  2c605a:	1c22      	adds	r2, r4, #0
  2c605c:	9300      	str	r3, [sp, #0]
  2c605e:	f0a8 fc65 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c6062:	b002      	add	sp, #8
  2c6064:	bd10      	pop	{r4, pc}
