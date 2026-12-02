/* _ZN4Data9ItemPlace8finalizeEv
 * Data::ItemPlace::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51755
 * Address: 0x002ebe05  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ItemPlace
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51755
 * Status: analysis listing
 */

002ebe04 <_ZN4Data9ItemPlace8finalizeEv>:
  2ebe04:	b510      	push	{r4, lr}
  2ebe06:	1c04      	adds	r4, r0, #0
  2ebe08:	6900      	ldr	r0, [r0, #16]
  2ebe0a:	2800      	cmp	r0, #0
  2ebe0c:	d004      	beq.n	2ebe18 <_ZN4Data9ItemPlace8finalizeEv+0x14>
  2ebe0e:	f795 fb03 	bl	281418 <_ZdaPv>
  2ebe12:	2300      	movs	r3, #0
  2ebe14:	6123      	str	r3, [r4, #16]
  2ebe16:	60e3      	str	r3, [r4, #12]
  2ebe18:	bd10      	pop	{r4, pc}
