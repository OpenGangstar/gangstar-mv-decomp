/* _ZN9Character12stopShootingEv
 * Character::stopShooting()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54914
 * Address: 0x0030f199  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54914
 * Status: analysis listing
 */

0030f198 <_ZN9Character12stopShootingEv>:
  30f198:	b570      	push	{r4, r5, r6, lr}
  30f19a:	6803      	ldr	r3, [r0, #0]
  30f19c:	259e      	movs	r5, #158
  30f19e:	006d      	lsls	r5, r5, #1
  30f1a0:	595b      	ldr	r3, [r3, r5]
  30f1a2:	1c04      	adds	r4, r0, #0
  30f1a4:	4798      	blx	r3
  30f1a6:	2800      	cmp	r0, #0
  30f1a8:	d005      	beq.n	30f1b6 <_ZN9Character12stopShootingEv+0x1e>
  30f1aa:	6823      	ldr	r3, [r4, #0]
  30f1ac:	1c20      	adds	r0, r4, #0
  30f1ae:	595b      	ldr	r3, [r3, r5]
  30f1b0:	4798      	blx	r3
  30f1b2:	f7b7 fdd1 	bl	2c6d58 <_ZN6Weapon14stopShootSoundEv>
  30f1b6:	4b02      	ldr	r3, [pc, #8]	(30f1c0 <_ZN9Character12stopShootingEv+0x28>)
  30f1b8:	2201      	movs	r2, #1
  30f1ba:	54e2      	strb	r2, [r4, r3]
  30f1bc:	bd70      	pop	{r4, r5, r6, pc}
  30f1be:	46c0      	nop			(mov r8, r8)
  30f1c0:	00000444 	.word	0x00000444
