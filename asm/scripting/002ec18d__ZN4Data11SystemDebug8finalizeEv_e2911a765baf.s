/* _ZN4Data11SystemDebug8finalizeEv
 * Data::SystemDebug::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69229
 * Address: 0x002ec18d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::SystemDebug
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69229
 * Status: analysis listing
 */

002ec18c <_ZN4Data11SystemDebug8finalizeEv>:
  2ec18c:	b510      	push	{r4, lr}
  2ec18e:	1c04      	adds	r4, r0, #0
  2ec190:	68c0      	ldr	r0, [r0, #12]
  2ec192:	2800      	cmp	r0, #0
  2ec194:	d004      	beq.n	2ec1a0 <_ZN4Data11SystemDebug8finalizeEv+0x14>
  2ec196:	f795 f93f 	bl	281418 <_ZdaPv>
  2ec19a:	2300      	movs	r3, #0
  2ec19c:	60e3      	str	r3, [r4, #12]
  2ec19e:	60a3      	str	r3, [r4, #8]
  2ec1a0:	bd10      	pop	{r4, pc}
