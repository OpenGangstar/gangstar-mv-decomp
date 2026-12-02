/* _ZN6Stream4ReadEv
 * Stream::Read()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70460
 * Address: 0x0036a069  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Stream
 * Source file candidate: Stream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70460
 * Status: analysis listing
 */

0036a068 <_ZN6Stream4ReadEv>:
  36a068:	b510      	push	{r4, lr}
  36a06a:	b082      	sub	sp, #8
  36a06c:	6803      	ldr	r3, [r0, #0]
  36a06e:	466c      	mov	r4, sp
  36a070:	3407      	adds	r4, #7
  36a072:	68db      	ldr	r3, [r3, #12]
  36a074:	1c21      	adds	r1, r4, #0
  36a076:	2201      	movs	r2, #1
  36a078:	4798      	blx	r3
  36a07a:	7820      	ldrb	r0, [r4, #0]
  36a07c:	b002      	add	sp, #8
  36a07e:	0600      	lsls	r0, r0, #24
  36a080:	1600      	asrs	r0, r0, #24
  36a082:	bd10      	pop	{r4, pc}
