/* _ZNK6Weapon8GetFrontEv
 * Weapon::GetFront() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56595
 * Address: 0x002c56e9  Size: 0x2a
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56595
 * Status: analysis listing
 */

002c56e8 <_ZNK6Weapon8GetFrontEv>:
  2c56e8:	b530      	push	{r4, r5, lr}
  2c56ea:	b085      	sub	sp, #20
  2c56ec:	ad01      	add	r5, sp, #4
  2c56ee:	1c04      	adds	r4, r0, #0
  2c56f0:	1c28      	adds	r0, r5, #0
  2c56f2:	f7da f88b 	bl	29f80c <_ZNK11LevelObject8GetRightEv>
  2c56f6:	686a      	ldr	r2, [r5, #4]
  2c56f8:	68ab      	ldr	r3, [r5, #8]
  2c56fa:	9901      	ldr	r1, [sp, #4]
  2c56fc:	2080      	movs	r0, #128
  2c56fe:	0600      	lsls	r0, r0, #24
  2c5700:	1812      	adds	r2, r2, r0
  2c5702:	181b      	adds	r3, r3, r0
  2c5704:	1809      	adds	r1, r1, r0
  2c5706:	b005      	add	sp, #20
  2c5708:	1c20      	adds	r0, r4, #0
  2c570a:	6021      	str	r1, [r4, #0]
  2c570c:	6062      	str	r2, [r4, #4]
  2c570e:	60a3      	str	r3, [r4, #8]
  2c5710:	bd30      	pop	{r4, r5, pc}
