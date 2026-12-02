/* _ZN17GSSideMissionMenuC1Ev
 * GSSideMissionMenu::GSSideMissionMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64003
 * Address: 0x0029bb95  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSSideMissionMenu
 * Source file candidate: GSSideMissionMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64003
 * Status: analysis listing
 */

0029bb94 <_ZN17GSSideMissionMenuC1Ev>:
  29bb94:	4b06      	ldr	r3, [pc, #24]	(29bbb0 <_ZN17GSSideMissionMenuC1Ev+0x1c>)
  29bb96:	4a07      	ldr	r2, [pc, #28]	(29bbb4 <_ZN17GSSideMissionMenuC1Ev+0x20>)
  29bb98:	447b      	add	r3, pc
  29bb9a:	589a      	ldr	r2, [r3, r2]
  29bb9c:	2300      	movs	r3, #0
  29bb9e:	6043      	str	r3, [r0, #4]
  29bba0:	3208      	adds	r2, #8
  29bba2:	6002      	str	r2, [r0, #0]
  29bba4:	6083      	str	r3, [r0, #8]
  29bba6:	60c3      	str	r3, [r0, #12]
  29bba8:	6103      	str	r3, [r0, #16]
  29bbaa:	6143      	str	r3, [r0, #20]
  29bbac:	4770      	bx	lr
  29bbae:	46c0      	nop			(mov r8, r8)
  29bbb0:	003d7fec 	.word	0x003d7fec
  29bbb4:	0000243c 	.word	0x0000243c
