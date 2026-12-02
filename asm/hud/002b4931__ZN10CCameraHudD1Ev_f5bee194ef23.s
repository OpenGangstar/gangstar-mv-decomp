/* _ZN10CCameraHudD1Ev
 * CCameraHud::~CCameraHud()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60378
 * Address: 0x002b4931  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CCameraHud
 * Source file candidate: CCameraHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60378
 * Status: analysis listing
 */

002b4930 <_ZN10CCameraHudD1Ev>:
  2b4930:	4b03      	ldr	r3, [pc, #12]	(2b4940 <_ZN10CCameraHudD1Ev+0x10>)
  2b4932:	4a04      	ldr	r2, [pc, #16]	(2b4944 <_ZN10CCameraHudD1Ev+0x14>)
  2b4934:	447b      	add	r3, pc
  2b4936:	589a      	ldr	r2, [r3, r2]
  2b4938:	3208      	adds	r2, #8
  2b493a:	6002      	str	r2, [r0, #0]
  2b493c:	4770      	bx	lr
  2b493e:	46c0      	nop			(mov r8, r8)
  2b4940:	003bf250 	.word	0x003bf250
  2b4944:	00003584 	.word	0x00003584
