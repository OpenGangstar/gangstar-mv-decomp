/* _ZN12RenderObjectD1Ev
 * RenderObject::~RenderObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57947
 * Address: 0x0032b82d  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderObject
 * Source file candidate: RenderObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57947
 * Status: analysis listing
 */

0032b82c <_ZN12RenderObjectD1Ev>:
  32b82c:	4b03      	ldr	r3, [pc, #12]	(32b83c <_ZN12RenderObjectD1Ev+0x10>)
  32b82e:	4a04      	ldr	r2, [pc, #16]	(32b840 <_ZN12RenderObjectD1Ev+0x14>)
  32b830:	447b      	add	r3, pc
  32b832:	589a      	ldr	r2, [r3, r2]
  32b834:	3208      	adds	r2, #8
  32b836:	6002      	str	r2, [r0, #0]
  32b838:	4770      	bx	lr
  32b83a:	46c0      	nop			(mov r8, r8)
  32b83c:	00348354 	.word	0x00348354
  32b840:	00002644 	.word	0x00002644
