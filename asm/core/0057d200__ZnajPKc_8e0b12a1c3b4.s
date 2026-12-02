/* _ZnajPKc
 * operator new[](unsigned int, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57460
 * Address: 0x0057d200  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: C++ allocation or deallocation operator
 * Source file candidate: GLMemory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57460
 * Status: analysis listing
 */

0057d200 <_ZnajPKc>:
  57d200:	e92d4070 	push	{r4, r5, r6, lr}
  57d204:	e1a05000 	mov	r5, r0
  57d208:	eb00e7e8 	bl	5b71b0 <__malloc_veneer>
  57d20c:	e1a02005 	mov	r2, r5
  57d210:	e3a01000 	mov	r1, #0	; 0x0
  57d214:	e1a04000 	mov	r4, r0
  57d218:	ebf405ce 	bl	27e958 <_stack+0x1fe958>
  57d21c:	e1a00004 	mov	r0, r4
  57d220:	e8bd8070 	pop	{r4, r5, r6, pc}
