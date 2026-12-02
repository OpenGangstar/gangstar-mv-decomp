/* _ZN4Data17ObjectSetProperty8finalizeEv
 * Data::ObjectSetProperty::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46012
 * Address: 0x002ebeb5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectSetProperty
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46012
 * Status: analysis listing
 */

002ebeb4 <_ZN4Data17ObjectSetProperty8finalizeEv>:
  2ebeb4:	b510      	push	{r4, lr}
  2ebeb6:	1c04      	adds	r4, r0, #0
  2ebeb8:	6900      	ldr	r0, [r0, #16]
  2ebeba:	2800      	cmp	r0, #0
  2ebebc:	d004      	beq.n	2ebec8 <_ZN4Data17ObjectSetProperty8finalizeEv+0x14>
  2ebebe:	f795 faab 	bl	281418 <_ZdaPv>
  2ebec2:	2300      	movs	r3, #0
  2ebec4:	6123      	str	r3, [r4, #16]
  2ebec6:	60e3      	str	r3, [r4, #12]
  2ebec8:	bd10      	pop	{r4, pc}
