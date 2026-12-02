/* _ZN4Boat19getSmallImpactSoundEv
 * Boat::getSmallImpactSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62150
 * Address: 0x00335da9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62150
 * Status: analysis listing
 */

00335da8 <_ZN4Boat19getSmallImpactSoundEv>:
  335da8:	b510      	push	{r4, lr}
  335daa:	4c06      	ldr	r4, [pc, #24]	(335dc4 <_ZN4Boat19getSmallImpactSoundEv+0x1c>)
  335dac:	f749 ea0c 	blx	27f1c8 <_stack+0x1ff1c8>
  335db0:	4b05      	ldr	r3, [pc, #20]	(335dc8 <_ZN4Boat19getSmallImpactSoundEv+0x20>)
  335db2:	447c      	add	r4, pc
  335db4:	2103      	movs	r1, #3
  335db6:	58e4      	ldr	r4, [r4, r3]
  335db8:	f748 efba 	blx	27ed30 <_stack+0x1fed30>
  335dbc:	0089      	lsls	r1, r1, #2
  335dbe:	5908      	ldr	r0, [r1, r4]
  335dc0:	bd10      	pop	{r4, pc}
  335dc2:	46c0      	nop			(mov r8, r8)
  335dc4:	0033ddd2 	.word	0x0033ddd2
  335dc8:	000006dc 	.word	0x000006dc
