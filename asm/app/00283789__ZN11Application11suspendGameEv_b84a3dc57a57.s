/* _ZN11Application11suspendGameEv
 * Application::suspendGame()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55526
 * Address: 0x00283789  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55526
 * Status: analysis listing
 */

00283788 <_ZN11Application11suspendGameEv>:
  283788:	4b03      	ldr	r3, [pc, #12]	(283798 <_ZN11Application11suspendGameEv+0x10>)
  28378a:	4a04      	ldr	r2, [pc, #16]	(28379c <_ZN11Application11suspendGameEv+0x14>)
  28378c:	447b      	add	r3, pc
  28378e:	589b      	ldr	r3, [r3, r2]
  283790:	2201      	movs	r2, #1
  283792:	701a      	strb	r2, [r3, #0]
  283794:	4770      	bx	lr
  283796:	46c0      	nop			(mov r8, r8)
  283798:	003f03f8 	.word	0x003f03f8
  28379c:	000015e0 	.word	0x000015e0
