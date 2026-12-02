/* _ZN4Data12ObjectMoveTo8finalizeEv
 * Data::ObjectMoveTo::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71993
 * Address: 0x002ebe5d  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectMoveTo
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71993
 * Status: analysis listing
 */

002ebe5c <_ZN4Data12ObjectMoveTo8finalizeEv>:
  2ebe5c:	b510      	push	{r4, lr}
  2ebe5e:	1c04      	adds	r4, r0, #0
  2ebe60:	68c0      	ldr	r0, [r0, #12]
  2ebe62:	2800      	cmp	r0, #0
  2ebe64:	d004      	beq.n	2ebe70 <_ZN4Data12ObjectMoveTo8finalizeEv+0x14>
  2ebe66:	f795 fad7 	bl	281418 <_ZdaPv>
  2ebe6a:	2300      	movs	r3, #0
  2ebe6c:	60e3      	str	r3, [r4, #12]
  2ebe6e:	60a3      	str	r3, [r4, #8]
  2ebe70:	6960      	ldr	r0, [r4, #20]
  2ebe72:	2800      	cmp	r0, #0
  2ebe74:	d004      	beq.n	2ebe80 <_ZN4Data12ObjectMoveTo8finalizeEv+0x24>
  2ebe76:	f795 facf 	bl	281418 <_ZdaPv>
  2ebe7a:	2300      	movs	r3, #0
  2ebe7c:	6163      	str	r3, [r4, #20]
  2ebe7e:	6123      	str	r3, [r4, #16]
  2ebe80:	bd10      	pop	{r4, pc}
