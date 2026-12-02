/* _ZNK11Application19GetScreenDimensionsERiS0_
 * Application::GetScreenDimensions(int&, int&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71758
 * Address: 0x002836cd  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71758
 * Status: analysis listing
 */

002836cc <_ZNK11Application19GetScreenDimensionsERiS0_>:
  2836cc:	4b05      	ldr	r3, [pc, #20]	(2836e4 <_ZNK11Application19GetScreenDimensionsERiS0_+0x18>)
  2836ce:	58c3      	ldr	r3, [r0, r3]
  2836d0:	6918      	ldr	r0, [r3, #16]
  2836d2:	23cc      	movs	r3, #204
  2836d4:	58c3      	ldr	r3, [r0, r3]
  2836d6:	3b04      	subs	r3, #4
  2836d8:	681b      	ldr	r3, [r3, #0]
  2836da:	6918      	ldr	r0, [r3, #16]
  2836dc:	68db      	ldr	r3, [r3, #12]
  2836de:	600b      	str	r3, [r1, #0]
  2836e0:	6010      	str	r0, [r2, #0]
  2836e2:	4770      	bx	lr
  2836e4:	000179bc 	.word	0x000179bc
