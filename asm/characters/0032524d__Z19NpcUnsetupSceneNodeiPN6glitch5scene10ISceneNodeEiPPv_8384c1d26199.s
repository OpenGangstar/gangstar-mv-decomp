/* _Z19NpcUnsetupSceneNodeiPN6glitch5scene10ISceneNodeEiPPv
 * NpcUnsetupSceneNode(int, glitch::scene::ISceneNode*, int, void**)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57496
 * Address: 0x0032524d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:NpcUnsetupSceneNode; source-marker subsystem differs:ai
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57496
 * Status: analysis listing
 */

0032524c <_Z19NpcUnsetupSceneNodeiPN6glitch5scene10ISceneNodeEiPPv>:
  32524c:	b570      	push	{r4, r5, r6, lr}
  32524e:	680a      	ldr	r2, [r1, #0]
  325250:	695c      	ldr	r4, [r3, #20]
  325252:	699d      	ldr	r5, [r3, #24]
  325254:	23c8      	movs	r3, #200
  325256:	58d3      	ldr	r3, [r2, r3]
  325258:	1c08      	adds	r0, r1, #0
  32525a:	4798      	blx	r3
  32525c:	2800      	cmp	r0, #0
  32525e:	d000      	beq.n	325262 <_Z19NpcUnsetupSceneNodeiPN6glitch5scene10ISceneNodeEiPPv+0x16>
  325260:	bd70      	pop	{r4, r5, r6, pc}
  325262:	2d00      	cmp	r5, #0
  325264:	d003      	beq.n	32526e <_Z19NpcUnsetupSceneNodeiPN6glitch5scene10ISceneNodeEiPPv+0x22>
  325266:	682b      	ldr	r3, [r5, #0]
  325268:	1c28      	adds	r0, r5, #0
  32526a:	685b      	ldr	r3, [r3, #4]
  32526c:	4798      	blx	r3
  32526e:	2c00      	cmp	r4, #0
  325270:	d0f6      	beq.n	325260 <_Z19NpcUnsetupSceneNodeiPN6glitch5scene10ISceneNodeEiPPv+0x14>
  325272:	6823      	ldr	r3, [r4, #0]
  325274:	1c20      	adds	r0, r4, #0
  325276:	685b      	ldr	r3, [r3, #4]
  325278:	4798      	blx	r3
  32527a:	e7f1      	b.n	325260 <_Z19NpcUnsetupSceneNodeiPN6glitch5scene10ISceneNodeEiPPv+0x14>
