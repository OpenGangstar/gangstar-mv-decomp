/* _ZN4Data12ObjectEnable8finalizeEv
 * Data::ObjectEnable::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47187
 * Address: 0x002ebe35  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectEnable
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47187
 * Status: analysis listing
 */

002ebe34 <_ZN4Data12ObjectEnable8finalizeEv>:
  2ebe34:	b510      	push	{r4, lr}
  2ebe36:	1c04      	adds	r4, r0, #0
  2ebe38:	68c0      	ldr	r0, [r0, #12]
  2ebe3a:	2800      	cmp	r0, #0
  2ebe3c:	d004      	beq.n	2ebe48 <_ZN4Data12ObjectEnable8finalizeEv+0x14>
  2ebe3e:	f795 faeb 	bl	281418 <_ZdaPv>
  2ebe42:	2300      	movs	r3, #0
  2ebe44:	60e3      	str	r3, [r4, #12]
  2ebe46:	60a3      	str	r3, [r4, #8]
  2ebe48:	6960      	ldr	r0, [r4, #20]
  2ebe4a:	2800      	cmp	r0, #0
  2ebe4c:	d004      	beq.n	2ebe58 <_ZN4Data12ObjectEnable8finalizeEv+0x24>
  2ebe4e:	f795 fae3 	bl	281418 <_ZdaPv>
  2ebe52:	2300      	movs	r3, #0
  2ebe54:	6163      	str	r3, [r4, #20]
  2ebe56:	6123      	str	r3, [r4, #16]
  2ebe58:	bd10      	pop	{r4, pc}
