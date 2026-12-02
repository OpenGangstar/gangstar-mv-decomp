/* _ZNK12EventManager10raiseAsyncEPK6IEvent
 * EventManager::raiseAsync(IEvent const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56730
 * Address: 0x00370929  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: EventManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56730
 * Status: analysis listing
 */

00370928 <_ZNK12EventManager10raiseAsyncEPK6IEvent>:
  370928:	b570      	push	{r4, r5, r6, lr}
  37092a:	1c04      	adds	r4, r0, #0
  37092c:	200c      	movs	r0, #12
  37092e:	1c0d      	adds	r5, r1, #0
  370930:	f710 feba 	bl	2816a8 <_Z11CustomAllocj>
  370934:	6085      	str	r5, [r0, #8]
  370936:	6a23      	ldr	r3, [r4, #32]
  370938:	1c22      	adds	r2, r4, #0
  37093a:	321c      	adds	r2, #28
  37093c:	6002      	str	r2, [r0, #0]
  37093e:	6043      	str	r3, [r0, #4]
  370940:	6018      	str	r0, [r3, #0]
  370942:	6220      	str	r0, [r4, #32]
  370944:	bd70      	pop	{r4, r5, r6, pc}
