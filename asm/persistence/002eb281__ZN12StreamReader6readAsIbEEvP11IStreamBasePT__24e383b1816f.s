/* _ZN12StreamReader6readAsIbEEvP11IStreamBasePT_
 * void StreamReader::readAs<bool>(IStreamBase*, bool*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46361
 * Address: 0x002eb281  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StreamReader; source-marker subsystem differs:scripting
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46361
 * Status: analysis listing
 */

002eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>:
  2eb280:	b510      	push	{r4, lr}
  2eb282:	6803      	ldr	r3, [r0, #0]
  2eb284:	695c      	ldr	r4, [r3, #20]
  2eb286:	2201      	movs	r2, #1
  2eb288:	2300      	movs	r3, #0
  2eb28a:	47a0      	blx	r4
  2eb28c:	bd10      	pop	{r4, pc}
