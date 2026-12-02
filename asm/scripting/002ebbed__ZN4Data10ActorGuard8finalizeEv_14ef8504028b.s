/* _ZN4Data10ActorGuard8finalizeEv
 * Data::ActorGuard::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57823
 * Address: 0x002ebbed  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorGuard
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57823
 * Status: analysis listing
 */

002ebbec <_ZN4Data10ActorGuard8finalizeEv>:
  2ebbec:	b510      	push	{r4, lr}
  2ebbee:	1c04      	adds	r4, r0, #0
  2ebbf0:	68c0      	ldr	r0, [r0, #12]
  2ebbf2:	2800      	cmp	r0, #0
  2ebbf4:	d004      	beq.n	2ebc00 <_ZN4Data10ActorGuard8finalizeEv+0x14>
  2ebbf6:	f795 fc0f 	bl	281418 <_ZdaPv>
  2ebbfa:	2300      	movs	r3, #0
  2ebbfc:	60e3      	str	r3, [r4, #12]
  2ebbfe:	60a3      	str	r3, [r4, #8]
  2ebc00:	bd10      	pop	{r4, pc}
