/* _ZN11CWalkingHudD2Ev
 * CWalkingHud::~CWalkingHud()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63962
 * Address: 0x002b7b79  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: CWalkingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63962
 * Status: analysis listing
 */

002b7b78 <_ZN11CWalkingHudD2Ev>:
  2b7b78:	4b03      	ldr	r3, [pc, #12]	(2b7b88 <_ZN11CWalkingHudD2Ev+0x10>)
  2b7b7a:	4a04      	ldr	r2, [pc, #16]	(2b7b8c <_ZN11CWalkingHudD2Ev+0x14>)
  2b7b7c:	447b      	add	r3, pc
  2b7b7e:	589a      	ldr	r2, [r3, r2]
  2b7b80:	3208      	adds	r2, #8
  2b7b82:	6002      	str	r2, [r0, #0]
  2b7b84:	4770      	bx	lr
  2b7b86:	46c0      	nop			(mov r8, r8)
  2b7b88:	003bc008 	.word	0x003bc008
  2b7b8c:	000018a8 	.word	0x000018a8
