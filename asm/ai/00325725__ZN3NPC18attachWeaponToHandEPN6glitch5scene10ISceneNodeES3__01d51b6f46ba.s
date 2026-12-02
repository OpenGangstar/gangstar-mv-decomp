/* _ZN3NPC18attachWeaponToHandEPN6glitch5scene10ISceneNodeES3_
 * NPC::attachWeaponToHand(glitch::scene::ISceneNode*, glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49042
 * Address: 0x00325725  Size: 0x36
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49042
 * Status: analysis listing
 */

00325724 <_ZN3NPC18attachWeaponToHandEPN6glitch5scene10ISceneNodeES3_>:
  325724:	b570      	push	{r4, r5, r6, lr}
  325726:	1c0c      	adds	r4, r1, #0
  325728:	1c15      	adds	r5, r2, #0
  32572a:	2900      	cmp	r1, #0
  32572c:	d014      	beq.n	325758 <_ZN3NPC18attachWeaponToHandEPN6glitch5scene10ISceneNodeES3_+0x34>
  32572e:	680b      	ldr	r3, [r1, #0]
  325730:	1c08      	adds	r0, r1, #0
  325732:	6e5b      	ldr	r3, [r3, #100]
  325734:	4798      	blx	r3
  325736:	2d00      	cmp	r5, #0
  325738:	d00e      	beq.n	325758 <_ZN3NPC18attachWeaponToHandEPN6glitch5scene10ISceneNodeES3_+0x34>
  32573a:	6823      	ldr	r3, [r4, #0]
  32573c:	1c20      	adds	r0, r4, #0
  32573e:	1c29      	adds	r1, r5, #0
  325740:	6ddb      	ldr	r3, [r3, #92]
  325742:	4798      	blx	r3
  325744:	6823      	ldr	r3, [r4, #0]
  325746:	1c20      	adds	r0, r4, #0
  325748:	2101      	movs	r1, #1
  32574a:	6c9b      	ldr	r3, [r3, #72]
  32574c:	4798      	blx	r3
  32574e:	682b      	ldr	r3, [r5, #0]
  325750:	1c28      	adds	r0, r5, #0
  325752:	2101      	movs	r1, #1
  325754:	6c9b      	ldr	r3, [r3, #72]
  325756:	4798      	blx	r3
  325758:	bd70      	pop	{r4, r5, r6, pc}
