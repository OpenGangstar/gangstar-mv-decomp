/* _ZN12GSBustedMenuD2Ev
 * GSBustedMenu::~GSBustedMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46663
 * Address: 0x00299019  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBustedMenu
 * Source file candidate: GSBustedMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46663
 * Status: analysis listing
 */

00299018 <_ZN12GSBustedMenuD2Ev>:
  299018:	4b03      	ldr	r3, [pc, #12]	(299028 <_ZN12GSBustedMenuD2Ev+0x10>)
  29901a:	4a04      	ldr	r2, [pc, #16]	(29902c <_ZN12GSBustedMenuD2Ev+0x14>)
  29901c:	447b      	add	r3, pc
  29901e:	589a      	ldr	r2, [r3, r2]
  299020:	3208      	adds	r2, #8
  299022:	6002      	str	r2, [r0, #0]
  299024:	4770      	bx	lr
  299026:	46c0      	nop			(mov r8, r8)
  299028:	003dab68 	.word	0x003dab68
  29902c:	00000a94 	.word	0x00000a94
