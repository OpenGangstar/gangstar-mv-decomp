/* _ZN12MetroManager17updatePostPhysicsEv
 * MetroManager::updatePostPhysics()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58529
 * Address: 0x00323c41  Size: 0x2a
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:MetroManager
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58529
 * Status: analysis listing
 */

00323c40 <_ZN12MetroManager17updatePostPhysicsEv>:
  323c40:	b570      	push	{r4, r5, r6, lr}
  323c42:	6803      	ldr	r3, [r0, #0]
  323c44:	6842      	ldr	r2, [r0, #4]
  323c46:	1c05      	adds	r5, r0, #0
  323c48:	1ad2      	subs	r2, r2, r3
  323c4a:	1192      	asrs	r2, r2, #6
  323c4c:	2a00      	cmp	r2, #0
  323c4e:	d00b      	beq.n	323c68 <_ZN12MetroManager17updatePostPhysicsEv+0x28>
  323c50:	2400      	movs	r4, #0
  323c52:	01a0      	lsls	r0, r4, #6
  323c54:	1818      	adds	r0, r3, r0
  323c56:	f7ff ff77 	bl	323b48 <_ZN12MetroManager9MetroPath17updatePostPhysicsEv>
  323c5a:	682b      	ldr	r3, [r5, #0]
  323c5c:	686a      	ldr	r2, [r5, #4]
  323c5e:	3401      	adds	r4, #1
  323c60:	1ad2      	subs	r2, r2, r3
  323c62:	1192      	asrs	r2, r2, #6
  323c64:	4294      	cmp	r4, r2
  323c66:	d3f4      	bcc.n	323c52 <_ZN12MetroManager17updatePostPhysicsEv+0x12>
  323c68:	bd70      	pop	{r4, r5, r6, pc}
