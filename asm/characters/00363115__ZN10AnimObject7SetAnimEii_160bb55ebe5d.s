/* _ZN10AnimObject7SetAnimEii
 * AnimObject::SetAnim(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71629
 * Address: 0x00363115  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimObject
 * Source file candidate: AnimObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71629
 * Status: analysis listing
 */

00363114 <_ZN10AnimObject7SetAnimEii>:
  363114:	b570      	push	{r4, r5, r6, lr}
  363116:	1c15      	adds	r5, r2, #0
  363118:	1c04      	adds	r4, r0, #0
  36311a:	f7ff ffe7 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  36311e:	61a5      	str	r5, [r4, #24]
  363120:	bd70      	pop	{r4, r5, r6, pc}
