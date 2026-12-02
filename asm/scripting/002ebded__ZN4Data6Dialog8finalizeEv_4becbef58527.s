/* _ZN4Data6Dialog8finalizeEv
 * Data::Dialog::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69211
 * Address: 0x002ebded  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::Dialog
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69211
 * Status: analysis listing
 */

002ebdec <_ZN4Data6Dialog8finalizeEv>:
  2ebdec:	b510      	push	{r4, lr}
  2ebdee:	1c04      	adds	r4, r0, #0
  2ebdf0:	6940      	ldr	r0, [r0, #20]
  2ebdf2:	2800      	cmp	r0, #0
  2ebdf4:	d004      	beq.n	2ebe00 <_ZN4Data6Dialog8finalizeEv+0x14>
  2ebdf6:	f795 fb0f 	bl	281418 <_ZdaPv>
  2ebdfa:	2300      	movs	r3, #0
  2ebdfc:	6163      	str	r3, [r4, #20]
  2ebdfe:	6123      	str	r3, [r4, #16]
  2ebe00:	bd10      	pop	{r4, pc}
