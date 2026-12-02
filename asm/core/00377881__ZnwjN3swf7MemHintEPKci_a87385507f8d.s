/* _ZnwjN3swf7MemHintEPKci
 * operator new(unsigned int, swf::MemHint, char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68656
 * Address: 0x00377881  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: C++ allocation or deallocation operator
 * Source file candidate: gameswf_allocator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68656
 * Status: analysis listing
 */

00377880 <_ZnwjN3swf7MemHintEPKci>:
  377880:	b510      	push	{r4, lr}
  377882:	f7ff fff3 	bl	37786c <_ZN7gameswf15malloc_internalEjN3swf7MemHintEPKci>
  377886:	bd10      	pop	{r4, pc}
