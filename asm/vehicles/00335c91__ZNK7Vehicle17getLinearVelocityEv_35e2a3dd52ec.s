/* _ZNK7Vehicle17getLinearVelocityEv
 * Vehicle::getLinearVelocity() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71311
 * Address: 0x00335c91  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71311
 * Status: analysis listing
 */

00335c90 <_ZNK7Vehicle17getLinearVelocityEv>:
  335c90:	b570      	push	{r4, r5, r6, lr}
  335c92:	680b      	ldr	r3, [r1, #0]
  335c94:	1c04      	adds	r4, r0, #0
  335c96:	1c08      	adds	r0, r1, #0
  335c98:	6fdb      	ldr	r3, [r3, #124]
  335c9a:	1c0d      	adds	r5, r1, #0
  335c9c:	4798      	blx	r3
  335c9e:	682b      	ldr	r3, [r5, #0]
  335ca0:	6c06      	ldr	r6, [r0, #64]
  335ca2:	1c28      	adds	r0, r5, #0
  335ca4:	6fdb      	ldr	r3, [r3, #124]
  335ca6:	4798      	blx	r3
  335ca8:	6c43      	ldr	r3, [r0, #68]
  335caa:	6026      	str	r6, [r4, #0]
  335cac:	6063      	str	r3, [r4, #4]
  335cae:	2300      	movs	r3, #0
  335cb0:	1c20      	adds	r0, r4, #0
  335cb2:	60a3      	str	r3, [r4, #8]
  335cb4:	bd70      	pop	{r4, r5, r6, pc}
