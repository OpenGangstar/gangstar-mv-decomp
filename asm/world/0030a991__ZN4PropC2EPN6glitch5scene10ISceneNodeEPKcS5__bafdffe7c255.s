/* _ZN4PropC2EPN6glitch5scene10ISceneNodeEPKcS5_
 * Prop::Prop(glitch::scene::ISceneNode*, char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59825
 * Address: 0x0030a991  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Prop; source-marker subsystem differs:scripting
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59825
 * Status: analysis listing
 */

0030a990 <_ZN4PropC2EPN6glitch5scene10ISceneNodeEPKcS5_>:
  30a990:	b570      	push	{r4, r5, r6, lr}
  30a992:	1c04      	adds	r4, r0, #0
  30a994:	6001      	str	r1, [r0, #0]
  30a996:	1c10      	adds	r0, r2, #0
  30a998:	1c1d      	adds	r5, r3, #0
  30a99a:	f773 ed98 	blx	27e4cc <_stack+0x1fe4cc>
  30a99e:	6060      	str	r0, [r4, #4]
  30a9a0:	1c28      	adds	r0, r5, #0
  30a9a2:	f773 ed94 	blx	27e4cc <_stack+0x1fe4cc>
  30a9a6:	60a0      	str	r0, [r4, #8]
  30a9a8:	1c20      	adds	r0, r4, #0
  30a9aa:	bd70      	pop	{r4, r5, r6, pc}
