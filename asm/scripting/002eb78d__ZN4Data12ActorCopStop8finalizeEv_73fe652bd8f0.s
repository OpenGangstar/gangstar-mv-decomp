/* _ZN4Data12ActorCopStop8finalizeEv
 * Data::ActorCopStop::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67682
 * Address: 0x002eb78d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorCopStop
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67682
 * Status: analysis listing
 */

002eb78c <_ZN4Data12ActorCopStop8finalizeEv>:
  2eb78c:	b510      	push	{r4, lr}
  2eb78e:	1c04      	adds	r4, r0, #0
  2eb790:	68c0      	ldr	r0, [r0, #12]
  2eb792:	2800      	cmp	r0, #0
  2eb794:	d004      	beq.n	2eb7a0 <_ZN4Data12ActorCopStop8finalizeEv+0x14>
  2eb796:	f795 fe3f 	bl	281418 <_ZdaPv>
  2eb79a:	2300      	movs	r3, #0
  2eb79c:	60e3      	str	r3, [r4, #12]
  2eb79e:	60a3      	str	r3, [r4, #8]
  2eb7a0:	bd10      	pop	{r4, pc}
