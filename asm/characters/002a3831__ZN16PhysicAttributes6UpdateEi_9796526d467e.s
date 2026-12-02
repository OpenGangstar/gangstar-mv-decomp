/* _ZN16PhysicAttributes6UpdateEi
 * PhysicAttributes::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55945
 * Address: 0x002a3831  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55945
 * Status: analysis listing
 */

002a3830 <_ZN16PhysicAttributes6UpdateEi>:
  2a3830:	6b83      	ldr	r3, [r0, #56]
  2a3832:	2b00      	cmp	r3, #0
  2a3834:	dd01      	ble.n	2a383a <_ZN16PhysicAttributes6UpdateEi+0xa>
  2a3836:	1a5b      	subs	r3, r3, r1
  2a3838:	6383      	str	r3, [r0, #56]
  2a383a:	4770      	bx	lr
