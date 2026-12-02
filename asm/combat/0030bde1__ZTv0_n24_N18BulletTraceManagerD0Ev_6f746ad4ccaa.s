/* _ZTv0_n24_N18BulletTraceManagerD0Ev
 * virtual thunk to BulletTraceManager::~BulletTraceManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64293
 * Address: 0x0030bde1  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:BulletTraceManager
 * Source file candidate: BulletTraceManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64293
 * Status: analysis listing
 */

0030bde0 <_ZTv0_n24_N18BulletTraceManagerD0Ev>:
  30bde0:	b510      	push	{r4, lr}
  30bde2:	6803      	ldr	r3, [r0, #0]
  30bde4:	3b18      	subs	r3, #24
  30bde6:	681b      	ldr	r3, [r3, #0]
  30bde8:	18c0      	adds	r0, r0, r3
  30bdea:	f7ff fbd3 	bl	30b594 <_ZN18BulletTraceManagerD0Ev>
  30bdee:	bd10      	pop	{r4, pc}
