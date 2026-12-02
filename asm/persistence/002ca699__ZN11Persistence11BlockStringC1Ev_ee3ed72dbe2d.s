/* _ZN11Persistence11BlockStringC1Ev
 * Persistence::BlockString::BlockString()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65446
 * Address: 0x002ca699  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65446
 * Status: analysis listing
 */

002ca698 <_ZN11Persistence11BlockStringC1Ev>:
  2ca698:	4b04      	ldr	r3, [pc, #16]	(2ca6ac <_ZN11Persistence11BlockStringC1Ev+0x14>)
  2ca69a:	4a05      	ldr	r2, [pc, #20]	(2ca6b0 <_ZN11Persistence11BlockStringC1Ev+0x18>)
  2ca69c:	447b      	add	r3, pc
  2ca69e:	589a      	ldr	r2, [r3, r2]
  2ca6a0:	2300      	movs	r3, #0
  2ca6a2:	60c3      	str	r3, [r0, #12]
  2ca6a4:	3208      	adds	r2, #8
  2ca6a6:	6002      	str	r2, [r0, #0]
  2ca6a8:	6103      	str	r3, [r0, #16]
  2ca6aa:	4770      	bx	lr
  2ca6ac:	003a94e8 	.word	0x003a94e8
  2ca6b0:	000008a8 	.word	0x000008a8
