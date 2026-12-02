/* _ZN4Data13ObjectRelease8finalizeEv
 * Data::ObjectRelease::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53443
 * Address: 0x002ebe85  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectRelease
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53443
 * Status: analysis listing
 */

002ebe84 <_ZN4Data13ObjectRelease8finalizeEv>:
  2ebe84:	b510      	push	{r4, lr}
  2ebe86:	1c04      	adds	r4, r0, #0
  2ebe88:	68c0      	ldr	r0, [r0, #12]
  2ebe8a:	2800      	cmp	r0, #0
  2ebe8c:	d004      	beq.n	2ebe98 <_ZN4Data13ObjectRelease8finalizeEv+0x14>
  2ebe8e:	f795 fac3 	bl	281418 <_ZdaPv>
  2ebe92:	2300      	movs	r3, #0
  2ebe94:	60e3      	str	r3, [r4, #12]
  2ebe96:	60a3      	str	r3, [r4, #8]
  2ebe98:	bd10      	pop	{r4, pc}
