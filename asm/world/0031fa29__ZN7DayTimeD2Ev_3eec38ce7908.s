/* _ZN7DayTimeD2Ev
 * DayTime::~DayTime()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59788
 * Address: 0x0031fa29  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59788
 * Status: analysis listing
 */

0031fa28 <_ZN7DayTimeD2Ev>:
  31fa28:	4b03      	ldr	r3, [pc, #12]	(31fa38 <_ZN7DayTimeD2Ev+0x10>)
  31fa2a:	4a04      	ldr	r2, [pc, #16]	(31fa3c <_ZN7DayTimeD2Ev+0x14>)
  31fa2c:	447b      	add	r3, pc
  31fa2e:	589a      	ldr	r2, [r3, r2]
  31fa30:	3208      	adds	r2, #8
  31fa32:	6002      	str	r2, [r0, #0]
  31fa34:	4770      	bx	lr
  31fa36:	46c0      	nop			(mov r8, r8)
  31fa38:	00354158 	.word	0x00354158
  31fa3c:	00001d04 	.word	0x00001d04
