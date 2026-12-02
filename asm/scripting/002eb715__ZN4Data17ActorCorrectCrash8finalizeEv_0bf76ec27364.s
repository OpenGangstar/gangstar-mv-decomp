/* _ZN4Data17ActorCorrectCrash8finalizeEv
 * Data::ActorCorrectCrash::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53961
 * Address: 0x002eb715  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorCorrectCrash
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53961
 * Status: analysis listing
 */

002eb714 <_ZN4Data17ActorCorrectCrash8finalizeEv>:
  2eb714:	b510      	push	{r4, lr}
  2eb716:	1c04      	adds	r4, r0, #0
  2eb718:	68c0      	ldr	r0, [r0, #12]
  2eb71a:	2800      	cmp	r0, #0
  2eb71c:	d004      	beq.n	2eb728 <_ZN4Data17ActorCorrectCrash8finalizeEv+0x14>
  2eb71e:	f795 fe7b 	bl	281418 <_ZdaPv>
  2eb722:	2300      	movs	r3, #0
  2eb724:	60e3      	str	r3, [r4, #12]
  2eb726:	60a3      	str	r3, [r4, #8]
  2eb728:	bd10      	pop	{r4, pc}
