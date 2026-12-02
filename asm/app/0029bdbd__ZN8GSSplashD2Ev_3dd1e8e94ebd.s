/* _ZN8GSSplashD2Ev
 * GSSplash::~GSSplash()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52886
 * Address: 0x0029bdbd  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSSplash
 * Source file candidate: GSSplash.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52886
 * Status: analysis listing
 */

0029bdbc <_ZN8GSSplashD2Ev>:
  29bdbc:	4b03      	ldr	r3, [pc, #12]	(29bdcc <_ZN8GSSplashD2Ev+0x10>)
  29bdbe:	4a04      	ldr	r2, [pc, #16]	(29bdd0 <_ZN8GSSplashD2Ev+0x14>)
  29bdc0:	447b      	add	r3, pc
  29bdc2:	589a      	ldr	r2, [r3, r2]
  29bdc4:	3208      	adds	r2, #8
  29bdc6:	6002      	str	r2, [r0, #0]
  29bdc8:	4770      	bx	lr
  29bdca:	46c0      	nop			(mov r8, r8)
  29bdcc:	003d7dc4 	.word	0x003d7dc4
  29bdd0:	00000a94 	.word	0x00000a94
