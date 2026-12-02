/* _ZN12GSBustedMenuC2Ev
 * GSBustedMenu::GSBustedMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47404
 * Address: 0x00298fe1  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBustedMenu
 * Source file candidate: GSBustedMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47404
 * Status: analysis listing
 */

00298fe0 <_ZN12GSBustedMenuC2Ev>:
  298fe0:	4b04      	ldr	r3, [pc, #16]	(298ff4 <_ZN12GSBustedMenuC2Ev+0x14>)
  298fe2:	4a05      	ldr	r2, [pc, #20]	(298ff8 <_ZN12GSBustedMenuC2Ev+0x18>)
  298fe4:	447b      	add	r3, pc
  298fe6:	589a      	ldr	r2, [r3, r2]
  298fe8:	2300      	movs	r3, #0
  298fea:	6083      	str	r3, [r0, #8]
  298fec:	3208      	adds	r2, #8
  298fee:	6002      	str	r2, [r0, #0]
  298ff0:	4770      	bx	lr
  298ff2:	46c0      	nop			(mov r8, r8)
  298ff4:	003daba0 	.word	0x003daba0
  298ff8:	00002680 	.word	0x00002680
