/* _ZN11MenuManager7setTextENS_5eTextEiPi
 * MenuManager::setText(MenuManager::eText, int, int*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67004
 * Address: 0x00355275  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67004
 * Status: analysis listing
 */

00355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>:
  355274:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  355276:	1c06      	adds	r6, r0, #0
  355278:	1c0c      	adds	r4, r1, #0
  35527a:	1c15      	adds	r5, r2, #0
  35527c:	1c1f      	adds	r7, r3, #0
  35527e:	2916      	cmp	r1, #22
  355280:	d903      	bls.n	35528a <_ZN11MenuManager7setTextENS_5eTextEiPi+0x16>
  355282:	3501      	adds	r5, #1
  355284:	d01c      	beq.n	3552c0 <_ZN11MenuManager7setTextENS_5eTextEiPi+0x4c>
  355286:	2000      	movs	r0, #0
  355288:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  35528a:	f7ff fb89 	bl	3549a0 <_ZNK11MenuManager9getTextIdENS_5eTextE>
  35528e:	42a8      	cmp	r0, r5
  355290:	d0f7      	beq.n	355282 <_ZN11MenuManager7setTextENS_5eTextEiPi+0xe>
  355292:	2200      	movs	r2, #0
  355294:	1c6b      	adds	r3, r5, #1
  355296:	d007      	beq.n	3552a8 <_ZN11MenuManager7setTextENS_5eTextEiPi+0x34>
  355298:	f72d f8b6 	bl	282408 <_ZN11Application11GetInstanceEv>
  35529c:	4b0c      	ldr	r3, [pc, #48]	(3552d0 <_ZN11MenuManager7setTextENS_5eTextEiPi+0x5c>)
  35529e:	1c29      	adds	r1, r5, #0
  3552a0:	58c0      	ldr	r0, [r0, r3]
  3552a2:	f011 fb65 	bl	366970 <_ZNK13StringManager9getStringEi>
  3552a6:	1c02      	adds	r2, r0, #0
  3552a8:	1c30      	adds	r0, r6, #0
  3552aa:	1c21      	adds	r1, r4, #0
  3552ac:	1c3b      	adds	r3, r7, #0
  3552ae:	f7ff fdab 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  3552b2:	2800      	cmp	r0, #0
  3552b4:	d0e7      	beq.n	355286 <_ZN11MenuManager7setTextENS_5eTextEiPi+0x12>
  3552b6:	3430      	adds	r4, #48
  3552b8:	00a4      	lsls	r4, r4, #2
  3552ba:	51a5      	str	r5, [r4, r6]
  3552bc:	2001      	movs	r0, #1
  3552be:	e7e3      	b.n	355288 <_ZN11MenuManager7setTextENS_5eTextEiPi+0x14>
  3552c0:	1c30      	adds	r0, r6, #0
  3552c2:	1c21      	adds	r1, r4, #0
  3552c4:	2200      	movs	r2, #0
  3552c6:	1c3b      	adds	r3, r7, #0
  3552c8:	f7ff fd9e 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  3552cc:	2001      	movs	r0, #1
  3552ce:	e7db      	b.n	355288 <_ZN11MenuManager7setTextENS_5eTextEiPi+0x14>
  3552d0:	000179e0 	.word	0x000179e0
