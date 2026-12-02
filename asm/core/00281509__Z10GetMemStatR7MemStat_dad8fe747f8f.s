/* _Z10GetMemStatR7MemStat
 * GetMemStat(MemStat&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58903
 * Address: 0x00281509  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:GetMemStat
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58903
 * Status: analysis listing
 */

00281508 <_Z10GetMemStatR7MemStat>:
  281508:	b510      	push	{r4, lr}
  28150a:	1c04      	adds	r4, r0, #0
  28150c:	f7ff fea6 	bl	28125c <_Z9GetMemMgrv>
  281510:	23cc      	movs	r3, #204
  281512:	58c3      	ldr	r3, [r0, r3]
  281514:	6063      	str	r3, [r4, #4]
  281516:	23c8      	movs	r3, #200
  281518:	58c3      	ldr	r3, [r0, r3]
  28151a:	6023      	str	r3, [r4, #0]
  28151c:	bd10      	pop	{r4, pc}
