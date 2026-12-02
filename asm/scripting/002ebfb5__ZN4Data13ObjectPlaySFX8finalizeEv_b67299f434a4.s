/* _ZN4Data13ObjectPlaySFX8finalizeEv
 * Data::ObjectPlaySFX::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68797
 * Address: 0x002ebfb5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectPlaySFX
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68797
 * Status: analysis listing
 */

002ebfb4 <_ZN4Data13ObjectPlaySFX8finalizeEv>:
  2ebfb4:	b510      	push	{r4, lr}
  2ebfb6:	1c04      	adds	r4, r0, #0
  2ebfb8:	6900      	ldr	r0, [r0, #16]
  2ebfba:	2800      	cmp	r0, #0
  2ebfbc:	d004      	beq.n	2ebfc8 <_ZN4Data13ObjectPlaySFX8finalizeEv+0x14>
  2ebfbe:	f795 fa2b 	bl	281418 <_ZdaPv>
  2ebfc2:	2300      	movs	r3, #0
  2ebfc4:	6123      	str	r3, [r4, #16]
  2ebfc6:	60e3      	str	r3, [r4, #12]
  2ebfc8:	bd10      	pop	{r4, pc}
