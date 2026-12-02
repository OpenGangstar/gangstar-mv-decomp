/* _ZN4Data12PlayerSwitch8finalizeEv
 * Data::PlayerSwitch::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46758
 * Address: 0x002ebfe5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::PlayerSwitch
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46758
 * Status: analysis listing
 */

002ebfe4 <_ZN4Data12PlayerSwitch8finalizeEv>:
  2ebfe4:	b510      	push	{r4, lr}
  2ebfe6:	1c04      	adds	r4, r0, #0
  2ebfe8:	68c0      	ldr	r0, [r0, #12]
  2ebfea:	2800      	cmp	r0, #0
  2ebfec:	d004      	beq.n	2ebff8 <_ZN4Data12PlayerSwitch8finalizeEv+0x14>
  2ebfee:	f795 fa13 	bl	281418 <_ZdaPv>
  2ebff2:	2300      	movs	r3, #0
  2ebff4:	60e3      	str	r3, [r4, #12]
  2ebff6:	60a3      	str	r3, [r4, #8]
  2ebff8:	bd10      	pop	{r4, pc}
