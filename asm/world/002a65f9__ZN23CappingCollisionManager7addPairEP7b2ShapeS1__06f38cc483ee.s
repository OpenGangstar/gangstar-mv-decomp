/* _ZN23CappingCollisionManager7addPairEP7b2ShapeS1_
 * CappingCollisionManager::addPair(b2Shape*, b2Shape*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62153
 * Address: 0x002a65f9  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CappingCollisionManager; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62153
 * Status: analysis listing
 */

002a65f8 <_ZN23CappingCollisionManager7addPairEP7b2ShapeS1_>:
  2a65f8:	b530      	push	{r4, r5, lr}
  2a65fa:	b083      	sub	sp, #12
  2a65fc:	1c05      	adds	r5, r0, #0
  2a65fe:	9100      	str	r1, [sp, #0]
  2a6600:	9201      	str	r2, [sp, #4]
  2a6602:	f7fc fd23 	bl	2a304c <_ZN23CappingCollisionManager9pairExistEP7b2ShapeS1_>
  2a6606:	2800      	cmp	r0, #0
  2a6608:	d107      	bne.n	2a661a <_ZN23CappingCollisionManager7addPairEP7b2ShapeS1_+0x22>
  2a660a:	1c28      	adds	r0, r5, #0
  2a660c:	4669      	mov	r1, sp
  2a660e:	f7ff ffb5 	bl	2a657c <_ZNSt3mapISt4pairIP7b2ShapeS2_ES3_St4lessIS3_ESaIS0_IKS3_S3_EEEixIS3_EERS3_RKT_>
  2a6612:	9b00      	ldr	r3, [sp, #0]
  2a6614:	6003      	str	r3, [r0, #0]
  2a6616:	9b01      	ldr	r3, [sp, #4]
  2a6618:	6043      	str	r3, [r0, #4]
  2a661a:	b003      	add	sp, #12
  2a661c:	bd30      	pop	{r4, r5, pc}
