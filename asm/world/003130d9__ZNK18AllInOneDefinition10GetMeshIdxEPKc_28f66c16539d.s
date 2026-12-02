/* _ZNK18AllInOneDefinition10GetMeshIdxEPKc
 * AllInOneDefinition::GetMeshIdx(char const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52191
 * Address: 0x003130d9  Size: 0x32
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:AllInOneDefinition; source-marker subsystem differs:characters
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52191
 * Status: analysis listing
 */

003130d8 <_ZNK18AllInOneDefinition10GetMeshIdxEPKc>:
  3130d8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  3130da:	6945      	ldr	r5, [r0, #20]
  3130dc:	6986      	ldr	r6, [r0, #24]
  3130de:	1c0f      	adds	r7, r1, #0
  3130e0:	1b76      	subs	r6, r6, r5
  3130e2:	10b6      	asrs	r6, r6, #2
  3130e4:	2e00      	cmp	r6, #0
  3130e6:	d00d      	beq.n	313104 <_ZNK18AllInOneDefinition10GetMeshIdxEPKc+0x2c>
  3130e8:	2400      	movs	r4, #0
  3130ea:	e002      	b.n	3130f2 <_ZNK18AllInOneDefinition10GetMeshIdxEPKc+0x1a>
  3130ec:	3401      	adds	r4, #1
  3130ee:	42b4      	cmp	r4, r6
  3130f0:	d208      	bcs.n	313104 <_ZNK18AllInOneDefinition10GetMeshIdxEPKc+0x2c>
  3130f2:	00a3      	lsls	r3, r4, #2
  3130f4:	5959      	ldr	r1, [r3, r5]
  3130f6:	1c38      	adds	r0, r7, #0
  3130f8:	f76b ef88 	blx	27f00c <_stack+0x1ff00c>
  3130fc:	2800      	cmp	r0, #0
  3130fe:	d0f5      	beq.n	3130ec <_ZNK18AllInOneDefinition10GetMeshIdxEPKc+0x14>
  313100:	1c20      	adds	r0, r4, #0
  313102:	e001      	b.n	313108 <_ZNK18AllInOneDefinition10GetMeshIdxEPKc+0x30>
  313104:	2001      	movs	r0, #1
  313106:	4240      	negs	r0, r0
  313108:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
