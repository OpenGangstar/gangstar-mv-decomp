/* _ZN6Stream5WriteEc
 * Stream::Write(char)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59284
 * Address: 0x0036a085  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Stream
 * Source file candidate: Stream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59284
 * Status: analysis listing
 */

0036a084 <_ZN6Stream5WriteEc>:
  36a084:	b500      	push	{lr}
  36a086:	b083      	sub	sp, #12
  36a088:	466a      	mov	r2, sp
  36a08a:	3207      	adds	r2, #7
  36a08c:	7011      	strb	r1, [r2, #0]
  36a08e:	6803      	ldr	r3, [r0, #0]
  36a090:	1c11      	adds	r1, r2, #0
  36a092:	2201      	movs	r2, #1
  36a094:	691b      	ldr	r3, [r3, #16]
  36a096:	4798      	blx	r3
  36a098:	b003      	add	sp, #12
  36a09a:	bd00      	pop	{pc}
