/* _Z13CustomReallocPvjPKci
 * CustomRealloc(void*, unsigned int, char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63323
 * Address: 0x002814a5  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomRealloc
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63323
 * Status: analysis listing
 */

002814a4 <_Z13CustomReallocPvjPKci>:
  2814a4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2814a6:	1c17      	adds	r7, r2, #0
  2814a8:	b083      	sub	sp, #12
  2814aa:	1c05      	adds	r5, r0, #0
  2814ac:	1c0c      	adds	r4, r1, #0
  2814ae:	1c1e      	adds	r6, r3, #0
  2814b0:	f7ff fed4 	bl	28125c <_Z9GetMemMgrv>
  2814b4:	1c29      	adds	r1, r5, #0
  2814b6:	1c3b      	adds	r3, r7, #0
  2814b8:	1c22      	adds	r2, r4, #0
  2814ba:	9600      	str	r6, [sp, #0]
  2814bc:	f7ff fe2e 	bl	28111c <_ZN6MemMgr7ReallocEPvjPKci>
  2814c0:	b003      	add	sp, #12
  2814c2:	bdf0      	pop	{r4, r5, r6, r7, pc}
