/* _ZN7DayTimeD1Ev
 * DayTime::~DayTime()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65047
 * Address: 0x0031fa41  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65047
 * Status: analysis listing
 */

0031fa40 <_ZN7DayTimeD1Ev>:
  31fa40:	4b03      	ldr	r3, [pc, #12]	(31fa50 <_ZN7DayTimeD1Ev+0x10>)
  31fa42:	4a04      	ldr	r2, [pc, #16]	(31fa54 <_ZN7DayTimeD1Ev+0x14>)
  31fa44:	447b      	add	r3, pc
  31fa46:	589a      	ldr	r2, [r3, r2]
  31fa48:	3208      	adds	r2, #8
  31fa4a:	6002      	str	r2, [r0, #0]
  31fa4c:	4770      	bx	lr
  31fa4e:	46c0      	nop			(mov r8, r8)
  31fa50:	00354140 	.word	0x00354140
  31fa54:	00001d04 	.word	0x00001d04
