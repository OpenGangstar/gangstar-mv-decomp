/* _ZN14ScriptCommands12ActorSetMood5setupEv
 * ScriptCommands::ActorSetMood::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50295
 * Address: 0x002f43d9  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50295
 * Status: analysis listing
 */

002f43d8 <_ZN14ScriptCommands12ActorSetMood5setupEv>:
  2f43d8:	b570      	push	{r4, r5, r6, lr}
  2f43da:	1c04      	adds	r4, r0, #0
  2f43dc:	69a1      	ldr	r1, [r4, #24]
  2f43de:	6840      	ldr	r0, [r0, #4]
  2f43e0:	f7f3 fd4a 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f43e4:	1c06      	adds	r6, r0, #0
  2f43e6:	f7aa ff31 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  2f43ea:	6921      	ldr	r1, [r4, #16]
  2f43ec:	1c05      	adds	r5, r0, #0
  2f43ee:	f03b fcf9 	bl	32fde4 <_ZNK16AnimationManager15getAnimationSetEi>
  2f43f2:	1c31      	adds	r1, r6, #0
  2f43f4:	1c02      	adds	r2, r0, #0
  2f43f6:	312c      	adds	r1, #44
  2f43f8:	1c28      	adds	r0, r5, #0
  2f43fa:	f03b fd2d 	bl	32fe58 <_ZNK16AnimationManager16switchAnimationsERN4Data12AnimationSetERKS1_>
  2f43fe:	bd70      	pop	{r4, r5, r6, pc}
