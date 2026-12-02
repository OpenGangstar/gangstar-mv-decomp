/* _ZN9SpawnZone9PostLoad2Ev
 * SpawnZone::PostLoad2()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70951
 * Address: 0x0032c091  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70951
 * Status: analysis listing
 */

0032c090 <_ZN9SpawnZone9PostLoad2Ev>:
  32c090:	b570      	push	{r4, r5, r6, lr}
  32c092:	6a83      	ldr	r3, [r0, #40]
  32c094:	2b03      	cmp	r3, #3
  32c096:	d000      	beq.n	32c09a <_ZN9SpawnZone9PostLoad2Ev+0xa>
  32c098:	bd70      	pop	{r4, r5, r6, pc}
  32c09a:	6f05      	ldr	r5, [r0, #112]
  32c09c:	6f43      	ldr	r3, [r0, #116]
  32c09e:	429d      	cmp	r5, r3
  32c0a0:	d0fa      	beq.n	32c098 <_ZN9SpawnZone9PostLoad2Ev+0x8>
  32c0a2:	2600      	movs	r6, #0
  32c0a4:	62ae      	str	r6, [r5, #40]
  32c0a6:	6f03      	ldr	r3, [r0, #112]
  32c0a8:	6f41      	ldr	r1, [r0, #116]
  32c0aa:	428b      	cmp	r3, r1
  32c0ac:	d00a      	beq.n	32c0c4 <_ZN9SpawnZone9PostLoad2Ev+0x34>
  32c0ae:	88ac      	ldrh	r4, [r5, #4]
  32c0b0:	885a      	ldrh	r2, [r3, #2]
  32c0b2:	42a2      	cmp	r2, r4
  32c0b4:	d103      	bne.n	32c0be <_ZN9SpawnZone9PostLoad2Ev+0x2e>
  32c0b6:	e009      	b.n	32c0cc <_ZN9SpawnZone9PostLoad2Ev+0x3c>
  32c0b8:	885a      	ldrh	r2, [r3, #2]
  32c0ba:	42a2      	cmp	r2, r4
  32c0bc:	d006      	beq.n	32c0cc <_ZN9SpawnZone9PostLoad2Ev+0x3c>
  32c0be:	332c      	adds	r3, #44
  32c0c0:	428b      	cmp	r3, r1
  32c0c2:	d1f9      	bne.n	32c0b8 <_ZN9SpawnZone9PostLoad2Ev+0x28>
  32c0c4:	352c      	adds	r5, #44
  32c0c6:	42ab      	cmp	r3, r5
  32c0c8:	d1ec      	bne.n	32c0a4 <_ZN9SpawnZone9PostLoad2Ev+0x14>
  32c0ca:	e7e5      	b.n	32c098 <_ZN9SpawnZone9PostLoad2Ev+0x8>
  32c0cc:	62ab      	str	r3, [r5, #40]
  32c0ce:	6f43      	ldr	r3, [r0, #116]
  32c0d0:	352c      	adds	r5, #44
  32c0d2:	42ab      	cmp	r3, r5
  32c0d4:	d1e6      	bne.n	32c0a4 <_ZN9SpawnZone9PostLoad2Ev+0x14>
  32c0d6:	e7df      	b.n	32c098 <_ZN9SpawnZone9PostLoad2Ev+0x8>
