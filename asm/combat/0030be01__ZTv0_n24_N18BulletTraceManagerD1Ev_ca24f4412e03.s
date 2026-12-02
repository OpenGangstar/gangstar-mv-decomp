/* _ZTv0_n24_N18BulletTraceManagerD1Ev
 * virtual thunk to BulletTraceManager::~BulletTraceManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59442
 * Address: 0x0030be01  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:BulletTraceManager
 * Source file candidate: BulletTraceManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59442
 * Status: analysis listing
 */

0030be00 <_ZTv0_n24_N18BulletTraceManagerD1Ev>:
  30be00:	b510      	push	{r4, lr}
  30be02:	6803      	ldr	r3, [r0, #0]
  30be04:	3b18      	subs	r3, #24
  30be06:	681b      	ldr	r3, [r3, #0]
  30be08:	18c0      	adds	r0, r0, r3
  30be0a:	f7ff fb5b 	bl	30b4c4 <_ZN18BulletTraceManagerD1Ev>
  30be0e:	bd10      	pop	{r4, pc}
