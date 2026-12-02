/* _ZN12StreamReader6readAsIjEEvP11IStreamBasePT_
 * void StreamReader::readAs<unsigned int>(IStreamBase*, unsigned int*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59565
 * Address: 0x002c9071  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StreamReader; source-marker subsystem differs:ai
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59565
 * Status: analysis listing
 */

002c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>:
  2c9070:	b510      	push	{r4, lr}
  2c9072:	6803      	ldr	r3, [r0, #0]
  2c9074:	695c      	ldr	r4, [r3, #20]
  2c9076:	2204      	movs	r2, #4
  2c9078:	2300      	movs	r3, #0
  2c907a:	47a0      	blx	r4
  2c907c:	bd10      	pop	{r4, pc}
