/* _ZN4Data13ObjectPlayVFX8finalizeEv
 * Data::ObjectPlayVFX::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71982
 * Address: 0x002ebfcd  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectPlayVFX
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71982
 * Status: analysis listing
 */

002ebfcc <_ZN4Data13ObjectPlayVFX8finalizeEv>:
  2ebfcc:	b510      	push	{r4, lr}
  2ebfce:	1c04      	adds	r4, r0, #0
  2ebfd0:	6900      	ldr	r0, [r0, #16]
  2ebfd2:	2800      	cmp	r0, #0
  2ebfd4:	d004      	beq.n	2ebfe0 <_ZN4Data13ObjectPlayVFX8finalizeEv+0x14>
  2ebfd6:	f795 fa1f 	bl	281418 <_ZdaPv>
  2ebfda:	2300      	movs	r3, #0
  2ebfdc:	6123      	str	r3, [r4, #16]
  2ebfde:	60e3      	str	r3, [r4, #12]
  2ebfe0:	bd10      	pop	{r4, pc}
