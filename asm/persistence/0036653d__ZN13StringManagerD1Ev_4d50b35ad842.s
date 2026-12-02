/* _ZN13StringManagerD1Ev
 * StringManager::~StringManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56900
 * Address: 0x0036653d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: StringManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56900
 * Status: analysis listing
 */

0036653c <_ZN13StringManagerD1Ev>:
  36653c:	b570      	push	{r4, r5, r6, lr}
  36653e:	4b08      	ldr	r3, [pc, #32]	(366560 <_ZN13StringManagerD1Ev+0x24>)
  366540:	4a08      	ldr	r2, [pc, #32]	(366564 <_ZN13StringManagerD1Ev+0x28>)
  366542:	1c05      	adds	r5, r0, #0
  366544:	447b      	add	r3, pc
  366546:	589a      	ldr	r2, [r3, r2]
  366548:	2400      	movs	r4, #0
  36654a:	3208      	adds	r2, #8
  36654c:	6002      	str	r2, [r0, #0]
  36654e:	1c21      	adds	r1, r4, #0
  366550:	1c28      	adds	r0, r5, #0
  366552:	3401      	adds	r4, #1
  366554:	f7ff ffe0 	bl	366518 <_ZN13StringManager10unloadPackEj>
  366558:	2c08      	cmp	r4, #8
  36655a:	d1f8      	bne.n	36654e <_ZN13StringManagerD1Ev+0x12>
  36655c:	1c28      	adds	r0, r5, #0
  36655e:	bd70      	pop	{r4, r5, r6, pc}
  366560:	0030d640 	.word	0x0030d640
  366564:	00000864 	.word	0x00000864
