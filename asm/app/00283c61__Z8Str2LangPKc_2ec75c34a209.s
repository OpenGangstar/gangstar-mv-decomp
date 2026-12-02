/* _Z8Str2LangPKc
 * Str2Lang(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61126
 * Address: 0x00283c61  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Str2Lang
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61126
 * Status: analysis listing
 */

00283c60 <_Z8Str2LangPKc>:
  283c60:	b570      	push	{r4, r5, r6, lr}
  283c62:	4b0c      	ldr	r3, [pc, #48]	(283c94 <_Z8Str2LangPKc+0x34>)
  283c64:	4a0c      	ldr	r2, [pc, #48]	(283c98 <_Z8Str2LangPKc+0x38>)
  283c66:	1c06      	adds	r6, r0, #0
  283c68:	447b      	add	r3, pc
  283c6a:	589d      	ldr	r5, [r3, r2]
  283c6c:	6829      	ldr	r1, [r5, #0]
  283c6e:	2900      	cmp	r1, #0
  283c70:	d00d      	beq.n	283c8e <_Z8Str2LangPKc+0x2e>
  283c72:	3504      	adds	r5, #4
  283c74:	2400      	movs	r4, #0
  283c76:	e003      	b.n	283c80 <_Z8Str2LangPKc+0x20>
  283c78:	cd02      	ldmia	r5!, {r1}
  283c7a:	3401      	adds	r4, #1
  283c7c:	2900      	cmp	r1, #0
  283c7e:	d006      	beq.n	283c8e <_Z8Str2LangPKc+0x2e>
  283c80:	1c30      	adds	r0, r6, #0
  283c82:	f7fa efa8 	blx	27ebd4 <_stack+0x1febd4>
  283c86:	2800      	cmp	r0, #0
  283c88:	d1f6      	bne.n	283c78 <_Z8Str2LangPKc+0x18>
  283c8a:	1c20      	adds	r0, r4, #0
  283c8c:	e000      	b.n	283c90 <_Z8Str2LangPKc+0x30>
  283c8e:	2000      	movs	r0, #0
  283c90:	bd70      	pop	{r4, r5, r6, pc}
  283c92:	46c0      	nop			(mov r8, r8)
  283c94:	003eff1c 	.word	0x003eff1c
  283c98:	00000da8 	.word	0x00000da8
