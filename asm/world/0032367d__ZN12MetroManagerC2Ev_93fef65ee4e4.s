/* _ZN12MetroManagerC2Ev
 * MetroManager::MetroManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65355
 * Address: 0x0032367d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:MetroManager
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65355
 * Status: analysis listing
 */

0032367c <_ZN12MetroManagerC2Ev>:
  32367c:	2200      	movs	r2, #0
  32367e:	4b05      	ldr	r3, [pc, #20]	(323694 <_ZN12MetroManagerC2Ev+0x18>)
  323680:	6002      	str	r2, [r0, #0]
  323682:	6042      	str	r2, [r0, #4]
  323684:	6082      	str	r2, [r0, #8]
  323686:	7302      	strb	r2, [r0, #12]
  323688:	4a03      	ldr	r2, [pc, #12]	(323698 <_ZN12MetroManagerC2Ev+0x1c>)
  32368a:	447b      	add	r3, pc
  32368c:	589b      	ldr	r3, [r3, r2]
  32368e:	6018      	str	r0, [r3, #0]
  323690:	4770      	bx	lr
  323692:	46c0      	nop			(mov r8, r8)
  323694:	003504fa 	.word	0x003504fa
  323698:	000020e4 	.word	0x000020e4
