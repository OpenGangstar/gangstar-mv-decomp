/* _ZN11Persistence11BlockStringC2Ev
 * Persistence::BlockString::BlockString()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70644
 * Address: 0x002ca67d  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70644
 * Status: analysis listing
 */

002ca67c <_ZN11Persistence11BlockStringC2Ev>:
  2ca67c:	4b04      	ldr	r3, [pc, #16]	(2ca690 <_ZN11Persistence11BlockStringC2Ev+0x14>)
  2ca67e:	4a05      	ldr	r2, [pc, #20]	(2ca694 <_ZN11Persistence11BlockStringC2Ev+0x18>)
  2ca680:	447b      	add	r3, pc
  2ca682:	589a      	ldr	r2, [r3, r2]
  2ca684:	2300      	movs	r3, #0
  2ca686:	60c3      	str	r3, [r0, #12]
  2ca688:	3208      	adds	r2, #8
  2ca68a:	6002      	str	r2, [r0, #0]
  2ca68c:	6103      	str	r3, [r0, #16]
  2ca68e:	4770      	bx	lr
  2ca690:	003a9504 	.word	0x003a9504
  2ca694:	000008a8 	.word	0x000008a8
