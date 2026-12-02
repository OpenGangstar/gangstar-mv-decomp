/* _ZN12RenderObjectD2Ev
 * RenderObject::~RenderObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52703
 * Address: 0x0032b815  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderObject
 * Source file candidate: RenderObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52703
 * Status: analysis listing
 */

0032b814 <_ZN12RenderObjectD2Ev>:
  32b814:	4b03      	ldr	r3, [pc, #12]	(32b824 <_ZN12RenderObjectD2Ev+0x10>)
  32b816:	4a04      	ldr	r2, [pc, #16]	(32b828 <_ZN12RenderObjectD2Ev+0x14>)
  32b818:	447b      	add	r3, pc
  32b81a:	589a      	ldr	r2, [r3, r2]
  32b81c:	3208      	adds	r2, #8
  32b81e:	6002      	str	r2, [r0, #0]
  32b820:	4770      	bx	lr
  32b822:	46c0      	nop			(mov r8, r8)
  32b824:	0034836c 	.word	0x0034836c
  32b828:	00002644 	.word	0x00002644
