/* _ZN4Data11ActorGetOut8finalizeEv
 * Data::ActorGetOut::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54102
 * Address: 0x002eb65d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorGetOut
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54102
 * Status: analysis listing
 */

002eb65c <_ZN4Data11ActorGetOut8finalizeEv>:
  2eb65c:	b510      	push	{r4, lr}
  2eb65e:	1c04      	adds	r4, r0, #0
  2eb660:	6900      	ldr	r0, [r0, #16]
  2eb662:	2800      	cmp	r0, #0
  2eb664:	d004      	beq.n	2eb670 <_ZN4Data11ActorGetOut8finalizeEv+0x14>
  2eb666:	f795 fed7 	bl	281418 <_ZdaPv>
  2eb66a:	2300      	movs	r3, #0
  2eb66c:	6123      	str	r3, [r4, #16]
  2eb66e:	60e3      	str	r3, [r4, #12]
  2eb670:	bd10      	pop	{r4, pc}
