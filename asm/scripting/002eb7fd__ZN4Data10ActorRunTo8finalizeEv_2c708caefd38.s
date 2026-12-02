/* _ZN4Data10ActorRunTo8finalizeEv
 * Data::ActorRunTo::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52837
 * Address: 0x002eb7fd  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorRunTo
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52837
 * Status: analysis listing
 */

002eb7fc <_ZN4Data10ActorRunTo8finalizeEv>:
  2eb7fc:	b510      	push	{r4, lr}
  2eb7fe:	1c04      	adds	r4, r0, #0
  2eb800:	68c0      	ldr	r0, [r0, #12]
  2eb802:	2800      	cmp	r0, #0
  2eb804:	d004      	beq.n	2eb810 <_ZN4Data10ActorRunTo8finalizeEv+0x14>
  2eb806:	f795 fe07 	bl	281418 <_ZdaPv>
  2eb80a:	2300      	movs	r3, #0
  2eb80c:	60e3      	str	r3, [r4, #12]
  2eb80e:	60a3      	str	r3, [r4, #8]
  2eb810:	6960      	ldr	r0, [r4, #20]
  2eb812:	2800      	cmp	r0, #0
  2eb814:	d004      	beq.n	2eb820 <_ZN4Data10ActorRunTo8finalizeEv+0x24>
  2eb816:	f795 fdff 	bl	281418 <_ZdaPv>
  2eb81a:	2300      	movs	r3, #0
  2eb81c:	6163      	str	r3, [r4, #20]
  2eb81e:	6123      	str	r3, [r4, #16]
  2eb820:	bd10      	pop	{r4, pc}
