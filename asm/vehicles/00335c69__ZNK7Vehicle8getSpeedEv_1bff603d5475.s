/* _ZNK7Vehicle8getSpeedEv
 * Vehicle::getSpeed() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59436
 * Address: 0x00335c69  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59436
 * Status: analysis listing
 */

00335c68 <_ZNK7Vehicle8getSpeedEv>:
  335c68:	b510      	push	{r4, lr}
  335c6a:	23f5      	movs	r3, #245
  335c6c:	009b      	lsls	r3, r3, #2
  335c6e:	58c0      	ldr	r0, [r0, r3]
  335c70:	4903      	ldr	r1, [pc, #12]	(335c80 <_ZNK7Vehicle8getSpeedEv+0x18>)
  335c72:	f749 ea20 	blx	27f0b4 <_stack+0x1ff0b4>
  335c76:	4903      	ldr	r1, [pc, #12]	(335c84 <_ZNK7Vehicle8getSpeedEv+0x1c>)
  335c78:	f749 ea88 	blx	27f18c <_stack+0x1ff18c>
  335c7c:	bd10      	pop	{r4, pc}
  335c7e:	46c0      	nop			(mov r8, r8)
  335c80:	447a0000 	.word	0x447a0000
  335c84:	45610000 	.word	0x45610000
