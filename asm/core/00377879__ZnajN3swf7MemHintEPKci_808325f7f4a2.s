/* _ZnajN3swf7MemHintEPKci
 * operator new[](unsigned int, swf::MemHint, char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69794
 * Address: 0x00377879  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: C++ allocation or deallocation operator
 * Source file candidate: gameswf_allocator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69794
 * Status: analysis listing
 */

00377878 <_ZnajN3swf7MemHintEPKci>:
  377878:	b510      	push	{r4, lr}
  37787a:	f7ff fff7 	bl	37786c <_ZN7gameswf15malloc_internalEjN3swf7MemHintEPKci>
  37787e:	bd10      	pop	{r4, pc}
