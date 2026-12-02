/* _ZN4Data17ObjectSetBehavior8finalizeEv
 * Data::ObjectSetBehavior::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61481
 * Address: 0x002ebe9d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectSetBehavior
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61481
 * Status: analysis listing
 */

002ebe9c <_ZN4Data17ObjectSetBehavior8finalizeEv>:
  2ebe9c:	b510      	push	{r4, lr}
  2ebe9e:	1c04      	adds	r4, r0, #0
  2ebea0:	6900      	ldr	r0, [r0, #16]
  2ebea2:	2800      	cmp	r0, #0
  2ebea4:	d004      	beq.n	2ebeb0 <_ZN4Data17ObjectSetBehavior8finalizeEv+0x14>
  2ebea6:	f795 fab7 	bl	281418 <_ZdaPv>
  2ebeaa:	2300      	movs	r3, #0
  2ebeac:	6123      	str	r3, [r4, #16]
  2ebeae:	60e3      	str	r3, [r4, #12]
  2ebeb0:	bd10      	pop	{r4, pc}
