/* _ZNK11MenuManager9getTextIdENS_5eTextE
 * MenuManager::getTextId(MenuManager::eText) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57450
 * Address: 0x003549a1  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57450
 * Status: analysis listing
 */

003549a0 <_ZNK11MenuManager9getTextIdENS_5eTextE>:
  3549a0:	2916      	cmp	r1, #22
  3549a2:	d803      	bhi.n	3549ac <_ZNK11MenuManager9getTextIdENS_5eTextE+0xc>
  3549a4:	3130      	adds	r1, #48
  3549a6:	0089      	lsls	r1, r1, #2
  3549a8:	5808      	ldr	r0, [r1, r0]
  3549aa:	4770      	bx	lr
  3549ac:	2001      	movs	r0, #1
  3549ae:	4240      	negs	r0, r0
  3549b0:	e7fb      	b.n	3549aa <_ZNK11MenuManager9getTextIdENS_5eTextE+0xa>
