/* _ZN23MissionConditionBeQuick8evaluateEi
 * MissionConditionBeQuick::evaluate(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47915
 * Address: 0x002e5b1d  Size: 0x100
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionBeQuick
 * Source file candidate: MissionConditionBeQuick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47915
 * Status: analysis listing
 */

002e5b1c <_ZN23MissionConditionBeQuick8evaluateEi>:
  2e5b1c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e5b1e:	465f      	mov	r7, fp
  2e5b20:	4656      	mov	r6, sl
  2e5b22:	464d      	mov	r5, r9
  2e5b24:	4644      	mov	r4, r8
  2e5b26:	b4f0      	push	{r4, r5, r6, r7}
  2e5b28:	4c37      	ldr	r4, [pc, #220]	(2e5c08 <_ZN23MissionConditionBeQuick8evaluateEi+0xec>)
  2e5b2a:	4d38      	ldr	r5, [pc, #224]	(2e5c0c <_ZN23MissionConditionBeQuick8evaluateEi+0xf0>)
  2e5b2c:	b089      	sub	sp, #36
  2e5b2e:	447c      	add	r4, pc
  2e5b30:	5963      	ldr	r3, [r4, r5]
  2e5b32:	1c06      	adds	r6, r0, #0
  2e5b34:	1c0f      	adds	r7, r1, #0
  2e5b36:	681b      	ldr	r3, [r3, #0]
  2e5b38:	9307      	str	r3, [sp, #28]
  2e5b3a:	6843      	ldr	r3, [r0, #4]
  2e5b3c:	2b00      	cmp	r3, #0
  2e5b3e:	dd58      	ble.n	2e5bf2 <_ZN23MissionConditionBeQuick8evaluateEi+0xd6>
  2e5b40:	f023 f922 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e5b44:	f021 f908 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  2e5b48:	2800      	cmp	r0, #0
  2e5b4a:	d140      	bne.n	2e5bce <_ZN23MissionConditionBeQuick8evaluateEi+0xb2>
  2e5b4c:	4b30      	ldr	r3, [pc, #192]	(2e5c10 <_ZN23MissionConditionBeQuick8evaluateEi+0xf4>)
  2e5b4e:	58e3      	ldr	r3, [r4, r3]
  2e5b50:	781b      	ldrb	r3, [r3, #0]
  2e5b52:	2b00      	cmp	r3, #0
  2e5b54:	d13b      	bne.n	2e5bce <_ZN23MissionConditionBeQuick8evaluateEi+0xb2>
  2e5b56:	6873      	ldr	r3, [r6, #4]
  2e5b58:	492e      	ldr	r1, [pc, #184]	(2e5c14 <_ZN23MissionConditionBeQuick8evaluateEi+0xf8>)
  2e5b5a:	4698      	mov	r8, r3
  2e5b5c:	ab04      	add	r3, sp, #16
  2e5b5e:	469a      	mov	sl, r3
  2e5b60:	4b2d      	ldr	r3, [pc, #180]	(2e5c18 <_ZN23MissionConditionBeQuick8evaluateEi+0xfc>)
  2e5b62:	4640      	mov	r0, r8
  2e5b64:	191b      	adds	r3, r3, r4
  2e5b66:	4699      	mov	r9, r3
  2e5b68:	f798 ee48 	blx	27e7fc <_stack+0x1fe7fc>
  2e5b6c:	21fa      	movs	r1, #250
  2e5b6e:	4683      	mov	fp, r0
  2e5b70:	0089      	lsls	r1, r1, #2
  2e5b72:	4640      	mov	r0, r8
  2e5b74:	f798 ee42 	blx	27e7fc <_stack+0x1fe7fc>
  2e5b78:	213c      	movs	r1, #60
  2e5b7a:	f799 e8da 	blx	27ed30 <_stack+0x1fed30>
  2e5b7e:	9103      	str	r1, [sp, #12]
  2e5b80:	21fa      	movs	r1, #250
  2e5b82:	4640      	mov	r0, r8
  2e5b84:	0089      	lsls	r1, r1, #2
  2e5b86:	f799 e8d4 	blx	27ed30 <_stack+0x1fed30>
  2e5b8a:	1c08      	adds	r0, r1, #0
  2e5b8c:	210a      	movs	r1, #10
  2e5b8e:	f798 ee36 	blx	27e7fc <_stack+0x1fe7fc>
  2e5b92:	4649      	mov	r1, r9
  2e5b94:	465a      	mov	r2, fp
  2e5b96:	9b03      	ldr	r3, [sp, #12]
  2e5b98:	9000      	str	r0, [sp, #0]
  2e5b9a:	4650      	mov	r0, sl
  2e5b9c:	f799 e9a0 	blx	27eee0 <_stack+0x1feee0>
  2e5ba0:	f070 f99c 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e5ba4:	2300      	movs	r3, #0
  2e5ba6:	2110      	movs	r1, #16
  2e5ba8:	4652      	mov	r2, sl
  2e5baa:	f06f f92d 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  2e5bae:	6873      	ldr	r3, [r6, #4]
  2e5bb0:	2001      	movs	r0, #1
  2e5bb2:	1bdf      	subs	r7, r3, r7
  2e5bb4:	6077      	str	r7, [r6, #4]
  2e5bb6:	5963      	ldr	r3, [r4, r5]
  2e5bb8:	9a07      	ldr	r2, [sp, #28]
  2e5bba:	681b      	ldr	r3, [r3, #0]
  2e5bbc:	429a      	cmp	r2, r3
  2e5bbe:	d121      	bne.n	2e5c04 <_ZN23MissionConditionBeQuick8evaluateEi+0xe8>
  2e5bc0:	b009      	add	sp, #36
  2e5bc2:	bc3c      	pop	{r2, r3, r4, r5}
  2e5bc4:	4690      	mov	r8, r2
  2e5bc6:	4699      	mov	r9, r3
  2e5bc8:	46a2      	mov	sl, r4
  2e5bca:	46ab      	mov	fp, r5
  2e5bcc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e5bce:	f070 f985 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e5bd2:	2110      	movs	r1, #16
  2e5bd4:	f06e feee 	bl	3549b4 <_ZNK11MenuManager7getTextENS_5eTextE>
  2e5bd8:	1c03      	adds	r3, r0, #0
  2e5bda:	2001      	movs	r0, #1
  2e5bdc:	2b00      	cmp	r3, #0
  2e5bde:	d0ea      	beq.n	2e5bb6 <_ZN23MissionConditionBeQuick8evaluateEi+0x9a>
  2e5be0:	f070 f97c 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e5be4:	2110      	movs	r1, #16
  2e5be6:	2200      	movs	r2, #0
  2e5be8:	2300      	movs	r3, #0
  2e5bea:	f06f f90d 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  2e5bee:	2001      	movs	r0, #1
  2e5bf0:	e7e1      	b.n	2e5bb6 <_ZN23MissionConditionBeQuick8evaluateEi+0x9a>
  2e5bf2:	f070 f973 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e5bf6:	2110      	movs	r1, #16
  2e5bf8:	2200      	movs	r2, #0
  2e5bfa:	2300      	movs	r3, #0
  2e5bfc:	f06f f904 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  2e5c00:	2000      	movs	r0, #0
  2e5c02:	e7d8      	b.n	2e5bb6 <_ZN23MissionConditionBeQuick8evaluateEi+0x9a>
  2e5c04:	f798 ee24 	blx	27e850 <_stack+0x1fe850>
  2e5c08:	0038e056 	.word	0x0038e056
  2e5c0c:	00002ec8 	.word	0x00002ec8
  2e5c10:	00000b18 	.word	0x00000b18
  2e5c14:	0000ea60 	.word	0x0000ea60
  2e5c18:	fff47ee4 	.word	0xfff47ee4
