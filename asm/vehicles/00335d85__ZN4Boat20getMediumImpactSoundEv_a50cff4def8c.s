/* _ZN4Boat20getMediumImpactSoundEv
 * Boat::getMediumImpactSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59062
 * Address: 0x00335d85  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59062
 * Status: analysis listing
 */

00335d84 <_ZN4Boat20getMediumImpactSoundEv>:
  335d84:	b510      	push	{r4, lr}
  335d86:	4c06      	ldr	r4, [pc, #24]	(335da0 <_ZN4Boat20getMediumImpactSoundEv+0x1c>)
  335d88:	f749 ea1e 	blx	27f1c8 <_stack+0x1ff1c8>
  335d8c:	4b05      	ldr	r3, [pc, #20]	(335da4 <_ZN4Boat20getMediumImpactSoundEv+0x20>)
  335d8e:	447c      	add	r4, pc
  335d90:	2103      	movs	r1, #3
  335d92:	58e4      	ldr	r4, [r4, r3]
  335d94:	f748 efcc 	blx	27ed30 <_stack+0x1fed30>
  335d98:	0089      	lsls	r1, r1, #2
  335d9a:	5908      	ldr	r0, [r1, r4]
  335d9c:	bd10      	pop	{r4, pc}
  335d9e:	46c0      	nop			(mov r8, r8)
  335da0:	0033ddf6 	.word	0x0033ddf6
  335da4:	00000f34 	.word	0x00000f34
