/* _ZNK11MenuManager7getTextENS_5eTextE
 * MenuManager::getText(MenuManager::eText) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54626
 * Address: 0x003549b5  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54626
 * Status: analysis listing
 */

003549b4 <_ZNK11MenuManager7getTextENS_5eTextE>:
  3549b4:	1c03      	adds	r3, r0, #0
  3549b6:	2000      	movs	r0, #0
  3549b8:	2916      	cmp	r1, #22
  3549ba:	d803      	bhi.n	3549c4 <_ZNK11MenuManager7getTextENS_5eTextE+0x10>
  3549bc:	3146      	adds	r1, #70
  3549be:	0089      	lsls	r1, r1, #2
  3549c0:	185b      	adds	r3, r3, r1
  3549c2:	6858      	ldr	r0, [r3, #4]
  3549c4:	4770      	bx	lr
