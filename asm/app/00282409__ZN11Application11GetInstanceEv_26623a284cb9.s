/* _ZN11Application11GetInstanceEv
 * Application::GetInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51325
 * Address: 0x00282409  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51325
 * Status: analysis listing
 */

00282408 <_ZN11Application11GetInstanceEv>:
  282408:	4b02      	ldr	r3, [pc, #8]	(282414 <_ZN11Application11GetInstanceEv+0xc>)
  28240a:	4a03      	ldr	r2, [pc, #12]	(282418 <_ZN11Application11GetInstanceEv+0x10>)
  28240c:	447b      	add	r3, pc
  28240e:	589b      	ldr	r3, [r3, r2]
  282410:	6818      	ldr	r0, [r3, #0]
  282412:	4770      	bx	lr
  282414:	003f1778 	.word	0x003f1778
  282418:	000014f4 	.word	0x000014f4
