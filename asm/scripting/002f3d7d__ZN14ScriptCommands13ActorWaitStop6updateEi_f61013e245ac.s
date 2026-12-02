/* _ZN14ScriptCommands13ActorWaitStop6updateEi
 * ScriptCommands::ActorWaitStop::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65404
 * Address: 0x002f3d7d  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65404
 * Status: analysis listing
 */

002f3d7c <_ZN14ScriptCommands13ActorWaitStop6updateEi>:
  2f3d7c:	b510      	push	{r4, lr}
  2f3d7e:	6843      	ldr	r3, [r0, #4]
  2f3d80:	695c      	ldr	r4, [r3, #20]
  2f3d82:	1c20      	adds	r0, r4, #0
  2f3d84:	f018 fb64 	bl	30c450 <_ZNK9Character8isPlayerEv>
  2f3d88:	2800      	cmp	r0, #0
  2f3d8a:	d006      	beq.n	2f3d9a <_ZN14ScriptCommands13ActorWaitStop6updateEi+0x1e>
  2f3d8c:	1c20      	adds	r0, r4, #0
  2f3d8e:	f019 fef3 	bl	30db78 <_ZNK9Character9isStoppedEv>
  2f3d92:	2800      	cmp	r0, #0
  2f3d94:	d106      	bne.n	2f3da4 <_ZN14ScriptCommands13ActorWaitStop6updateEi+0x28>
  2f3d96:	2000      	movs	r0, #0
  2f3d98:	bd10      	pop	{r4, pc}
  2f3d9a:	1c20      	adds	r0, r4, #0
  2f3d9c:	f018 feea 	bl	30cb74 <_ZNK9Character21hasReachedDestinationEv>
  2f3da0:	2800      	cmp	r0, #0
  2f3da2:	d0f8      	beq.n	2f3d96 <_ZN14ScriptCommands13ActorWaitStop6updateEi+0x1a>
  2f3da4:	23bc      	movs	r3, #188
  2f3da6:	00db      	lsls	r3, r3, #3
  2f3da8:	58e0      	ldr	r0, [r4, r3]
  2f3daa:	4243      	negs	r3, r0
  2f3dac:	4158      	adcs	r0, r3
  2f3dae:	e7f3      	b.n	2f3d98 <_ZN14ScriptCommands13ActorWaitStop6updateEi+0x1c>
