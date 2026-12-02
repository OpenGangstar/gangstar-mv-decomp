/* _ZN7Vehicle19getSmallImpactSoundEv
 * Vehicle::getSmallImpactSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61721
 * Address: 0x00339b25  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Car.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61721
 * Status: analysis listing
 */

00339b24 <_ZN7Vehicle19getSmallImpactSoundEv>:
  339b24:	b510      	push	{r4, lr}
  339b26:	4c06      	ldr	r4, [pc, #24]	(339b40 <_ZN7Vehicle19getSmallImpactSoundEv+0x1c>)
  339b28:	f745 eb4e 	blx	27f1c8 <_stack+0x1ff1c8>
  339b2c:	4b05      	ldr	r3, [pc, #20]	(339b44 <_ZN7Vehicle19getSmallImpactSoundEv+0x20>)
  339b2e:	447c      	add	r4, pc
  339b30:	2103      	movs	r1, #3
  339b32:	58e4      	ldr	r4, [r4, r3]
  339b34:	f745 e8fc 	blx	27ed30 <_stack+0x1fed30>
  339b38:	0089      	lsls	r1, r1, #2
  339b3a:	5908      	ldr	r0, [r1, r4]
  339b3c:	bd10      	pop	{r4, pc}
  339b3e:	46c0      	nop			(mov r8, r8)
  339b40:	0033a056 	.word	0x0033a056
  339b44:	00002e80 	.word	0x00002e80
