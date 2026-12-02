/* _ZN3RctIiED1Ev
 * Rct<int>::~Rct()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55662
 * Address: 0x002e4d7d  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Rct; source-marker subsystem differs:missions
 * Source file candidate: Mission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55662
 * Status: analysis listing
 */

002e4d7c <_ZN3RctIiED1Ev>:
  2e4d7c:	4b03      	ldr	r3, [pc, #12]	(2e4d8c <_ZN3RctIiED1Ev+0x10>)
  2e4d7e:	4a04      	ldr	r2, [pc, #16]	(2e4d90 <_ZN3RctIiED1Ev+0x14>)
  2e4d80:	447b      	add	r3, pc
  2e4d82:	589a      	ldr	r2, [r3, r2]
  2e4d84:	3208      	adds	r2, #8
  2e4d86:	6002      	str	r2, [r0, #0]
  2e4d88:	4770      	bx	lr
  2e4d8a:	46c0      	nop			(mov r8, r8)
  2e4d8c:	0038ee04 	.word	0x0038ee04
  2e4d90:	000019bc 	.word	0x000019bc
