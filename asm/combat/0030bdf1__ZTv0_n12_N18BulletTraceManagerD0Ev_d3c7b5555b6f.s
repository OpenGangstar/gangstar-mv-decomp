/* _ZTv0_n12_N18BulletTraceManagerD0Ev
 * virtual thunk to BulletTraceManager::~BulletTraceManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63591
 * Address: 0x0030bdf1  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:BulletTraceManager
 * Source file candidate: BulletTraceManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63591
 * Status: analysis listing
 */

0030bdf0 <_ZTv0_n12_N18BulletTraceManagerD0Ev>:
  30bdf0:	b510      	push	{r4, lr}
  30bdf2:	6803      	ldr	r3, [r0, #0]
  30bdf4:	3b0c      	subs	r3, #12
  30bdf6:	681b      	ldr	r3, [r3, #0]
  30bdf8:	18c0      	adds	r0, r0, r3
  30bdfa:	f7ff fbcb 	bl	30b594 <_ZN18BulletTraceManagerD0Ev>
  30bdfe:	bd10      	pop	{r4, pc}
