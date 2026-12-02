/* _ZN12StreamReader6readAsIiEEvP11IStreamBasePT_
 * void StreamReader::readAs<int>(IStreamBase*, int*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70337
 * Address: 0x002c9061  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StreamReader; source-marker subsystem differs:ai
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70337
 * Status: analysis listing
 */

002c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>:
  2c9060:	b510      	push	{r4, lr}
  2c9062:	6803      	ldr	r3, [r0, #0]
  2c9064:	695c      	ldr	r4, [r3, #20]
  2c9066:	2204      	movs	r2, #4
  2c9068:	2300      	movs	r3, #0
  2c906a:	47a0      	blx	r4
  2c906c:	bd10      	pop	{r4, pc}
