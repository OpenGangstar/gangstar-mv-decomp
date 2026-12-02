/* _ZNK7DayTime16getStateDurationENS_5StateE
 * DayTime::getStateDuration(DayTime::State) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64207
 * Address: 0x0031fc9d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64207
 * Status: analysis listing
 */

0031fc9c <_ZNK7DayTime16getStateDurationENS_5StateE>:
  31fc9c:	4b05      	ldr	r3, [pc, #20]	(31fcb4 <_ZNK7DayTime16getStateDurationENS_5StateE+0x18>)
  31fc9e:	4a06      	ldr	r2, [pc, #24]	(31fcb8 <_ZNK7DayTime16getStateDurationENS_5StateE+0x1c>)
  31fca0:	447b      	add	r3, pc
  31fca2:	589b      	ldr	r3, [r3, r2]
  31fca4:	004a      	lsls	r2, r1, #1
  31fca6:	1851      	adds	r1, r2, r1
  31fca8:	0089      	lsls	r1, r1, #2
  31fcaa:	1859      	adds	r1, r3, r1
  31fcac:	688b      	ldr	r3, [r1, #8]
  31fcae:	6818      	ldr	r0, [r3, #0]
  31fcb0:	4770      	bx	lr
  31fcb2:	46c0      	nop			(mov r8, r8)
  31fcb4:	00353ee4 	.word	0x00353ee4
  31fcb8:	000033cc 	.word	0x000033cc
