/* _ZN11Application10resumeGameEv
 * Application::resumeGame()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48813
 * Address: 0x002837a1  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48813
 * Status: analysis listing
 */

002837a0 <_ZN11Application10resumeGameEv>:
  2837a0:	4b03      	ldr	r3, [pc, #12]	(2837b0 <_ZN11Application10resumeGameEv+0x10>)
  2837a2:	4a04      	ldr	r2, [pc, #16]	(2837b4 <_ZN11Application10resumeGameEv+0x14>)
  2837a4:	447b      	add	r3, pc
  2837a6:	589b      	ldr	r3, [r3, r2]
  2837a8:	2200      	movs	r2, #0
  2837aa:	701a      	strb	r2, [r3, #0]
  2837ac:	4770      	bx	lr
  2837ae:	46c0      	nop			(mov r8, r8)
  2837b0:	003f03e0 	.word	0x003f03e0
  2837b4:	000015e0 	.word	0x000015e0
