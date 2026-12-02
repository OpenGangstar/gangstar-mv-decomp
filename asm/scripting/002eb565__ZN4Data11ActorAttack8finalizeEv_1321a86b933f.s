/* _ZN4Data11ActorAttack8finalizeEv
 * Data::ActorAttack::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69751
 * Address: 0x002eb565  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorAttack
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69751
 * Status: analysis listing
 */

002eb564 <_ZN4Data11ActorAttack8finalizeEv>:
  2eb564:	b510      	push	{r4, lr}
  2eb566:	1c04      	adds	r4, r0, #0
  2eb568:	6900      	ldr	r0, [r0, #16]
  2eb56a:	2800      	cmp	r0, #0
  2eb56c:	d004      	beq.n	2eb578 <_ZN4Data11ActorAttack8finalizeEv+0x14>
  2eb56e:	f795 ff53 	bl	281418 <_ZdaPv>
  2eb572:	2300      	movs	r3, #0
  2eb574:	6123      	str	r3, [r4, #16]
  2eb576:	60e3      	str	r3, [r4, #12]
  2eb578:	69a0      	ldr	r0, [r4, #24]
  2eb57a:	2800      	cmp	r0, #0
  2eb57c:	d004      	beq.n	2eb588 <_ZN4Data11ActorAttack8finalizeEv+0x24>
  2eb57e:	f795 ff4b 	bl	281418 <_ZdaPv>
  2eb582:	2300      	movs	r3, #0
  2eb584:	61a3      	str	r3, [r4, #24]
  2eb586:	6163      	str	r3, [r4, #20]
  2eb588:	bd10      	pop	{r4, pc}
