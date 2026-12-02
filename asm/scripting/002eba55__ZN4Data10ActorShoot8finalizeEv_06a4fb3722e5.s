/* _ZN4Data10ActorShoot8finalizeEv
 * Data::ActorShoot::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48919
 * Address: 0x002eba55  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorShoot
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48919
 * Status: analysis listing
 */

002eba54 <_ZN4Data10ActorShoot8finalizeEv>:
  2eba54:	b510      	push	{r4, lr}
  2eba56:	1c04      	adds	r4, r0, #0
  2eba58:	68c0      	ldr	r0, [r0, #12]
  2eba5a:	2800      	cmp	r0, #0
  2eba5c:	d004      	beq.n	2eba68 <_ZN4Data10ActorShoot8finalizeEv+0x14>
  2eba5e:	f795 fcdb 	bl	281418 <_ZdaPv>
  2eba62:	2300      	movs	r3, #0
  2eba64:	60e3      	str	r3, [r4, #12]
  2eba66:	60a3      	str	r3, [r4, #8]
  2eba68:	bd10      	pop	{r4, pc}
