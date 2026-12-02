/* _ZNK12BufferStream4TellEv
 * BufferStream::Tell() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64711
 * Address: 0x00368fc9  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64711
 * Status: analysis listing
 */

00368fc8 <_ZNK12BufferStream4TellEv>:
  368fc8:	2383      	movs	r3, #131
  368fca:	00db      	lsls	r3, r3, #3
  368fcc:	58c0      	ldr	r0, [r0, r3]
  368fce:	4770      	bx	lr
