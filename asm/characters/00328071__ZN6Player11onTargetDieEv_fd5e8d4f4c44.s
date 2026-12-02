/* _ZN6Player11onTargetDieEv
 * Player::onTargetDie()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53136
 * Address: 0x00328071  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53136
 * Status: analysis listing
 */

00328070 <_ZN6Player11onTargetDieEv>:
  328070:	b570      	push	{r4, r5, r6, lr}
  328072:	1d05      	adds	r5, r0, #4
  328074:	2100      	movs	r1, #0
  328076:	1c04      	adds	r4, r0, #0
  328078:	1c28      	adds	r0, r5, #0
  32807a:	f7e4 fc4d 	bl	30c918 <_ZN9Character18removeSubAnimationEi>
  32807e:	1c28      	adds	r0, r5, #0
  328080:	f7f0 ff0a 	bl	318e98 <_ZN9Character10drawWeaponEv>
  328084:	f75a f9c0 	bl	282408 <_ZN11Application11GetInstanceEv>
  328088:	4b04      	ldr	r3, [pc, #16]	(32809c <_ZN6Player11onTargetDieEv+0x2c>)
  32808a:	58c3      	ldr	r3, [r0, r3]
  32808c:	6a18      	ldr	r0, [r3, #32]
  32808e:	6803      	ldr	r3, [r0, #0]
  328090:	691b      	ldr	r3, [r3, #16]
  328092:	4798      	blx	r3
  328094:	23d1      	movs	r3, #209
  328096:	00db      	lsls	r3, r3, #3
  328098:	50e0      	str	r0, [r4, r3]
  32809a:	bd70      	pop	{r4, r5, r6, pc}
  32809c:	000179bc 	.word	0x000179bc
