/* _ZN12MetroManager11getInstanceEv
 * MetroManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70708
 * Address: 0x00323669  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:MetroManager
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70708
 * Status: analysis listing
 */

00323668 <_ZN12MetroManager11getInstanceEv>:
  323668:	4b02      	ldr	r3, [pc, #8]	(323674 <_ZN12MetroManager11getInstanceEv+0xc>)
  32366a:	4a03      	ldr	r2, [pc, #12]	(323678 <_ZN12MetroManager11getInstanceEv+0x10>)
  32366c:	447b      	add	r3, pc
  32366e:	589b      	ldr	r3, [r3, r2]
  323670:	6818      	ldr	r0, [r3, #0]
  323672:	4770      	bx	lr
  323674:	00350518 	.word	0x00350518
  323678:	000020e4 	.word	0x000020e4
