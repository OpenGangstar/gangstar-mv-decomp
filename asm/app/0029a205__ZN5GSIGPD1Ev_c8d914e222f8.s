/* _ZN5GSIGPD1Ev
 * GSIGP::~GSIGP()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62944
 * Address: 0x0029a205  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSIGP
 * Source file candidate: GSIGP.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62944
 * Status: analysis listing
 */

0029a204 <_ZN5GSIGPD1Ev>:
  29a204:	4b03      	ldr	r3, [pc, #12]	(29a214 <_ZN5GSIGPD1Ev+0x10>)
  29a206:	4a04      	ldr	r2, [pc, #16]	(29a218 <_ZN5GSIGPD1Ev+0x14>)
  29a208:	447b      	add	r3, pc
  29a20a:	589a      	ldr	r2, [r3, r2]
  29a20c:	3208      	adds	r2, #8
  29a20e:	6002      	str	r2, [r0, #0]
  29a210:	4770      	bx	lr
  29a212:	46c0      	nop			(mov r8, r8)
  29a214:	003d997c 	.word	0x003d997c
  29a218:	00000a94 	.word	0x00000a94
