/* _ZNK19CharacterSFXManager13randomExcludeERii
 * CharacterSFXManager::randomExclude(int&, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67303
 * Address: 0x0036c8cd  Size: 0x76
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterSFXManager
 * Source file candidate: CharacterSFXManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67303
 * Status: analysis listing
 */

0036c8cc <_ZNK19CharacterSFXManager13randomExcludeERii>:
  36c8cc:	b570      	push	{r4, r5, r6, lr}
  36c8ce:	1c0c      	adds	r4, r1, #0
  36c8d0:	1c15      	adds	r5, r2, #0
  36c8d2:	2a01      	cmp	r2, #1
  36c8d4:	dd1d      	ble.n	36c912 <_ZNK19CharacterSFXManager13randomExcludeERii+0x46>
  36c8d6:	680b      	ldr	r3, [r1, #0]
  36c8d8:	2b00      	cmp	r3, #0
  36c8da:	db2a      	blt.n	36c932 <_ZNK19CharacterSFXManager13randomExcludeERii+0x66>
  36c8dc:	3d01      	subs	r5, #1
  36c8de:	42ab      	cmp	r3, r5
  36c8e0:	d00f      	beq.n	36c902 <_ZNK19CharacterSFXManager13randomExcludeERii+0x36>
  36c8e2:	2b00      	cmp	r3, #0
  36c8e4:	dd19      	ble.n	36c91a <_ZNK19CharacterSFXManager13randomExcludeERii+0x4e>
  36c8e6:	f712 ec70 	blx	27f1c8 <_stack+0x1ff1c8>
  36c8ea:	07c3      	lsls	r3, r0, #31
  36c8ec:	d409      	bmi.n	36c902 <_ZNK19CharacterSFXManager13randomExcludeERii+0x36>
  36c8ee:	f712 ec6c 	blx	27f1c8 <_stack+0x1ff1c8>
  36c8f2:	6821      	ldr	r1, [r4, #0]
  36c8f4:	1c4e      	adds	r6, r1, #1
  36c8f6:	1a69      	subs	r1, r5, r1
  36c8f8:	f712 ea1a 	blx	27ed30 <_stack+0x1fed30>
  36c8fc:	1870      	adds	r0, r6, r1
  36c8fe:	6020      	str	r0, [r4, #0]
  36c900:	bd70      	pop	{r4, r5, r6, pc}
  36c902:	f712 ec62 	blx	27f1c8 <_stack+0x1ff1c8>
  36c906:	6821      	ldr	r1, [r4, #0]
  36c908:	f712 ea12 	blx	27ed30 <_stack+0x1fed30>
  36c90c:	1c08      	adds	r0, r1, #0
  36c90e:	6021      	str	r1, [r4, #0]
  36c910:	e7f6      	b.n	36c900 <_ZNK19CharacterSFXManager13randomExcludeERii+0x34>
  36c912:	2a01      	cmp	r2, #1
  36c914:	d009      	beq.n	36c92a <_ZNK19CharacterSFXManager13randomExcludeERii+0x5e>
  36c916:	6808      	ldr	r0, [r1, #0]
  36c918:	e7f2      	b.n	36c900 <_ZNK19CharacterSFXManager13randomExcludeERii+0x34>
  36c91a:	f712 ec56 	blx	27f1c8 <_stack+0x1ff1c8>
  36c91e:	1c29      	adds	r1, r5, #0
  36c920:	f712 ea06 	blx	27ed30 <_stack+0x1fed30>
  36c924:	1c48      	adds	r0, r1, #1
  36c926:	6020      	str	r0, [r4, #0]
  36c928:	e7ea      	b.n	36c900 <_ZNK19CharacterSFXManager13randomExcludeERii+0x34>
  36c92a:	2300      	movs	r3, #0
  36c92c:	600b      	str	r3, [r1, #0]
  36c92e:	2000      	movs	r0, #0
  36c930:	e7e6      	b.n	36c900 <_ZNK19CharacterSFXManager13randomExcludeERii+0x34>
  36c932:	f712 ec4a 	blx	27f1c8 <_stack+0x1ff1c8>
  36c936:	1c29      	adds	r1, r5, #0
  36c938:	f712 e9fa 	blx	27ed30 <_stack+0x1fed30>
  36c93c:	1c08      	adds	r0, r1, #0
  36c93e:	6021      	str	r1, [r4, #0]
  36c940:	e7de      	b.n	36c900 <_ZNK19CharacterSFXManager13randomExcludeERii+0x34>
