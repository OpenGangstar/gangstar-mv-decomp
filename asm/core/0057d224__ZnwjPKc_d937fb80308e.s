/* _ZnwjPKc
 * operator new(unsigned int, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64155
 * Address: 0x0057d224  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: C++ allocation or deallocation operator
 * Source file candidate: GLMemory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64155
 * Status: analysis listing
 */

0057d224 <_ZnwjPKc>:
  57d224:	e92d4070 	push	{r4, r5, r6, lr}
  57d228:	e1a05000 	mov	r5, r0
  57d22c:	eb00e7df 	bl	5b71b0 <__malloc_veneer>
  57d230:	e1a02005 	mov	r2, r5
  57d234:	e3a01000 	mov	r1, #0	; 0x0
  57d238:	e1a04000 	mov	r4, r0
  57d23c:	ebf405c5 	bl	27e958 <_stack+0x1fe958>
  57d240:	e1a00004 	mov	r0, r4
  57d244:	e8bd8070 	pop	{r4, r5, r6, pc}
