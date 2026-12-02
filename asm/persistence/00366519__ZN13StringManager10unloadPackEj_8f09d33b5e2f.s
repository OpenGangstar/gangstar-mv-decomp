/* _ZN13StringManager10unloadPackEj
 * StringManager::unloadPack(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56326
 * Address: 0x00366519  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: StringManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56326
 * Status: analysis listing
 */

00366518 <_ZN13StringManager10unloadPackEj>:
  366518:	b570      	push	{r4, r5, r6, lr}
  36651a:	1c05      	adds	r5, r0, #0
  36651c:	1c0e      	adds	r6, r1, #0
  36651e:	f7ff fc87 	bl	365e30 <_ZNK13StringManager12isPackLoadedEj>
  366522:	2800      	cmp	r0, #0
  366524:	d008      	beq.n	366538 <_ZN13StringManager10unloadPackEj+0x20>
  366526:	2400      	movs	r4, #0
  366528:	1c22      	adds	r2, r4, #0
  36652a:	1c28      	adds	r0, r5, #0
  36652c:	1c31      	adds	r1, r6, #0
  36652e:	3401      	adds	r4, #1
  366530:	f7ff ffb2 	bl	366498 <_ZN13StringManager15unloadPackSheetEjj>
  366534:	2c0d      	cmp	r4, #13
  366536:	d1f7      	bne.n	366528 <_ZN13StringManager10unloadPackEj+0x10>
  366538:	bd70      	pop	{r4, r5, r6, pc}
