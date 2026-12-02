/* _ZN4Data13ObjectDisable8finalizeEv
 * Data::ObjectDisable::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66442
 * Address: 0x002ebe1d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectDisable
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66442
 * Status: analysis listing
 */

002ebe1c <_ZN4Data13ObjectDisable8finalizeEv>:
  2ebe1c:	b510      	push	{r4, lr}
  2ebe1e:	1c04      	adds	r4, r0, #0
  2ebe20:	68c0      	ldr	r0, [r0, #12]
  2ebe22:	2800      	cmp	r0, #0
  2ebe24:	d004      	beq.n	2ebe30 <_ZN4Data13ObjectDisable8finalizeEv+0x14>
  2ebe26:	f795 faf7 	bl	281418 <_ZdaPv>
  2ebe2a:	2300      	movs	r3, #0
  2ebe2c:	60e3      	str	r3, [r4, #12]
  2ebe2e:	60a3      	str	r3, [r4, #8]
  2ebe30:	bd10      	pop	{r4, pc}
