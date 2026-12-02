/* _ZN4Data15ActorStartBurst8finalizeEv
 * Data::ActorStartBurst::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54899
 * Address: 0x002eba85  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStartBurst
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54899
 * Status: analysis listing
 */

002eba84 <_ZN4Data15ActorStartBurst8finalizeEv>:
  2eba84:	b510      	push	{r4, lr}
  2eba86:	1c04      	adds	r4, r0, #0
  2eba88:	68c0      	ldr	r0, [r0, #12]
  2eba8a:	2800      	cmp	r0, #0
  2eba8c:	d004      	beq.n	2eba98 <_ZN4Data15ActorStartBurst8finalizeEv+0x14>
  2eba8e:	f795 fcc3 	bl	281418 <_ZdaPv>
  2eba92:	2300      	movs	r3, #0
  2eba94:	60e3      	str	r3, [r4, #12]
  2eba96:	60a3      	str	r3, [r4, #8]
  2eba98:	bd10      	pop	{r4, pc}
