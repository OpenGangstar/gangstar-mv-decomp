/* _ZN4Cash9AlignLeftEv
 * Cash::AlignLeft()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55178
 * Address: 0x002b9af1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Cash
 * Source file candidate: Cash.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55178
 * Status: analysis listing
 */

002b9af0 <_ZN4Cash9AlignLeftEv>:
  2b9af0:	b510      	push	{r4, lr}
  2b9af2:	2374      	movs	r3, #116
  2b9af4:	2201      	movs	r2, #1
  2b9af6:	b082      	sub	sp, #8
  2b9af8:	54c2      	strb	r2, [r0, r3]
  2b9afa:	1c04      	adds	r4, r0, #0
  2b9afc:	f7c8 fc84 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b9b00:	a901      	add	r1, sp, #4
  2b9b02:	466a      	mov	r2, sp
  2b9b04:	f7c9 fde2 	bl	2836cc <_ZNK11Application19GetScreenDimensionsERiS0_>
  2b9b08:	6ee3      	ldr	r3, [r4, #108]
  2b9b0a:	9a01      	ldr	r2, [sp, #4]
  2b9b0c:	b002      	add	sp, #8
  2b9b0e:	1ad3      	subs	r3, r2, r3
  2b9b10:	66e3      	str	r3, [r4, #108]
  2b9b12:	bd10      	pop	{r4, pc}
