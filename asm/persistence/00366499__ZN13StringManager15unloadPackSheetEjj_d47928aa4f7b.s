/* _ZN13StringManager15unloadPackSheetEjj
 * StringManager::unloadPackSheet(unsigned int, unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49750
 * Address: 0x00366499  Size: 0x80
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: StringManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49750
 * Status: analysis listing
 */

00366498 <_ZN13StringManager15unloadPackSheetEjj>:
  366498:	b5f0      	push	{r4, r5, r6, r7, lr}
  36649a:	4657      	mov	r7, sl
  36649c:	464e      	mov	r6, r9
  36649e:	4645      	mov	r5, r8
  3664a0:	b4e0      	push	{r5, r6, r7}
  3664a2:	4682      	mov	sl, r0
  3664a4:	1c0e      	adds	r6, r1, #0
  3664a6:	4690      	mov	r8, r2
  3664a8:	f7ff fcca 	bl	365e40 <_ZNK13StringManager17isPackSheetLoadedEjj>
  3664ac:	2800      	cmp	r0, #0
  3664ae:	d02e      	beq.n	36650e <_ZN13StringManager15unloadPackSheetEjj+0x76>
  3664b0:	0071      	lsls	r1, r6, #1
  3664b2:	198b      	adds	r3, r1, r6
  3664b4:	009b      	lsls	r3, r3, #2
  3664b6:	199b      	adds	r3, r3, r6
  3664b8:	4443      	add	r3, r8
  3664ba:	3302      	adds	r3, #2
  3664bc:	009b      	lsls	r3, r3, #2
  3664be:	4652      	mov	r2, sl
  3664c0:	589c      	ldr	r4, [r3, r2]
  3664c2:	4689      	mov	r9, r1
  3664c4:	6820      	ldr	r0, [r4, #0]
  3664c6:	2800      	cmp	r0, #0
  3664c8:	d012      	beq.n	3664f0 <_ZN13StringManager15unloadPackSheetEjj+0x58>
  3664ca:	1d25      	adds	r5, r4, #4
  3664cc:	2700      	movs	r7, #0
  3664ce:	f71a ffa3 	bl	281418 <_ZdaPv>
  3664d2:	6027      	str	r7, [r4, #0]
  3664d4:	6828      	ldr	r0, [r5, #0]
  3664d6:	1c2c      	adds	r4, r5, #0
  3664d8:	3504      	adds	r5, #4
  3664da:	2800      	cmp	r0, #0
  3664dc:	d1f7      	bne.n	3664ce <_ZN13StringManager15unloadPackSheetEjj+0x36>
  3664de:	4649      	mov	r1, r9
  3664e0:	198b      	adds	r3, r1, r6
  3664e2:	009b      	lsls	r3, r3, #2
  3664e4:	199b      	adds	r3, r3, r6
  3664e6:	4443      	add	r3, r8
  3664e8:	3302      	adds	r3, #2
  3664ea:	009b      	lsls	r3, r3, #2
  3664ec:	4652      	mov	r2, sl
  3664ee:	589c      	ldr	r4, [r3, r2]
  3664f0:	2c00      	cmp	r4, #0
  3664f2:	d002      	beq.n	3664fa <_ZN13StringManager15unloadPackSheetEjj+0x62>
  3664f4:	1c20      	adds	r0, r4, #0
  3664f6:	f71a ff8f 	bl	281418 <_ZdaPv>
  3664fa:	4649      	mov	r1, r9
  3664fc:	198b      	adds	r3, r1, r6
  3664fe:	009b      	lsls	r3, r3, #2
  366500:	199b      	adds	r3, r3, r6
  366502:	4443      	add	r3, r8
  366504:	3302      	adds	r3, #2
  366506:	009b      	lsls	r3, r3, #2
  366508:	2200      	movs	r2, #0
  36650a:	4651      	mov	r1, sl
  36650c:	505a      	str	r2, [r3, r1]
  36650e:	bc1c      	pop	{r2, r3, r4}
  366510:	4690      	mov	r8, r2
  366512:	4699      	mov	r9, r3
  366514:	46a2      	mov	sl, r4
  366516:	bdf0      	pop	{r4, r5, r6, r7, pc}
