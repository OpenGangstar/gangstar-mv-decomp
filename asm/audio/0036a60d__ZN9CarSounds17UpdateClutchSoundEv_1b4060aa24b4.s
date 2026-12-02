/* _ZN9CarSounds17UpdateClutchSoundEv
 * CarSounds::UpdateClutchSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52271
 * Address: 0x0036a60d  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52271
 * Status: analysis listing
 */

0036a60c <_ZN9CarSounds17UpdateClutchSoundEv>:
  36a60c:	b570      	push	{r4, r5, r6, lr}
  36a60e:	2234      	movs	r2, #52
  36a610:	4b0d      	ldr	r3, [pc, #52]	(36a648 <_ZN9CarSounds17UpdateClutchSoundEv+0x3c>)
  36a612:	5c82      	ldrb	r2, [r0, r2]
  36a614:	1c04      	adds	r4, r0, #0
  36a616:	447b      	add	r3, pc
  36a618:	2a00      	cmp	r2, #0
  36a61a:	d014      	beq.n	36a646 <_ZN9CarSounds17UpdateClutchSoundEv+0x3a>
  36a61c:	4a0b      	ldr	r2, [pc, #44]	(36a64c <_ZN9CarSounds17UpdateClutchSoundEv+0x40>)
  36a61e:	589e      	ldr	r6, [r3, r2]
  36a620:	23ee      	movs	r3, #238
  36a622:	005b      	lsls	r3, r3, #1
  36a624:	58c5      	ldr	r5, [r0, r3]
  36a626:	23f2      	movs	r3, #242
  36a628:	005b      	lsls	r3, r3, #1
  36a62a:	58e1      	ldr	r1, [r4, r3]
  36a62c:	6940      	ldr	r0, [r0, #20]
  36a62e:	f714 edae 	blx	27f18c <_stack+0x1ff18c>
  36a632:	23fe      	movs	r3, #254
  36a634:	1c02      	adds	r2, r0, #0
  36a636:	059b      	lsls	r3, r3, #22
  36a638:	6876      	ldr	r6, [r6, #4]
  36a63a:	1c28      	adds	r0, r5, #0
  36a63c:	2100      	movs	r1, #0
  36a63e:	47b0      	blx	r6
  36a640:	23f0      	movs	r3, #240
  36a642:	005b      	lsls	r3, r3, #1
  36a644:	50e0      	str	r0, [r4, r3]
  36a646:	bd70      	pop	{r4, r5, r6, pc}
  36a648:	0030956e 	.word	0x0030956e
  36a64c:	00002e68 	.word	0x00002e68
