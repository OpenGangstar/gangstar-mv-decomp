/* _ZN6GSFadeC2Ev
 * GSFade::GSFade()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48492
 * Address: 0x002996dd  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFade
 * Source file candidate: GSFade.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48492
 * Status: analysis listing
 */

002996dc <_ZN6GSFadeC2Ev>:
  2996dc:	4b04      	ldr	r3, [pc, #16]	(2996f0 <_ZN6GSFadeC2Ev+0x14>)
  2996de:	4a05      	ldr	r2, [pc, #20]	(2996f4 <_ZN6GSFadeC2Ev+0x18>)
  2996e0:	447b      	add	r3, pc
  2996e2:	589a      	ldr	r2, [r3, r2]
  2996e4:	2300      	movs	r3, #0
  2996e6:	6083      	str	r3, [r0, #8]
  2996e8:	3208      	adds	r2, #8
  2996ea:	6002      	str	r2, [r0, #0]
  2996ec:	60c3      	str	r3, [r0, #12]
  2996ee:	4770      	bx	lr
  2996f0:	003da4a4 	.word	0x003da4a4
  2996f4:	00000cd0 	.word	0x00000cd0
