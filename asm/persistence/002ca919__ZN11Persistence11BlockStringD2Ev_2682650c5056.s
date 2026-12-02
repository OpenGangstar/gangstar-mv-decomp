/* _ZN11Persistence11BlockStringD2Ev
 * Persistence::BlockString::~BlockString()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52264
 * Address: 0x002ca919  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52264
 * Status: analysis listing
 */

002ca918 <_ZN11Persistence11BlockStringD2Ev>:
  2ca918:	b570      	push	{r4, r5, r6, lr}
  2ca91a:	4c08      	ldr	r4, [pc, #32]	(2ca93c <_ZN11Persistence11BlockStringD2Ev+0x24>)
  2ca91c:	4b08      	ldr	r3, [pc, #32]	(2ca940 <_ZN11Persistence11BlockStringD2Ev+0x28>)
  2ca91e:	1c05      	adds	r5, r0, #0
  2ca920:	447c      	add	r4, pc
  2ca922:	58e3      	ldr	r3, [r4, r3]
  2ca924:	3308      	adds	r3, #8
  2ca926:	6003      	str	r3, [r0, #0]
  2ca928:	6900      	ldr	r0, [r0, #16]
  2ca92a:	f7b6 fd7b 	bl	281424 <_ZdlPv>
  2ca92e:	4b05      	ldr	r3, [pc, #20]	(2ca944 <_ZN11Persistence11BlockStringD2Ev+0x2c>)
  2ca930:	1c28      	adds	r0, r5, #0
  2ca932:	58e3      	ldr	r3, [r4, r3]
  2ca934:	3308      	adds	r3, #8
  2ca936:	602b      	str	r3, [r5, #0]
  2ca938:	bd70      	pop	{r4, r5, r6, pc}
  2ca93a:	46c0      	nop			(mov r8, r8)
  2ca93c:	003a9264 	.word	0x003a9264
  2ca940:	000008a8 	.word	0x000008a8
  2ca944:	00002d38 	.word	0x00002d38
