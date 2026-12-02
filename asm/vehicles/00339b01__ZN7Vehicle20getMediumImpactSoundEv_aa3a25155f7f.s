/* _ZN7Vehicle20getMediumImpactSoundEv
 * Vehicle::getMediumImpactSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48679
 * Address: 0x00339b01  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Car.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48679
 * Status: analysis listing
 */

00339b00 <_ZN7Vehicle20getMediumImpactSoundEv>:
  339b00:	b510      	push	{r4, lr}
  339b02:	4c06      	ldr	r4, [pc, #24]	(339b1c <_ZN7Vehicle20getMediumImpactSoundEv+0x1c>)
  339b04:	f745 eb60 	blx	27f1c8 <_stack+0x1ff1c8>
  339b08:	4b05      	ldr	r3, [pc, #20]	(339b20 <_ZN7Vehicle20getMediumImpactSoundEv+0x20>)
  339b0a:	447c      	add	r4, pc
  339b0c:	2103      	movs	r1, #3
  339b0e:	58e4      	ldr	r4, [r4, r3]
  339b10:	f745 e90e 	blx	27ed30 <_stack+0x1fed30>
  339b14:	0089      	lsls	r1, r1, #2
  339b16:	5908      	ldr	r0, [r1, r4]
  339b18:	bd10      	pop	{r4, pc}
  339b1a:	46c0      	nop			(mov r8, r8)
  339b1c:	0033a07a 	.word	0x0033a07a
  339b20:	00002314 	.word	0x00002314
