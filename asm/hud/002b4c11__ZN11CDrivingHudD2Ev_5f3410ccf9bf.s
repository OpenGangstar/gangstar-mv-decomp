/* _ZN11CDrivingHudD2Ev
 * CDrivingHud::~CDrivingHud()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57814
 * Address: 0x002b4c11  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CDrivingHud
 * Source file candidate: CDrivingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57814
 * Status: analysis listing
 */

002b4c10 <_ZN11CDrivingHudD2Ev>:
  2b4c10:	4b03      	ldr	r3, [pc, #12]	(2b4c20 <_ZN11CDrivingHudD2Ev+0x10>)
  2b4c12:	4a04      	ldr	r2, [pc, #16]	(2b4c24 <_ZN11CDrivingHudD2Ev+0x14>)
  2b4c14:	447b      	add	r3, pc
  2b4c16:	589a      	ldr	r2, [r3, r2]
  2b4c18:	3208      	adds	r2, #8
  2b4c1a:	6002      	str	r2, [r0, #0]
  2b4c1c:	4770      	bx	lr
  2b4c1e:	46c0      	nop			(mov r8, r8)
  2b4c20:	003bef70 	.word	0x003bef70
  2b4c24:	000030bc 	.word	0x000030bc
