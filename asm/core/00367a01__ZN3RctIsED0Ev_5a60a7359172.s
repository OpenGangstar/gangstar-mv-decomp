/* _ZN3RctIsED0Ev
 * Rct<short>::~Rct()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65818
 * Address: 0x00367a01  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Rct; source-marker subsystem differs:input
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65818
 * Status: analysis listing
 */

00367a00 <_ZN3RctIsED0Ev>:
  367a00:	b510      	push	{r4, lr}
  367a02:	4b05      	ldr	r3, [pc, #20]	(367a18 <_ZN3RctIsED0Ev+0x18>)
  367a04:	4a05      	ldr	r2, [pc, #20]	(367a1c <_ZN3RctIsED0Ev+0x1c>)
  367a06:	1c04      	adds	r4, r0, #0
  367a08:	447b      	add	r3, pc
  367a0a:	589a      	ldr	r2, [r3, r2]
  367a0c:	3208      	adds	r2, #8
  367a0e:	6002      	str	r2, [r0, #0]
  367a10:	f719 fd08 	bl	281424 <_ZdlPv>
  367a14:	1c20      	adds	r0, r4, #0
  367a16:	bd10      	pop	{r4, pc}
  367a18:	0030c17c 	.word	0x0030c17c
  367a1c:	00002c84 	.word	0x00002c84
