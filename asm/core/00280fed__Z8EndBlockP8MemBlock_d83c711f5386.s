/* _Z8EndBlockP8MemBlock
 * EndBlock(MemBlock*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71150
 * Address: 0x00280fed  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:EndBlock
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71150
 * Status: analysis listing
 */

00280fec <_Z8EndBlockP8MemBlock>:
  280fec:	4b03      	ldr	r3, [pc, #12]	(280ffc <_Z8EndBlockP8MemBlock+0x10>)
  280fee:	4a04      	ldr	r2, [pc, #16]	(281000 <_Z8EndBlockP8MemBlock+0x14>)
  280ff0:	447b      	add	r3, pc
  280ff2:	589b      	ldr	r3, [r3, r2]
  280ff4:	2200      	movs	r2, #0
  280ff6:	601a      	str	r2, [r3, #0]
  280ff8:	4770      	bx	lr
  280ffa:	46c0      	nop			(mov r8, r8)
  280ffc:	003f2b94 	.word	0x003f2b94
  281000:	00000540 	.word	0x00000540
