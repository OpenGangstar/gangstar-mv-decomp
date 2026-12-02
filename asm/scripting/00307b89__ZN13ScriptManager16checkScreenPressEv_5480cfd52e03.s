/* _ZN13ScriptManager16checkScreenPressEv
 * ScriptManager::checkScreenPress()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59021
 * Address: 0x00307b89  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59021
 * Status: analysis listing
 */

00307b88 <_ZN13ScriptManager16checkScreenPressEv>:
  307b88:	b570      	push	{r4, r5, r6, lr}
  307b8a:	b086      	sub	sp, #24
  307b8c:	4c11      	ldr	r4, [pc, #68]	(307bd4 <_ZN13ScriptManager16checkScreenPressEv+0x4c>)
  307b8e:	1c05      	adds	r5, r0, #0
  307b90:	f77a fc3a 	bl	282408 <_ZN11Application11GetInstanceEv>
  307b94:	4b10      	ldr	r3, [pc, #64]	(307bd8 <_ZN13ScriptManager16checkScreenPressEv+0x50>)
  307b96:	447c      	add	r4, pc
  307b98:	aa04      	add	r2, sp, #16
  307b9a:	58e3      	ldr	r3, [r4, r3]
  307b9c:	a905      	add	r1, sp, #20
  307b9e:	681c      	ldr	r4, [r3, #0]
  307ba0:	f77b fd94 	bl	2836cc <_ZNK11Application19GetScreenDimensionsERiS0_>
  307ba4:	9805      	ldr	r0, [sp, #20]
  307ba6:	f777 e8f4 	blx	27ed90 <_stack+0x1fed90>
  307baa:	1c06      	adds	r6, r0, #0
  307bac:	9804      	ldr	r0, [sp, #16]
  307bae:	f777 e8f0 	blx	27ed90 <_stack+0x1fed90>
  307bb2:	4669      	mov	r1, sp
  307bb4:	2300      	movs	r3, #0
  307bb6:	608e      	str	r6, [r1, #8]
  307bb8:	60c8      	str	r0, [r1, #12]
  307bba:	604b      	str	r3, [r1, #4]
  307bbc:	9300      	str	r3, [sp, #0]
  307bbe:	6823      	ldr	r3, [r4, #0]
  307bc0:	1c20      	adds	r0, r4, #0
  307bc2:	6b5b      	ldr	r3, [r3, #52]
  307bc4:	4798      	blx	r3
  307bc6:	7628      	strb	r0, [r5, #24]
  307bc8:	1c20      	adds	r0, r4, #0
  307bca:	f05f fb37 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  307bce:	b006      	add	sp, #24
  307bd0:	7e28      	ldrb	r0, [r5, #24]
  307bd2:	bd70      	pop	{r4, r5, r6, pc}
  307bd4:	0036bfee 	.word	0x0036bfee
  307bd8:	00000554 	.word	0x00000554
