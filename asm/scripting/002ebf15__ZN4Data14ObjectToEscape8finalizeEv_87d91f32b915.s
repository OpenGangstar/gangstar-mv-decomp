/* _ZN4Data14ObjectToEscape8finalizeEv
 * Data::ObjectToEscape::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 45985
 * Address: 0x002ebf15  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectToEscape
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 45985
 * Status: analysis listing
 */

002ebf14 <_ZN4Data14ObjectToEscape8finalizeEv>:
  2ebf14:	b510      	push	{r4, lr}
  2ebf16:	1c04      	adds	r4, r0, #0
  2ebf18:	6940      	ldr	r0, [r0, #20]
  2ebf1a:	2800      	cmp	r0, #0
  2ebf1c:	d004      	beq.n	2ebf28 <_ZN4Data14ObjectToEscape8finalizeEv+0x14>
  2ebf1e:	f795 fa7b 	bl	281418 <_ZdaPv>
  2ebf22:	2300      	movs	r3, #0
  2ebf24:	6163      	str	r3, [r4, #20]
  2ebf26:	6123      	str	r3, [r4, #16]
  2ebf28:	bd10      	pop	{r4, pc}
