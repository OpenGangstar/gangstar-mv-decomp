/* _ZN4Path4LoadERKN7Structs4PathEPN6glitch7collada15CColladaFactoryE
 * Path::Load(Structs::Path const&, glitch::collada::CColladaFactory*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56185
 * Address: 0x00327455  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Path
 * Source file candidate: Path.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56185
 * Status: analysis listing
 */

00327454 <_ZN4Path4LoadERKN7Structs4PathEPN6glitch7collada15CColladaFactoryE>:
  327454:	b5f0      	push	{r4, r5, r6, r7, lr}
  327456:	465f      	mov	r7, fp
  327458:	4656      	mov	r6, sl
  32745a:	464d      	mov	r5, r9
  32745c:	4644      	mov	r4, r8
  32745e:	b4f0      	push	{r4, r5, r6, r7}
  327460:	1c0e      	adds	r6, r1, #0
  327462:	b085      	sub	sp, #20
  327464:	2200      	movs	r2, #0
  327466:	4683      	mov	fp, r0
  327468:	f77a fd2e 	bl	2a1ec8 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  32746c:	6c33      	ldr	r3, [r6, #64]
  32746e:	2b02      	cmp	r3, #2
  327470:	dd22      	ble.n	3274b8 <_ZN4Path4LoadERKN7Structs4PathEPN6glitch7collada15CColladaFactoryE+0x64>
  327472:	2400      	movs	r4, #0
  327474:	46a0      	mov	r8, r4
  327476:	af01      	add	r7, sp, #4
  327478:	6c73      	ldr	r3, [r6, #68]
  32747a:	191d      	adds	r5, r3, r4
  32747c:	6868      	ldr	r0, [r5, #4]
  32747e:	469a      	mov	sl, r3
  327480:	f757 ec86 	blx	27ed90 <_stack+0x1fed90>
  327484:	4681      	mov	r9, r0
  327486:	68a8      	ldr	r0, [r5, #8]
  327488:	f757 ec82 	blx	27ed90 <_stack+0x1fed90>
  32748c:	4653      	mov	r3, sl
  32748e:	1c05      	adds	r5, r0, #0
  327490:	5918      	ldr	r0, [r3, r4]
  327492:	f757 ec7e 	blx	27ed90 <_stack+0x1fed90>
  327496:	464b      	mov	r3, r9
  327498:	6038      	str	r0, [r7, #0]
  32749a:	607b      	str	r3, [r7, #4]
  32749c:	4658      	mov	r0, fp
  32749e:	1c39      	adds	r1, r7, #0
  3274a0:	60bd      	str	r5, [r7, #8]
  3274a2:	f7ff fef9 	bl	327298 <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE>
  3274a6:	2301      	movs	r3, #1
  3274a8:	6c30      	ldr	r0, [r6, #64]
  3274aa:	2103      	movs	r1, #3
  3274ac:	4498      	add	r8, r3
  3274ae:	340c      	adds	r4, #12
  3274b0:	f757 e9a4 	blx	27e7fc <_stack+0x1fe7fc>
  3274b4:	4540      	cmp	r0, r8
  3274b6:	dcdf      	bgt.n	327478 <_ZN4Path4LoadERKN7Structs4PathEPN6glitch7collada15CColladaFactoryE+0x24>
  3274b8:	6c70      	ldr	r0, [r6, #68]
  3274ba:	2800      	cmp	r0, #0
  3274bc:	d001      	beq.n	3274c2 <_ZN4Path4LoadERKN7Structs4PathEPN6glitch7collada15CColladaFactoryE+0x6e>
  3274be:	f759 ffab 	bl	281418 <_ZdaPv>
  3274c2:	b005      	add	sp, #20
  3274c4:	bc3c      	pop	{r2, r3, r4, r5}
  3274c6:	4690      	mov	r8, r2
  3274c8:	4699      	mov	r9, r3
  3274ca:	46a2      	mov	sl, r4
  3274cc:	46ab      	mov	fp, r5
  3274ce:	bdf0      	pop	{r4, r5, r6, r7, pc}
