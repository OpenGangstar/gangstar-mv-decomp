/* _Z22util_number_is_power_2j
 * util_number_is_power_2(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55449
 * Address: 0x004c45dd  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:util_number_is_power_2
 * Source file candidate: PVRTDecompress.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55449
 * Status: analysis listing
 */

004c45dc <_Z22util_number_is_power_2j>:
  4c45dc:	1c03      	adds	r3, r0, #0
  4c45de:	2000      	movs	r0, #0
  4c45e0:	2b00      	cmp	r3, #0
  4c45e2:	d006      	beq.n	4c45f2 <_Z22util_number_is_power_2j+0x16>
  4c45e4:	1e58      	subs	r0, r3, #1
  4c45e6:	1c02      	adds	r2, r0, #0
  4c45e8:	431a      	orrs	r2, r3
  4c45ea:	4043      	eors	r3, r0
  4c45ec:	1ad0      	subs	r0, r2, r3
  4c45ee:	4243      	negs	r3, r0
  4c45f0:	4158      	adcs	r0, r3
  4c45f2:	4770      	bx	lr
