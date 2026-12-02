/* _ZN10DataStream4SkipEi
 * DataStream::Skip(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50491
 * Address: 0x00369619  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50491
 * Status: analysis listing
 */

00369618 <_ZN10DataStream4SkipEi>:
  369618:	b510      	push	{r4, lr}
  36961a:	6803      	ldr	r3, [r0, #0]
  36961c:	2201      	movs	r2, #1
  36961e:	695b      	ldr	r3, [r3, #20]
  369620:	4798      	blx	r3
  369622:	bd10      	pop	{r4, pc}
