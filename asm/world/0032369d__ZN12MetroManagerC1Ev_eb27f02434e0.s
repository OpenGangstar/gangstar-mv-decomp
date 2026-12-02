/* _ZN12MetroManagerC1Ev
 * MetroManager::MetroManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63379
 * Address: 0x0032369d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:MetroManager
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63379
 * Status: analysis listing
 */

0032369c <_ZN12MetroManagerC1Ev>:
  32369c:	2200      	movs	r2, #0
  32369e:	4b05      	ldr	r3, [pc, #20]	(3236b4 <_ZN12MetroManagerC1Ev+0x18>)
  3236a0:	6002      	str	r2, [r0, #0]
  3236a2:	6042      	str	r2, [r0, #4]
  3236a4:	6082      	str	r2, [r0, #8]
  3236a6:	7302      	strb	r2, [r0, #12]
  3236a8:	4a03      	ldr	r2, [pc, #12]	(3236b8 <_ZN12MetroManagerC1Ev+0x1c>)
  3236aa:	447b      	add	r3, pc
  3236ac:	589b      	ldr	r3, [r3, r2]
  3236ae:	6018      	str	r0, [r3, #0]
  3236b0:	4770      	bx	lr
  3236b2:	46c0      	nop			(mov r8, r8)
  3236b4:	003504da 	.word	0x003504da
  3236b8:	000020e4 	.word	0x000020e4
