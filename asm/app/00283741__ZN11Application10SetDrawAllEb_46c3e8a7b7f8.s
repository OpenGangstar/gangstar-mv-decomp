/* _ZN11Application10SetDrawAllEb
 * Application::SetDrawAll(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65424
 * Address: 0x00283741  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65424
 * Status: analysis listing
 */

00283740 <_ZN11Application10SetDrawAllEb>:
  283740:	23bd      	movs	r3, #189
  283742:	025b      	lsls	r3, r3, #9
  283744:	54c1      	strb	r1, [r0, r3]
  283746:	4770      	bx	lr
