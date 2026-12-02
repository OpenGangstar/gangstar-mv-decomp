/* _ZN7Mission9objectiveEib
 * Mission::objective(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72130
 * Address: 0x002e5245  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission
 * Source file candidate: Mission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72130
 * Status: analysis listing
 */

002e5244 <_ZN7Mission9objectiveEib>:
  2e5244:	b510      	push	{r4, lr}
  2e5246:	6181      	str	r1, [r0, #24]
  2e5248:	2a00      	cmp	r2, #0
  2e524a:	d101      	bne.n	2e5250 <_ZN7Mission9objectiveEib+0xc>
  2e524c:	f7ff ffc8 	bl	2e51e0 <_ZN7Mission7messageEi>
  2e5250:	2001      	movs	r0, #1
  2e5252:	bd10      	pop	{r4, pc}
