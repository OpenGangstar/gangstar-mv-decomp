/* _ZN12AIController8Decision4pushEPK8Behavior
 * AIController::Decision::push(Behavior const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71531
 * Address: 0x002c8199  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:AIController
 * Source file candidate: AIController.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71531
 * Status: analysis listing
 */

002c8198 <_ZN12AIController8Decision4pushEPK8Behavior>:
  2c8198:	b510      	push	{r4, lr}
  2c819a:	6d82      	ldr	r2, [r0, #88]
  2c819c:	1c03      	adds	r3, r0, #0
  2c819e:	2000      	movs	r0, #0
  2c81a0:	2a0a      	cmp	r2, #10
  2c81a2:	dc06      	bgt.n	2c81b2 <_ZN12AIController8Decision4pushEPK8Behavior+0x1a>
  2c81a4:	1c50      	adds	r0, r2, #1
  2c81a6:	00d2      	lsls	r2, r2, #3
  2c81a8:	6598      	str	r0, [r3, #88]
  2c81aa:	1898      	adds	r0, r3, r2
  2c81ac:	f001 fc90 	bl	2c9ad0 <_ZN13BehaviorState5resetEPK8Behavior>
  2c81b0:	2001      	movs	r0, #1
  2c81b2:	bd10      	pop	{r4, pc}
