/* _ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi
 * ScriptManager::freezeRunningScripts(Script const*, Player::eContext, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70802
 * Address: 0x00307af9  Size: 0x90
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70802
 * Status: analysis listing
 */

00307af8 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi>:
  307af8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  307afa:	465f      	mov	r7, fp
  307afc:	4656      	mov	r6, sl
  307afe:	464d      	mov	r5, r9
  307b00:	4644      	mov	r4, r8
  307b02:	b4f0      	push	{r4, r5, r6, r7}
  307b04:	4c1d      	ldr	r4, [pc, #116]	(307b7c <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi+0x84>)
  307b06:	469b      	mov	fp, r3
  307b08:	4b1d      	ldr	r3, [pc, #116]	(307b80 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi+0x88>)
  307b0a:	447c      	add	r4, pc
  307b0c:	1c05      	adds	r5, r0, #0
  307b0e:	58e3      	ldr	r3, [r4, r3]
  307b10:	468a      	mov	sl, r1
  307b12:	4691      	mov	r9, r2
  307b14:	681b      	ldr	r3, [r3, #0]
  307b16:	2b00      	cmp	r3, #0
  307b18:	d001      	beq.n	307b1e <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi+0x26>
  307b1a:	3201      	adds	r2, #1
  307b1c:	d02a      	beq.n	307b74 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi+0x7c>
  307b1e:	23be      	movs	r3, #190
  307b20:	009b      	lsls	r3, r3, #2
  307b22:	58ea      	ldr	r2, [r5, r3]
  307b24:	2a00      	cmp	r2, #0
  307b26:	dd1f      	ble.n	307b68 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi+0x70>
  307b28:	26ba      	movs	r6, #186
  307b2a:	2400      	movs	r4, #0
  307b2c:	00b6      	lsls	r6, r6, #2
  307b2e:	4698      	mov	r8, r3
  307b30:	e004      	b.n	307b3c <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi+0x44>
  307b32:	4642      	mov	r2, r8
  307b34:	58ab      	ldr	r3, [r5, r2]
  307b36:	3401      	adds	r4, #1
  307b38:	42a3      	cmp	r3, r4
  307b3a:	dd15      	ble.n	307b68 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi+0x70>
  307b3c:	59ab      	ldr	r3, [r5, r6]
  307b3e:	00a7      	lsls	r7, r4, #2
  307b40:	59d8      	ldr	r0, [r3, r7]
  307b42:	4550      	cmp	r0, sl
  307b44:	d0f5      	beq.n	307b32 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi+0x3a>
  307b46:	f7e0 f80b 	bl	2e7b60 <_ZNK6Script8getStateEv>
  307b4a:	2802      	cmp	r0, #2
  307b4c:	d1f1      	bne.n	307b32 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi+0x3a>
  307b4e:	59ab      	ldr	r3, [r5, r6]
  307b50:	59d8      	ldr	r0, [r3, r7]
  307b52:	6a03      	ldr	r3, [r0, #32]
  307b54:	454b      	cmp	r3, r9
  307b56:	d1ec      	bne.n	307b32 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi+0x3a>
  307b58:	4659      	mov	r1, fp
  307b5a:	f7e0 f835 	bl	2e7bc8 <_ZN6Script6freezeEi>
  307b5e:	4642      	mov	r2, r8
  307b60:	58ab      	ldr	r3, [r5, r2]
  307b62:	3401      	adds	r4, #1
  307b64:	42a3      	cmp	r3, r4
  307b66:	dce9      	bgt.n	307b3c <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi+0x44>
  307b68:	bc3c      	pop	{r2, r3, r4, r5}
  307b6a:	4690      	mov	r8, r2
  307b6c:	4699      	mov	r9, r3
  307b6e:	46a2      	mov	sl, r4
  307b70:	46ab      	mov	fp, r5
  307b72:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  307b74:	4a03      	ldr	r2, [pc, #12]	(307b84 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi+0x8c>)
  307b76:	589a      	ldr	r2, [r3, r2]
  307b78:	4691      	mov	r9, r2
  307b7a:	e7d0      	b.n	307b1e <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi+0x26>
  307b7c:	0036c07a 	.word	0x0036c07a
  307b80:	00002844 	.word	0x00002844
  307b84:	00000754 	.word	0x00000754
