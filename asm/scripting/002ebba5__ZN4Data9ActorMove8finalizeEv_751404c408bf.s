/* _ZN4Data9ActorMove8finalizeEv
 * Data::ActorMove::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54496
 * Address: 0x002ebba5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorMove
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54496
 * Status: analysis listing
 */

002ebba4 <_ZN4Data9ActorMove8finalizeEv>:
  2ebba4:	b510      	push	{r4, lr}
  2ebba6:	1c04      	adds	r4, r0, #0
  2ebba8:	6940      	ldr	r0, [r0, #20]
  2ebbaa:	2800      	cmp	r0, #0
  2ebbac:	d004      	beq.n	2ebbb8 <_ZN4Data9ActorMove8finalizeEv+0x14>
  2ebbae:	f795 fc33 	bl	281418 <_ZdaPv>
  2ebbb2:	2300      	movs	r3, #0
  2ebbb4:	6163      	str	r3, [r4, #20]
  2ebbb6:	6123      	str	r3, [r4, #16]
  2ebbb8:	bd10      	pop	{r4, pc}
