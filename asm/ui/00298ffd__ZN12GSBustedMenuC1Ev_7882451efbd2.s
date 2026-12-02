/* _ZN12GSBustedMenuC1Ev
 * GSBustedMenu::GSBustedMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60015
 * Address: 0x00298ffd  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBustedMenu
 * Source file candidate: GSBustedMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60015
 * Status: analysis listing
 */

00298ffc <_ZN12GSBustedMenuC1Ev>:
  298ffc:	4b04      	ldr	r3, [pc, #16]	(299010 <_ZN12GSBustedMenuC1Ev+0x14>)
  298ffe:	4a05      	ldr	r2, [pc, #20]	(299014 <_ZN12GSBustedMenuC1Ev+0x18>)
  299000:	447b      	add	r3, pc
  299002:	589a      	ldr	r2, [r3, r2]
  299004:	2300      	movs	r3, #0
  299006:	6083      	str	r3, [r0, #8]
  299008:	3208      	adds	r2, #8
  29900a:	6002      	str	r2, [r0, #0]
  29900c:	4770      	bx	lr
  29900e:	46c0      	nop			(mov r8, r8)
  299010:	003dab84 	.word	0x003dab84
  299014:	00002680 	.word	0x00002680
