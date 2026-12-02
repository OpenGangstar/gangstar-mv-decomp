/* _ZN4PropaSERKS_
 * Prop::operator=(Prop const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54984
 * Address: 0x0030a801  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Prop; source-marker subsystem differs:scripting
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54984
 * Status: analysis listing
 */

0030a800 <_ZN4PropaSERKS_>:
  30a800:	b570      	push	{r4, r5, r6, lr}
  30a802:	1c0d      	adds	r5, r1, #0
  30a804:	1c04      	adds	r4, r0, #0
  30a806:	42a8      	cmp	r0, r5
  30a808:	d009      	beq.n	30a81e <_ZN4PropaSERKS_+0x1e>
  30a80a:	680b      	ldr	r3, [r1, #0]
  30a80c:	6003      	str	r3, [r0, #0]
  30a80e:	6848      	ldr	r0, [r1, #4]
  30a810:	f773 ee5c 	blx	27e4cc <_stack+0x1fe4cc>
  30a814:	6060      	str	r0, [r4, #4]
  30a816:	68a8      	ldr	r0, [r5, #8]
  30a818:	f773 ee58 	blx	27e4cc <_stack+0x1fe4cc>
  30a81c:	60a0      	str	r0, [r4, #8]
  30a81e:	1c20      	adds	r0, r4, #0
  30a820:	bd70      	pop	{r4, r5, r6, pc}
