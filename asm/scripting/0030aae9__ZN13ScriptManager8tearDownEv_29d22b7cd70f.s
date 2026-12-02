/* _ZN13ScriptManager8tearDownEv
 * ScriptManager::tearDown()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64583
 * Address: 0x0030aae9  Size: 0x100
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64583
 * Status: analysis listing
 */

0030aae8 <_ZN13ScriptManager8tearDownEv>:
  30aae8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  30aaea:	465f      	mov	r7, fp
  30aaec:	4656      	mov	r6, sl
  30aaee:	464d      	mov	r5, r9
  30aaf0:	4644      	mov	r4, r8
  30aaf2:	b4f0      	push	{r4, r5, r6, r7}
  30aaf4:	4a3a      	ldr	r2, [pc, #232]	(30abe0 <_ZN13ScriptManager8tearDownEv+0xf8>)
  30aaf6:	4680      	mov	r8, r0
  30aaf8:	4693      	mov	fp, r2
  30aafa:	f7ff fd8b 	bl	30a614 <_ZN13ScriptManager6unloadEv>
  30aafe:	4643      	mov	r3, r8
  30ab00:	6ad8      	ldr	r0, [r3, #44]
  30ab02:	44fb      	add	fp, pc
  30ab04:	2800      	cmp	r0, #0
  30ab06:	d002      	beq.n	30ab0e <_ZN13ScriptManager8tearDownEv+0x26>
  30ab08:	6803      	ldr	r3, [r0, #0]
  30ab0a:	685b      	ldr	r3, [r3, #4]
  30ab0c:	4798      	blx	r3
  30ab0e:	4642      	mov	r2, r8
  30ab10:	6a94      	ldr	r4, [r2, #40]
  30ab12:	2300      	movs	r3, #0
  30ab14:	62d3      	str	r3, [r2, #44]
  30ab16:	2c00      	cmp	r4, #0
  30ab18:	d005      	beq.n	30ab26 <_ZN13ScriptManager8tearDownEv+0x3e>
  30ab1a:	1c20      	adds	r0, r4, #0
  30ab1c:	f058 facc 	bl	3630b8 <_ZN10AnimObjectD1Ev>
  30ab20:	1c20      	adds	r0, r4, #0
  30ab22:	f776 fc7f 	bl	281424 <_ZdlPv>
  30ab26:	4642      	mov	r2, r8
  30ab28:	6a54      	ldr	r4, [r2, #36]
  30ab2a:	2300      	movs	r3, #0
  30ab2c:	6293      	str	r3, [r2, #40]
  30ab2e:	2c00      	cmp	r4, #0
  30ab30:	d005      	beq.n	30ab3e <_ZN13ScriptManager8tearDownEv+0x56>
  30ab32:	1c20      	adds	r0, r4, #0
  30ab34:	f058 fac0 	bl	3630b8 <_ZN10AnimObjectD1Ev>
  30ab38:	1c20      	adds	r0, r4, #0
  30ab3a:	f776 fc73 	bl	281424 <_ZdlPv>
  30ab3e:	4642      	mov	r2, r8
  30ab40:	69d0      	ldr	r0, [r2, #28]
  30ab42:	2300      	movs	r3, #0
  30ab44:	6253      	str	r3, [r2, #36]
  30ab46:	2800      	cmp	r0, #0
  30ab48:	d002      	beq.n	30ab50 <_ZN13ScriptManager8tearDownEv+0x68>
  30ab4a:	6803      	ldr	r3, [r0, #0]
  30ab4c:	685b      	ldr	r3, [r3, #4]
  30ab4e:	4798      	blx	r3
  30ab50:	4642      	mov	r2, r8
  30ab52:	6a10      	ldr	r0, [r2, #32]
  30ab54:	2300      	movs	r3, #0
  30ab56:	61d3      	str	r3, [r2, #28]
  30ab58:	2800      	cmp	r0, #0
  30ab5a:	d002      	beq.n	30ab62 <_ZN13ScriptManager8tearDownEv+0x7a>
  30ab5c:	6803      	ldr	r3, [r0, #0]
  30ab5e:	685b      	ldr	r3, [r3, #4]
  30ab60:	4798      	blx	r3
  30ab62:	2300      	movs	r3, #0
  30ab64:	4642      	mov	r2, r8
  30ab66:	6213      	str	r3, [r2, #32]
  30ab68:	23ba      	movs	r3, #186
  30ab6a:	009b      	lsls	r3, r3, #2
  30ab6c:	2200      	movs	r2, #0
  30ab6e:	1c1e      	adds	r6, r3, #0
  30ab70:	4446      	add	r6, r8
  30ab72:	4691      	mov	r9, r2
  30ab74:	4692      	mov	sl, r2
  30ab76:	6830      	ldr	r0, [r6, #0]
  30ab78:	2800      	cmp	r0, #0
  30ab7a:	d01d      	beq.n	30abb8 <_ZN13ScriptManager8tearDownEv+0xd0>
  30ab7c:	6933      	ldr	r3, [r6, #16]
  30ab7e:	2b00      	cmp	r3, #0
  30ab80:	dd16      	ble.n	30abb0 <_ZN13ScriptManager8tearDownEv+0xc8>
  30ab82:	2700      	movs	r7, #0
  30ab84:	e000      	b.n	30ab88 <_ZN13ScriptManager8tearDownEv+0xa0>
  30ab86:	6830      	ldr	r0, [r6, #0]
  30ab88:	00bd      	lsls	r5, r7, #2
  30ab8a:	1945      	adds	r5, r0, r5
  30ab8c:	682c      	ldr	r4, [r5, #0]
  30ab8e:	2c00      	cmp	r4, #0
  30ab90:	d005      	beq.n	30ab9e <_ZN13ScriptManager8tearDownEv+0xb6>
  30ab92:	1c20      	adds	r0, r4, #0
  30ab94:	f7dd fa6e 	bl	2e8074 <_ZN6ScriptD1Ev>
  30ab98:	1c20      	adds	r0, r4, #0
  30ab9a:	f776 fc43 	bl	281424 <_ZdlPv>
  30ab9e:	4653      	mov	r3, sl
  30aba0:	602b      	str	r3, [r5, #0]
  30aba2:	6933      	ldr	r3, [r6, #16]
  30aba4:	3701      	adds	r7, #1
  30aba6:	42bb      	cmp	r3, r7
  30aba8:	dced      	bgt.n	30ab86 <_ZN13ScriptManager8tearDownEv+0x9e>
  30abaa:	6830      	ldr	r0, [r6, #0]
  30abac:	2800      	cmp	r0, #0
  30abae:	d001      	beq.n	30abb4 <_ZN13ScriptManager8tearDownEv+0xcc>
  30abb0:	f776 fc32 	bl	281418 <_ZdaPv>
  30abb4:	4652      	mov	r2, sl
  30abb6:	6032      	str	r2, [r6, #0]
  30abb8:	2301      	movs	r3, #1
  30abba:	4499      	add	r9, r3
  30abbc:	464a      	mov	r2, r9
  30abbe:	3604      	adds	r6, #4
  30abc0:	2a02      	cmp	r2, #2
  30abc2:	d1d8      	bne.n	30ab76 <_ZN13ScriptManager8tearDownEv+0x8e>
  30abc4:	4b07      	ldr	r3, [pc, #28]	(30abe4 <_ZN13ScriptManager8tearDownEv+0xfc>)
  30abc6:	465a      	mov	r2, fp
  30abc8:	210d      	movs	r1, #13
  30abca:	58d3      	ldr	r3, [r2, r3]
  30abcc:	4642      	mov	r2, r8
  30abce:	6818      	ldr	r0, [r3, #0]
  30abd0:	f065 feba 	bl	370948 <_ZN12EventManager6detachEiP14IEventReceiver>
  30abd4:	bc3c      	pop	{r2, r3, r4, r5}
  30abd6:	4690      	mov	r8, r2
  30abd8:	4699      	mov	r9, r3
  30abda:	46a2      	mov	sl, r4
  30abdc:	46ab      	mov	fp, r5
  30abde:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  30abe0:	00369082 	.word	0x00369082
  30abe4:	00000504 	.word	0x00000504
