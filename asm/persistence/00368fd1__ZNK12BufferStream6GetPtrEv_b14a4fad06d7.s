/* _ZNK12BufferStream6GetPtrEv
 * BufferStream::GetPtr() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60051
 * Address: 0x00368fd1  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60051
 * Status: analysis listing
 */

00368fd0 <_ZNK12BufferStream6GetPtrEv>:
  368fd0:	4a03      	ldr	r2, [pc, #12]	(368fe0 <_ZNK12BufferStream6GetPtrEv+0x10>)
  368fd2:	2383      	movs	r3, #131
  368fd4:	00db      	lsls	r3, r3, #3
  368fd6:	5882      	ldr	r2, [r0, r2]
  368fd8:	58c3      	ldr	r3, [r0, r3]
  368fda:	18d0      	adds	r0, r2, r3
  368fdc:	4770      	bx	lr
  368fde:	46c0      	nop			(mov r8, r8)
  368fe0:	0000040c 	.word	0x0000040c
