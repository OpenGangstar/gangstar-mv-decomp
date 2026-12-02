/* _ZN12GSBustedMenuD1Ev
 * GSBustedMenu::~GSBustedMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51906
 * Address: 0x00299031  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBustedMenu
 * Source file candidate: GSBustedMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51906
 * Status: analysis listing
 */

00299030 <_ZN12GSBustedMenuD1Ev>:
  299030:	4b03      	ldr	r3, [pc, #12]	(299040 <_ZN12GSBustedMenuD1Ev+0x10>)
  299032:	4a04      	ldr	r2, [pc, #16]	(299044 <_ZN12GSBustedMenuD1Ev+0x14>)
  299034:	447b      	add	r3, pc
  299036:	589a      	ldr	r2, [r3, r2]
  299038:	3208      	adds	r2, #8
  29903a:	6002      	str	r2, [r0, #0]
  29903c:	4770      	bx	lr
  29903e:	46c0      	nop			(mov r8, r8)
  299040:	003dab50 	.word	0x003dab50
  299044:	00000a94 	.word	0x00000a94
