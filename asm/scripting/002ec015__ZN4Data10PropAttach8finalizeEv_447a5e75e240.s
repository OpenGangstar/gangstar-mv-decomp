/* _ZN4Data10PropAttach8finalizeEv
 * Data::PropAttach::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71719
 * Address: 0x002ec015  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::PropAttach
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71719
 * Status: analysis listing
 */

002ec014 <_ZN4Data10PropAttach8finalizeEv>:
  2ec014:	b510      	push	{r4, lr}
  2ec016:	1c04      	adds	r4, r0, #0
  2ec018:	6900      	ldr	r0, [r0, #16]
  2ec01a:	2800      	cmp	r0, #0
  2ec01c:	d004      	beq.n	2ec028 <_ZN4Data10PropAttach8finalizeEv+0x14>
  2ec01e:	f795 f9fb 	bl	281418 <_ZdaPv>
  2ec022:	2300      	movs	r3, #0
  2ec024:	6123      	str	r3, [r4, #16]
  2ec026:	60e3      	str	r3, [r4, #12]
  2ec028:	bd10      	pop	{r4, pc}
