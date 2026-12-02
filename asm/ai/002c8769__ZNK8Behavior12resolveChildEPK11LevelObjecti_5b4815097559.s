/* _ZNK8Behavior12resolveChildEPK11LevelObjecti
 * Behavior::resolveChild(LevelObject const*, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59868
 * Address: 0x002c8769  Size: 0x92
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59868
 * Status: analysis listing
 */

002c8768 <_ZNK8Behavior12resolveChildEPK11LevelObjecti>:
  2c8768:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c876a:	465f      	mov	r7, fp
  2c876c:	4656      	mov	r6, sl
  2c876e:	464d      	mov	r5, r9
  2c8770:	4644      	mov	r4, r8
  2c8772:	b4f0      	push	{r4, r5, r6, r7}
  2c8774:	1c16      	adds	r6, r2, #0
  2c8776:	3602      	adds	r6, #2
  2c8778:	4681      	mov	r9, r0
  2c877a:	00b6      	lsls	r6, r6, #2
  2c877c:	444e      	add	r6, r9
  2c877e:	6873      	ldr	r3, [r6, #4]
  2c8780:	b083      	sub	sp, #12
  2c8782:	4688      	mov	r8, r1
  2c8784:	4693      	mov	fp, r2
  2c8786:	2b00      	cmp	r3, #0
  2c8788:	dd2c      	ble.n	2c87e4 <_ZNK8Behavior12resolveChildEPK11LevelObjecti+0x7c>
  2c878a:	1c15      	adds	r5, r2, #0
  2c878c:	3504      	adds	r5, #4
  2c878e:	00ad      	lsls	r5, r5, #2
  2c8790:	444d      	add	r5, r9
  2c8792:	aa01      	add	r2, sp, #4
  2c8794:	2400      	movs	r4, #0
  2c8796:	3504      	adds	r5, #4
  2c8798:	4692      	mov	sl, r2
  2c879a:	3604      	adds	r6, #4
  2c879c:	682b      	ldr	r3, [r5, #0]
  2c879e:	00a7      	lsls	r7, r4, #2
  2c87a0:	59db      	ldr	r3, [r3, r7]
  2c87a2:	68db      	ldr	r3, [r3, #12]
  2c87a4:	9301      	str	r3, [sp, #4]
  2c87a6:	2b00      	cmp	r3, #0
  2c87a8:	d006      	beq.n	2c87b8 <_ZNK8Behavior12resolveChildEPK11LevelObjecti+0x50>
  2c87aa:	4650      	mov	r0, sl
  2c87ac:	4641      	mov	r1, r8
  2c87ae:	2200      	movs	r2, #0
  2c87b0:	f001 f9ae 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c87b4:	2800      	cmp	r0, #0
  2c87b6:	d011      	beq.n	2c87dc <_ZNK8Behavior12resolveChildEPK11LevelObjecti+0x74>
  2c87b8:	682b      	ldr	r3, [r5, #0]
  2c87ba:	4641      	mov	r1, r8
  2c87bc:	59db      	ldr	r3, [r3, r7]
  2c87be:	6898      	ldr	r0, [r3, #8]
  2c87c0:	6803      	ldr	r3, [r0, #0]
  2c87c2:	681b      	ldr	r3, [r3, #0]
  2c87c4:	4798      	blx	r3
  2c87c6:	2800      	cmp	r0, #0
  2c87c8:	d008      	beq.n	2c87dc <_ZNK8Behavior12resolveChildEPK11LevelObjecti+0x74>
  2c87ca:	682b      	ldr	r3, [r5, #0]
  2c87cc:	59d8      	ldr	r0, [r3, r7]
  2c87ce:	b003      	add	sp, #12
  2c87d0:	bc3c      	pop	{r2, r3, r4, r5}
  2c87d2:	4690      	mov	r8, r2
  2c87d4:	4699      	mov	r9, r3
  2c87d6:	46a2      	mov	sl, r4
  2c87d8:	46ab      	mov	fp, r5
  2c87da:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c87dc:	6833      	ldr	r3, [r6, #0]
  2c87de:	3401      	adds	r4, #1
  2c87e0:	42a3      	cmp	r3, r4
  2c87e2:	dcdb      	bgt.n	2c879c <_ZNK8Behavior12resolveChildEPK11LevelObjecti+0x34>
  2c87e4:	464a      	mov	r2, r9
  2c87e6:	6ad3      	ldr	r3, [r2, #44]
  2c87e8:	2000      	movs	r0, #0
  2c87ea:	2b00      	cmp	r3, #0
  2c87ec:	d0ef      	beq.n	2c87ce <_ZNK8Behavior12resolveChildEPK11LevelObjecti+0x66>
  2c87ee:	1c18      	adds	r0, r3, #0
  2c87f0:	4641      	mov	r1, r8
  2c87f2:	465a      	mov	r2, fp
  2c87f4:	f7ff ffb8 	bl	2c8768 <_ZNK8Behavior12resolveChildEPK11LevelObjecti>
  2c87f8:	e7e9      	b.n	2c87ce <_ZNK8Behavior12resolveChildEPK11LevelObjecti+0x66>
