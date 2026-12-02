/* _ZN4Boat18getHardImpactSoundEv
 * Boat::getHardImpactSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58310
 * Address: 0x00335d61  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58310
 * Status: analysis listing
 */

00335d60 <_ZN4Boat18getHardImpactSoundEv>:
  335d60:	b510      	push	{r4, lr}
  335d62:	4c06      	ldr	r4, [pc, #24]	(335d7c <_ZN4Boat18getHardImpactSoundEv+0x1c>)
  335d64:	f749 ea30 	blx	27f1c8 <_stack+0x1ff1c8>
  335d68:	4b05      	ldr	r3, [pc, #20]	(335d80 <_ZN4Boat18getHardImpactSoundEv+0x20>)
  335d6a:	447c      	add	r4, pc
  335d6c:	2103      	movs	r1, #3
  335d6e:	58e4      	ldr	r4, [r4, r3]
  335d70:	f748 efde 	blx	27ed30 <_stack+0x1fed30>
  335d74:	0089      	lsls	r1, r1, #2
  335d76:	5908      	ldr	r0, [r1, r4]
  335d78:	bd10      	pop	{r4, pc}
  335d7a:	46c0      	nop			(mov r8, r8)
  335d7c:	0033de1a 	.word	0x0033de1a
  335d80:	00000690 	.word	0x00000690
