/* _Z17GetTextureManagerv
 * GetTextureManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51756
 * Address: 0x00282431  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GetTextureManager; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51756
 * Status: analysis listing
 */

00282430 <_Z17GetTextureManagerv>:
  282430:	b510      	push	{r4, lr}
  282432:	f7ff ffe9 	bl	282408 <_ZN11Application11GetInstanceEv>
  282436:	4b03      	ldr	r3, [pc, #12]	(282444 <_Z17GetTextureManagerv+0x14>)
  282438:	58c3      	ldr	r3, [r0, r3]
  28243a:	691a      	ldr	r2, [r3, #16]
  28243c:	23e0      	movs	r3, #224
  28243e:	58d0      	ldr	r0, [r2, r3]
  282440:	bd10      	pop	{r4, pc}
  282442:	46c0      	nop			(mov r8, r8)
  282444:	000179bc 	.word	0x000179bc
