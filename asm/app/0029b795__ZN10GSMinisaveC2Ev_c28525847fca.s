/* _ZN10GSMinisaveC2Ev
 * GSMinisave::GSMinisave()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58345
 * Address: 0x0029b795  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMinisave
 * Source file candidate: GSMinisave.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58345
 * Status: analysis listing
 */

0029b794 <_ZN10GSMinisaveC2Ev>:
  29b794:	4b05      	ldr	r3, [pc, #20]	(29b7ac <_ZN10GSMinisaveC2Ev+0x18>)
  29b796:	4a06      	ldr	r2, [pc, #24]	(29b7b0 <_ZN10GSMinisaveC2Ev+0x1c>)
  29b798:	447b      	add	r3, pc
  29b79a:	589a      	ldr	r2, [r3, r2]
  29b79c:	2300      	movs	r3, #0
  29b79e:	6043      	str	r3, [r0, #4]
  29b7a0:	3208      	adds	r2, #8
  29b7a2:	6002      	str	r2, [r0, #0]
  29b7a4:	6083      	str	r3, [r0, #8]
  29b7a6:	60c3      	str	r3, [r0, #12]
  29b7a8:	6103      	str	r3, [r0, #16]
  29b7aa:	4770      	bx	lr
  29b7ac:	003d83ec 	.word	0x003d83ec
  29b7b0:	00000ba8 	.word	0x00000ba8
