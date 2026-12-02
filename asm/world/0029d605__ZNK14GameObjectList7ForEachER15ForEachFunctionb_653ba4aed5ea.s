/* _ZNK14GameObjectList7ForEachER15ForEachFunctionb
 * GameObjectList::ForEach(ForEachFunction&, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70879
 * Address: 0x0029d605  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: GameObjectList.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70879
 * Status: analysis listing
 */

0029d604 <_ZNK14GameObjectList7ForEachER15ForEachFunctionb>:
  29d604:	b570      	push	{r4, r5, r6, lr}
  29d606:	1c0d      	adds	r5, r1, #0
  29d608:	f7ff ff60 	bl	29d4cc <_ZNK14GameObjectList8GetFirstEv>
  29d60c:	1e04      	subs	r4, r0, #0
  29d60e:	d008      	beq.n	29d622 <_ZNK14GameObjectList7ForEachER15ForEachFunctionb+0x1e>
  29d610:	682b      	ldr	r3, [r5, #0]
  29d612:	1c21      	adds	r1, r4, #0
  29d614:	1c28      	adds	r0, r5, #0
  29d616:	681b      	ldr	r3, [r3, #0]
  29d618:	2200      	movs	r2, #0
  29d61a:	4798      	blx	r3
  29d61c:	68e4      	ldr	r4, [r4, #12]
  29d61e:	2c00      	cmp	r4, #0
  29d620:	d1f6      	bne.n	29d610 <_ZNK14GameObjectList7ForEachER15ForEachFunctionb+0xc>
  29d622:	bd70      	pop	{r4, r5, r6, pc}
