/* _ZNK9Character9isDrivingEv
 * Character::isDriving() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49084
 * Address: 0x0030bff5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49084
 * Status: analysis listing
 */

0030bff4 <_ZNK9Character9isDrivingEv>:
  30bff4:	b510      	push	{r4, lr}
  30bff6:	4b08      	ldr	r3, [pc, #32]	(30c018 <_ZNK9Character9isDrivingEv+0x24>)
  30bff8:	58c2      	ldr	r2, [r0, r3]
  30bffa:	2300      	movs	r3, #0
  30bffc:	0551      	lsls	r1, r2, #21
  30bffe:	d401      	bmi.n	30c004 <_ZNK9Character9isDrivingEv+0x10>
  30c000:	1c18      	adds	r0, r3, #0
  30c002:	bd10      	pop	{r4, pc}
  30c004:	6802      	ldr	r2, [r0, #0]
  30c006:	2386      	movs	r3, #134
  30c008:	005b      	lsls	r3, r3, #1
  30c00a:	58d3      	ldr	r3, [r2, r3]
  30c00c:	4798      	blx	r3
  30c00e:	1c03      	adds	r3, r0, #0
  30c010:	1e5a      	subs	r2, r3, #1
  30c012:	4193      	sbcs	r3, r2
  30c014:	e7f4      	b.n	30c000 <_ZNK9Character9isDrivingEv+0xc>
  30c016:	46c0      	nop			(mov r8, r8)
  30c018:	00000584 	.word	0x00000584
