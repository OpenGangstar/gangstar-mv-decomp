/* _ZN12MetroManager9MetroPathD1Ev
 * MetroManager::MetroPath::~MetroPath()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58195
 * Address: 0x00323f89  Size: 0x2a
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:MetroManager
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58195
 * Status: analysis listing
 */

00323f88 <_ZN12MetroManager9MetroPathD1Ev>:
  323f88:	b510      	push	{r4, lr}
  323f8a:	1c04      	adds	r4, r0, #0
  323f8c:	6a80      	ldr	r0, [r0, #40]
  323f8e:	2800      	cmp	r0, #0
  323f90:	d002      	beq.n	323f98 <_ZN12MetroManager9MetroPathD1Ev+0x10>
  323f92:	2100      	movs	r1, #0
  323f94:	f75d fa10 	bl	2813b8 <_Z10CustomFreePvi>
  323f98:	6a62      	ldr	r2, [r4, #36]
  323f9a:	1c23      	adds	r3, r4, #0
  323f9c:	3320      	adds	r3, #32
  323f9e:	429a      	cmp	r2, r3
  323fa0:	d005      	beq.n	323fae <_ZN12MetroManager9MetroPathD1Ev+0x26>
  323fa2:	6920      	ldr	r0, [r4, #16]
  323fa4:	2800      	cmp	r0, #0
  323fa6:	d002      	beq.n	323fae <_ZN12MetroManager9MetroPathD1Ev+0x26>
  323fa8:	2100      	movs	r1, #0
  323faa:	f75d fa05 	bl	2813b8 <_Z10CustomFreePvi>
  323fae:	1c20      	adds	r0, r4, #0
  323fb0:	bd10      	pop	{r4, pc}
