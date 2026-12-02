/* _ZN4Data32PlayerWaitForTargetInSniperSight8finalizeEv
 * Data::PlayerWaitForTargetInSniperSight::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51868
 * Address: 0x002ebffd  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::PlayerWaitForTargetInSniperSight
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51868
 * Status: analysis listing
 */

002ebffc <_ZN4Data32PlayerWaitForTargetInSniperSight8finalizeEv>:
  2ebffc:	b510      	push	{r4, lr}
  2ebffe:	1c04      	adds	r4, r0, #0
  2ec000:	68c0      	ldr	r0, [r0, #12]
  2ec002:	2800      	cmp	r0, #0
  2ec004:	d004      	beq.n	2ec010 <_ZN4Data32PlayerWaitForTargetInSniperSight8finalizeEv+0x14>
  2ec006:	f795 fa07 	bl	281418 <_ZdaPv>
  2ec00a:	2300      	movs	r3, #0
  2ec00c:	60e3      	str	r3, [r4, #12]
  2ec00e:	60a3      	str	r3, [r4, #8]
  2ec010:	bd10      	pop	{r4, pc}
