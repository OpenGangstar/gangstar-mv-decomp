/* _ZN4Data13ActorShutdown8finalizeEv
 * Data::ActorShutdown::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71931
 * Address: 0x002eb885  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorShutdown
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71931
 * Status: analysis listing
 */

002eb884 <_ZN4Data13ActorShutdown8finalizeEv>:
  2eb884:	b510      	push	{r4, lr}
  2eb886:	1c04      	adds	r4, r0, #0
  2eb888:	68c0      	ldr	r0, [r0, #12]
  2eb88a:	2800      	cmp	r0, #0
  2eb88c:	d004      	beq.n	2eb898 <_ZN4Data13ActorShutdown8finalizeEv+0x14>
  2eb88e:	f795 fdc3 	bl	281418 <_ZdaPv>
  2eb892:	2300      	movs	r3, #0
  2eb894:	60e3      	str	r3, [r4, #12]
  2eb896:	60a3      	str	r3, [r4, #8]
  2eb898:	bd10      	pop	{r4, pc}
