/* _ZN5World17AddFromDescriptorERK15WorldDescriptorb
 * World::AddFromDescriptor(WorldDescriptor const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51447
 * Address: 0x002b453d  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World
 * Source file candidate: World.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51447
 * Status: analysis listing
 */

002b453c <_ZN5World17AddFromDescriptorERK15WorldDescriptorb>:
  2b453c:	b570      	push	{r4, r5, r6, lr}
  2b453e:	680c      	ldr	r4, [r1, #0]
  2b4540:	6905      	ldr	r5, [r0, #16]
  2b4542:	4b0b      	ldr	r3, [pc, #44]	(2b4570 <_ZN5World17AddFromDescriptorERK15WorldDescriptorb+0x34>)
  2b4544:	432c      	orrs	r4, r5
  2b4546:	6104      	str	r4, [r0, #16]
  2b4548:	2401      	movs	r4, #1
  2b454a:	447b      	add	r3, pc
  2b454c:	6084      	str	r4, [r0, #8]
  2b454e:	2a00      	cmp	r2, #0
  2b4550:	d006      	beq.n	2b4560 <_ZN5World17AddFromDescriptorERK15WorldDescriptorb+0x24>
  2b4552:	4a08      	ldr	r2, [pc, #32]	(2b4574 <_ZN5World17AddFromDescriptorERK15WorldDescriptorb+0x38>)
  2b4554:	6849      	ldr	r1, [r1, #4]
  2b4556:	589b      	ldr	r3, [r3, r2]
  2b4558:	6818      	ldr	r0, [r3, #0]
  2b455a:	f7ea fd65 	bl	29f028 <_ZN17GameObjectManager15LoadSpawnPointsEPKc>
  2b455e:	bd70      	pop	{r4, r5, r6, pc}
  2b4560:	4a04      	ldr	r2, [pc, #16]	(2b4574 <_ZN5World17AddFromDescriptorERK15WorldDescriptorb+0x38>)
  2b4562:	6849      	ldr	r1, [r1, #4]
  2b4564:	589b      	ldr	r3, [r3, r2]
  2b4566:	6818      	ldr	r0, [r3, #0]
  2b4568:	f7ea fdce 	bl	29f108 <_ZN17GameObjectManager4LoadEPc>
  2b456c:	e7f7      	b.n	2b455e <_ZN5World17AddFromDescriptorERK15WorldDescriptorb+0x22>
  2b456e:	46c0      	nop			(mov r8, r8)
  2b4570:	003bf63a 	.word	0x003bf63a
  2b4574:	000021ac 	.word	0x000021ac
