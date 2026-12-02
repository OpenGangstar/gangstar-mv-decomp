/* _ZN7Vehicle18getHardImpactSoundEv
 * Vehicle::getHardImpactSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66413
 * Address: 0x00339add  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Car.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66413
 * Status: analysis listing
 */

00339adc <_ZN7Vehicle18getHardImpactSoundEv>:
  339adc:	b510      	push	{r4, lr}
  339ade:	4c06      	ldr	r4, [pc, #24]	(339af8 <_ZN7Vehicle18getHardImpactSoundEv+0x1c>)
  339ae0:	f745 eb72 	blx	27f1c8 <_stack+0x1ff1c8>
  339ae4:	4b05      	ldr	r3, [pc, #20]	(339afc <_ZN7Vehicle18getHardImpactSoundEv+0x20>)
  339ae6:	447c      	add	r4, pc
  339ae8:	2103      	movs	r1, #3
  339aea:	58e4      	ldr	r4, [r4, r3]
  339aec:	f745 e920 	blx	27ed30 <_stack+0x1fed30>
  339af0:	0089      	lsls	r1, r1, #2
  339af2:	5908      	ldr	r0, [r1, r4]
  339af4:	bd10      	pop	{r4, pc}
  339af6:	46c0      	nop			(mov r8, r8)
  339af8:	0033a09e 	.word	0x0033a09e
  339afc:	000028b0 	.word	0x000028b0
