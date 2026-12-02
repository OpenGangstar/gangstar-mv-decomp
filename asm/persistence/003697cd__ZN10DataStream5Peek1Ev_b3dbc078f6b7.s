/* _ZN10DataStream5Peek1Ev
 * DataStream::Peek1()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50197
 * Address: 0x003697cd  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50197
 * Status: analysis listing
 */

003697cc <_ZN10DataStream5Peek1Ev>:
  3697cc:	b510      	push	{r4, lr}
  3697ce:	6880      	ldr	r0, [r0, #8]
  3697d0:	b082      	sub	sp, #8
  3697d2:	466c      	mov	r4, sp
  3697d4:	6803      	ldr	r3, [r0, #0]
  3697d6:	3407      	adds	r4, #7
  3697d8:	1c21      	adds	r1, r4, #0
  3697da:	6a1b      	ldr	r3, [r3, #32]
  3697dc:	2201      	movs	r2, #1
  3697de:	4798      	blx	r3
  3697e0:	b002      	add	sp, #8
  3697e2:	7820      	ldrb	r0, [r4, #0]
  3697e4:	bd10      	pop	{r4, pc}
