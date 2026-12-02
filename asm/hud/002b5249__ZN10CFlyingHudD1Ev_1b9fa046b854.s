/* _ZN10CFlyingHudD1Ev
 * CFlyingHud::~CFlyingHud()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60939
 * Address: 0x002b5249  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CFlyingHud
 * Source file candidate: CFlyingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60939
 * Status: analysis listing
 */

002b5248 <_ZN10CFlyingHudD1Ev>:
  2b5248:	4b03      	ldr	r3, [pc, #12]	(2b5258 <_ZN10CFlyingHudD1Ev+0x10>)
  2b524a:	4a04      	ldr	r2, [pc, #16]	(2b525c <_ZN10CFlyingHudD1Ev+0x14>)
  2b524c:	447b      	add	r3, pc
  2b524e:	589a      	ldr	r2, [r3, r2]
  2b5250:	3208      	adds	r2, #8
  2b5252:	6002      	str	r2, [r0, #0]
  2b5254:	4770      	bx	lr
  2b5256:	46c0      	nop			(mov r8, r8)
  2b5258:	003be938 	.word	0x003be938
  2b525c:	00002974 	.word	0x00002974
