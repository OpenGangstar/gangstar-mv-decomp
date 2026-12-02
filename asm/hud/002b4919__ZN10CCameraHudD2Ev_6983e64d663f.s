/* _ZN10CCameraHudD2Ev
 * CCameraHud::~CCameraHud()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68094
 * Address: 0x002b4919  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CCameraHud
 * Source file candidate: CCameraHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68094
 * Status: analysis listing
 */

002b4918 <_ZN10CCameraHudD2Ev>:
  2b4918:	4b03      	ldr	r3, [pc, #12]	(2b4928 <_ZN10CCameraHudD2Ev+0x10>)
  2b491a:	4a04      	ldr	r2, [pc, #16]	(2b492c <_ZN10CCameraHudD2Ev+0x14>)
  2b491c:	447b      	add	r3, pc
  2b491e:	589a      	ldr	r2, [r3, r2]
  2b4920:	3208      	adds	r2, #8
  2b4922:	6002      	str	r2, [r0, #0]
  2b4924:	4770      	bx	lr
  2b4926:	46c0      	nop			(mov r8, r8)
  2b4928:	003bf268 	.word	0x003bf268
  2b492c:	00003584 	.word	0x00003584
