/* _ZN8GSSplashC2Ev
 * GSSplash::GSSplash()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59444
 * Address: 0x0029bd8d  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSSplash
 * Source file candidate: GSSplash.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59444
 * Status: analysis listing
 */

0029bd8c <_ZN8GSSplashC2Ev>:
  29bd8c:	4b03      	ldr	r3, [pc, #12]	(29bd9c <_ZN8GSSplashC2Ev+0x10>)
  29bd8e:	4a04      	ldr	r2, [pc, #16]	(29bda0 <_ZN8GSSplashC2Ev+0x14>)
  29bd90:	447b      	add	r3, pc
  29bd92:	589a      	ldr	r2, [r3, r2]
  29bd94:	3208      	adds	r2, #8
  29bd96:	6002      	str	r2, [r0, #0]
  29bd98:	4770      	bx	lr
  29bd9a:	46c0      	nop			(mov r8, r8)
  29bd9c:	003d7df4 	.word	0x003d7df4
  29bda0:	00000a80 	.word	0x00000a80
