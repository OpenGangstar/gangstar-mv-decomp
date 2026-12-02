/* _ZN9MenuStateC1EPKc
 * MenuState::MenuState(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64747
 * Address: 0x0035cbdd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuState
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64747
 * Status: analysis listing
 */

0035cbdc <_ZN9MenuStateC1EPKc>:
  35cbdc:	b570      	push	{r4, r5, r6, lr}
  35cbde:	4d09      	ldr	r5, [pc, #36]	(35cc04 <_ZN9MenuStateC1EPKc+0x28>)
  35cbe0:	1c04      	adds	r4, r0, #0
  35cbe2:	f7ff ffdb 	bl	35cb9c <_ZN6MenuFX5StateC2EPKc>
  35cbe6:	4b08      	ldr	r3, [pc, #32]	(35cc08 <_ZN9MenuStateC1EPKc+0x2c>)
  35cbe8:	447d      	add	r5, pc
  35cbea:	2268      	movs	r2, #104
  35cbec:	58eb      	ldr	r3, [r5, r3]
  35cbee:	1c20      	adds	r0, r4, #0
  35cbf0:	3308      	adds	r3, #8
  35cbf2:	6023      	str	r3, [r4, #0]
  35cbf4:	2300      	movs	r3, #0
  35cbf6:	65e3      	str	r3, [r4, #92]
  35cbf8:	6623      	str	r3, [r4, #96]
  35cbfa:	6663      	str	r3, [r4, #100]
  35cbfc:	54a3      	strb	r3, [r4, r2]
  35cbfe:	66e3      	str	r3, [r4, #108]
  35cc00:	bd70      	pop	{r4, r5, r6, pc}
  35cc02:	46c0      	nop			(mov r8, r8)
  35cc04:	00316f9c 	.word	0x00316f9c
  35cc08:	00001f78 	.word	0x00001f78
