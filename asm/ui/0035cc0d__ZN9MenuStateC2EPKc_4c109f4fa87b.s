/* _ZN9MenuStateC2EPKc
 * MenuState::MenuState(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62797
 * Address: 0x0035cc0d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuState
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62797
 * Status: analysis listing
 */

0035cc0c <_ZN9MenuStateC2EPKc>:
  35cc0c:	b570      	push	{r4, r5, r6, lr}
  35cc0e:	4d09      	ldr	r5, [pc, #36]	(35cc34 <_ZN9MenuStateC2EPKc+0x28>)
  35cc10:	1c04      	adds	r4, r0, #0
  35cc12:	f7ff ffc3 	bl	35cb9c <_ZN6MenuFX5StateC2EPKc>
  35cc16:	4b08      	ldr	r3, [pc, #32]	(35cc38 <_ZN9MenuStateC2EPKc+0x2c>)
  35cc18:	447d      	add	r5, pc
  35cc1a:	2268      	movs	r2, #104
  35cc1c:	58eb      	ldr	r3, [r5, r3]
  35cc1e:	1c20      	adds	r0, r4, #0
  35cc20:	3308      	adds	r3, #8
  35cc22:	6023      	str	r3, [r4, #0]
  35cc24:	2300      	movs	r3, #0
  35cc26:	65e3      	str	r3, [r4, #92]
  35cc28:	6623      	str	r3, [r4, #96]
  35cc2a:	6663      	str	r3, [r4, #100]
  35cc2c:	54a3      	strb	r3, [r4, r2]
  35cc2e:	66e3      	str	r3, [r4, #108]
  35cc30:	bd70      	pop	{r4, r5, r6, pc}
  35cc32:	46c0      	nop			(mov r8, r8)
  35cc34:	00316f6c 	.word	0x00316f6c
  35cc38:	00001f78 	.word	0x00001f78
