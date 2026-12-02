/* _ZN4PropC1EPN6glitch5scene10ISceneNodeEPKcS5_
 * Prop::Prop(glitch::scene::ISceneNode*, char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54236
 * Address: 0x0030a825  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Prop; source-marker subsystem differs:scripting
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54236
 * Status: analysis listing
 */

0030a824 <_ZN4PropC1EPN6glitch5scene10ISceneNodeEPKcS5_>:
  30a824:	b570      	push	{r4, r5, r6, lr}
  30a826:	1c04      	adds	r4, r0, #0
  30a828:	6001      	str	r1, [r0, #0]
  30a82a:	1c10      	adds	r0, r2, #0
  30a82c:	1c1d      	adds	r5, r3, #0
  30a82e:	f773 ee4e 	blx	27e4cc <_stack+0x1fe4cc>
  30a832:	6060      	str	r0, [r4, #4]
  30a834:	1c28      	adds	r0, r5, #0
  30a836:	f773 ee4a 	blx	27e4cc <_stack+0x1fe4cc>
  30a83a:	60a0      	str	r0, [r4, #8]
  30a83c:	1c20      	adds	r0, r4, #0
  30a83e:	bd70      	pop	{r4, r5, r6, pc}
