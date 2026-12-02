/* _ZN6MenuFX15SetFocusDefaultEv
 * MenuFX::SetFocusDefault()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61484
 * Address: 0x003b3ca1  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFX
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61484
 * Status: analysis listing
 */

003b3ca0 <_ZN6MenuFX15SetFocusDefaultEv>:
  3b3ca0:	b510      	push	{r4, lr}
  3b3ca2:	4b0c      	ldr	r3, [pc, #48]	(3b3cd4 <_ZN6MenuFX15SetFocusDefaultEv+0x34>)
  3b3ca4:	4a0c      	ldr	r2, [pc, #48]	(3b3cd8 <_ZN6MenuFX15SetFocusDefaultEv+0x38>)
  3b3ca6:	6c01      	ldr	r1, [r0, #64]
  3b3ca8:	447b      	add	r3, pc
  3b3caa:	189a      	adds	r2, r3, r2
  3b3cac:	2303      	movs	r3, #3
  3b3cae:	1c04      	adds	r4, r0, #0
  3b3cb0:	f7fd fbf0 	bl	3b1494 <_ZN8RenderFX14FindCharactersEPN7gameswf9characterEPKci>
  3b3cb4:	6843      	ldr	r3, [r0, #4]
  3b3cb6:	2b00      	cmp	r3, #0
  3b3cb8:	dd06      	ble.n	3b3cc8 <_ZN6MenuFX15SetFocusDefaultEv+0x28>
  3b3cba:	6803      	ldr	r3, [r0, #0]
  3b3cbc:	2200      	movs	r2, #0
  3b3cbe:	1c20      	adds	r0, r4, #0
  3b3cc0:	6819      	ldr	r1, [r3, #0]
  3b3cc2:	f7ff ff2b 	bl	3b3b1c <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi>
  3b3cc6:	bd10      	pop	{r4, pc}
  3b3cc8:	1c20      	adds	r0, r4, #0
  3b3cca:	2100      	movs	r1, #0
  3b3ccc:	f7ff ffd8 	bl	3b3c80 <_ZN8RenderFX10ResetFocusEi>
  3b3cd0:	e7f9      	b.n	3b3cc6 <_ZN6MenuFX15SetFocusDefaultEv+0x26>
  3b3cd2:	46c0      	nop			(mov r8, r8)
  3b3cd4:	002bfedc 	.word	0x002bfedc
  3b3cd8:	fff4feec 	.word	0xfff4feec
