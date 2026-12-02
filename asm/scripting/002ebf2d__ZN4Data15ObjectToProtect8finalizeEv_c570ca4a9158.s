/* _ZN4Data15ObjectToProtect8finalizeEv
 * Data::ObjectToProtect::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56205
 * Address: 0x002ebf2d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectToProtect
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56205
 * Status: analysis listing
 */

002ebf2c <_ZN4Data15ObjectToProtect8finalizeEv>:
  2ebf2c:	b510      	push	{r4, lr}
  2ebf2e:	1c04      	adds	r4, r0, #0
  2ebf30:	6900      	ldr	r0, [r0, #16]
  2ebf32:	2800      	cmp	r0, #0
  2ebf34:	d004      	beq.n	2ebf40 <_ZN4Data15ObjectToProtect8finalizeEv+0x14>
  2ebf36:	f795 fa6f 	bl	281418 <_ZdaPv>
  2ebf3a:	2300      	movs	r3, #0
  2ebf3c:	6123      	str	r3, [r4, #16]
  2ebf3e:	60e3      	str	r3, [r4, #12]
  2ebf40:	bd10      	pop	{r4, pc}
