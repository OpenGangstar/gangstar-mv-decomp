/* _ZTv0_n12_N18BulletTraceManagerD1Ev
 * virtual thunk to BulletTraceManager::~BulletTraceManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72103
 * Address: 0x0030be11  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:BulletTraceManager
 * Source file candidate: BulletTraceManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72103
 * Status: analysis listing
 */

0030be10 <_ZTv0_n12_N18BulletTraceManagerD1Ev>:
  30be10:	b510      	push	{r4, lr}
  30be12:	6803      	ldr	r3, [r0, #0]
  30be14:	3b0c      	subs	r3, #12
  30be16:	681b      	ldr	r3, [r3, #0]
  30be18:	18c0      	adds	r0, r0, r3
  30be1a:	f7ff fb53 	bl	30b4c4 <_ZN18BulletTraceManagerD1Ev>
  30be1e:	bd10      	pop	{r4, pc}
