/* _Z14GetVideoDriverv
 * GetVideoDriver()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55470
 * Address: 0x0028241d  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GetVideoDriver; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55470
 * Status: analysis listing
 */

0028241c <_Z14GetVideoDriverv>:
  28241c:	b510      	push	{r4, lr}
  28241e:	f7ff fff3 	bl	282408 <_ZN11Application11GetInstanceEv>
  282422:	4b02      	ldr	r3, [pc, #8]	(28242c <_Z14GetVideoDriverv+0x10>)
  282424:	58c3      	ldr	r3, [r0, r3]
  282426:	6918      	ldr	r0, [r3, #16]
  282428:	bd10      	pop	{r4, pc}
  28242a:	46c0      	nop			(mov r8, r8)
  28242c:	000179bc 	.word	0x000179bc
