/* _ZN4Data13ObjectSetPath8finalizeEv
 * Data::ObjectSetPath::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53991
 * Address: 0x002ebf8d  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectSetPath
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53991
 * Status: analysis listing
 */

002ebf8c <_ZN4Data13ObjectSetPath8finalizeEv>:
  2ebf8c:	b510      	push	{r4, lr}
  2ebf8e:	1c04      	adds	r4, r0, #0
  2ebf90:	6900      	ldr	r0, [r0, #16]
  2ebf92:	2800      	cmp	r0, #0
  2ebf94:	d004      	beq.n	2ebfa0 <_ZN4Data13ObjectSetPath8finalizeEv+0x14>
  2ebf96:	f795 fa3f 	bl	281418 <_ZdaPv>
  2ebf9a:	2300      	movs	r3, #0
  2ebf9c:	6123      	str	r3, [r4, #16]
  2ebf9e:	60e3      	str	r3, [r4, #12]
  2ebfa0:	69a0      	ldr	r0, [r4, #24]
  2ebfa2:	2800      	cmp	r0, #0
  2ebfa4:	d004      	beq.n	2ebfb0 <_ZN4Data13ObjectSetPath8finalizeEv+0x24>
  2ebfa6:	f795 fa37 	bl	281418 <_ZdaPv>
  2ebfaa:	2300      	movs	r3, #0
  2ebfac:	61a3      	str	r3, [r4, #24]
  2ebfae:	6163      	str	r3, [r4, #20]
  2ebfb0:	bd10      	pop	{r4, pc}
