/* _ZN4Data26ObjectSetRandomDestination8finalizeEv
 * Data::ObjectSetRandomDestination::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61696
 * Address: 0x002ebee5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectSetRandomDestination
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61696
 * Status: analysis listing
 */

002ebee4 <_ZN4Data26ObjectSetRandomDestination8finalizeEv>:
  2ebee4:	b510      	push	{r4, lr}
  2ebee6:	1c04      	adds	r4, r0, #0
  2ebee8:	68c0      	ldr	r0, [r0, #12]
  2ebeea:	2800      	cmp	r0, #0
  2ebeec:	d004      	beq.n	2ebef8 <_ZN4Data26ObjectSetRandomDestination8finalizeEv+0x14>
  2ebeee:	f795 fa93 	bl	281418 <_ZdaPv>
  2ebef2:	2300      	movs	r3, #0
  2ebef4:	60e3      	str	r3, [r4, #12]
  2ebef6:	60a3      	str	r3, [r4, #8]
  2ebef8:	bd10      	pop	{r4, pc}
