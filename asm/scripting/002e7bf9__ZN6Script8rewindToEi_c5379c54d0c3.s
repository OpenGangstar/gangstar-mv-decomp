/* _ZN6Script8rewindToEi
 * Script::rewindTo(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71956
 * Address: 0x002e7bf9  Size: 0x3a
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script
 * Source file candidate: Script.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71956
 * Status: analysis listing
 */

002e7bf8 <_ZN6Script8rewindToEi>:
  2e7bf8:	b570      	push	{r4, r5, r6, lr}
  2e7bfa:	1c04      	adds	r4, r0, #0
  2e7bfc:	1c0d      	adds	r5, r1, #0
  2e7bfe:	f7ff ff53 	bl	2e7aa8 <_ZNK6Script5endedEv>
  2e7c02:	2800      	cmp	r0, #0
  2e7c04:	d102      	bne.n	2e7c0c <_ZN6Script8rewindToEi+0x14>
  2e7c06:	68a3      	ldr	r3, [r4, #8]
  2e7c08:	2b00      	cmp	r3, #0
  2e7c0a:	da00      	bge.n	2e7c0e <_ZN6Script8rewindToEi+0x16>
  2e7c0c:	bd70      	pop	{r4, r5, r6, pc}
  2e7c0e:	6922      	ldr	r2, [r4, #16]
  2e7c10:	009b      	lsls	r3, r3, #2
  2e7c12:	5898      	ldr	r0, [r3, r2]
  2e7c14:	6803      	ldr	r3, [r0, #0]
  2e7c16:	69db      	ldr	r3, [r3, #28]
  2e7c18:	4798      	blx	r3
  2e7c1a:	42a8      	cmp	r0, r5
  2e7c1c:	d0f6      	beq.n	2e7c0c <_ZN6Script8rewindToEi+0x14>
  2e7c1e:	68a2      	ldr	r2, [r4, #8]
  2e7c20:	6923      	ldr	r3, [r4, #16]
  2e7c22:	0091      	lsls	r1, r2, #2
  2e7c24:	58c8      	ldr	r0, [r1, r3]
  2e7c26:	3a01      	subs	r2, #1
  2e7c28:	6803      	ldr	r3, [r0, #0]
  2e7c2a:	691b      	ldr	r3, [r3, #16]
  2e7c2c:	60a2      	str	r2, [r4, #8]
  2e7c2e:	4798      	blx	r3
  2e7c30:	e7e9      	b.n	2e7c06 <_ZN6Script8rewindToEi+0xe>
