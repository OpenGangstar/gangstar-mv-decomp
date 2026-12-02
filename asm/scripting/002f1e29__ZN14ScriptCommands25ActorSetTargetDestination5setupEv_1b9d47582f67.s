/* _ZN14ScriptCommands25ActorSetTargetDestination5setupEv
 * ScriptCommands::ActorSetTargetDestination::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60893
 * Address: 0x002f1e29  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60893
 * Status: analysis listing
 */

002f1e28 <_ZN14ScriptCommands25ActorSetTargetDestination5setupEv>:
  2f1e28:	b510      	push	{r4, lr}
  2f1e2a:	1c03      	adds	r3, r0, #0
  2f1e2c:	6959      	ldr	r1, [r3, #20]
  2f1e2e:	6840      	ldr	r0, [r0, #4]
  2f1e30:	f7f6 f822 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1e34:	4a02      	ldr	r2, [pc, #8]	(2f1e40 <_ZN14ScriptCommands25ActorSetTargetDestination5setupEv+0x18>)
  2f1e36:	6803      	ldr	r3, [r0, #0]
  2f1e38:	5881      	ldr	r1, [r0, r2]
  2f1e3a:	69db      	ldr	r3, [r3, #28]
  2f1e3c:	4798      	blx	r3
  2f1e3e:	bd10      	pop	{r4, pc}
  2f1e40:	0000064c 	.word	0x0000064c
