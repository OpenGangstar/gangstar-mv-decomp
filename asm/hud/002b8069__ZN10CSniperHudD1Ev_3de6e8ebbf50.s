/* _ZN10CSniperHudD1Ev
 * CSniperHud::~CSniperHud()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51260
 * Address: 0x002b8069  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CSniperHud
 * Source file candidate: SniperHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51260
 * Status: analysis listing
 */

002b8068 <_ZN10CSniperHudD1Ev>:
  2b8068:	4b03      	ldr	r3, [pc, #12]	(2b8078 <_ZN10CSniperHudD1Ev+0x10>)
  2b806a:	4a04      	ldr	r2, [pc, #16]	(2b807c <_ZN10CSniperHudD1Ev+0x14>)
  2b806c:	447b      	add	r3, pc
  2b806e:	589a      	ldr	r2, [r3, r2]
  2b8070:	3208      	adds	r2, #8
  2b8072:	6002      	str	r2, [r0, #0]
  2b8074:	4770      	bx	lr
  2b8076:	46c0      	nop			(mov r8, r8)
  2b8078:	003bbb18 	.word	0x003bbb18
  2b807c:	00002614 	.word	0x00002614
