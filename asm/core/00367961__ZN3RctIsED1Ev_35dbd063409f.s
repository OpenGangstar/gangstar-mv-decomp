/* _ZN3RctIsED1Ev
 * Rct<short>::~Rct()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61009
 * Address: 0x00367961  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Rct; source-marker subsystem differs:input
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61009
 * Status: analysis listing
 */

00367960 <_ZN3RctIsED1Ev>:
  367960:	4b03      	ldr	r3, [pc, #12]	(367970 <_ZN3RctIsED1Ev+0x10>)
  367962:	4a04      	ldr	r2, [pc, #16]	(367974 <_ZN3RctIsED1Ev+0x14>)
  367964:	447b      	add	r3, pc
  367966:	589a      	ldr	r2, [r3, r2]
  367968:	3208      	adds	r2, #8
  36796a:	6002      	str	r2, [r0, #0]
  36796c:	4770      	bx	lr
  36796e:	46c0      	nop			(mov r8, r8)
  367970:	0030c220 	.word	0x0030c220
  367974:	00002c84 	.word	0x00002c84
