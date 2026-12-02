/* _ZN13ScriptManager14suspendScriptsEv
 * ScriptManager::suspendScripts()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51700
 * Address: 0x00307aad  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51700
 * Status: analysis listing
 */

00307aac <_ZN13ScriptManager14suspendScriptsEv>:
  307aac:	b5f0      	push	{r4, r5, r6, r7, lr}
  307aae:	4647      	mov	r7, r8
  307ab0:	b480      	push	{r7}
  307ab2:	23be      	movs	r3, #190
  307ab4:	009b      	lsls	r3, r3, #2
  307ab6:	58c2      	ldr	r2, [r0, r3]
  307ab8:	1c05      	adds	r5, r0, #0
  307aba:	2a00      	cmp	r2, #0
  307abc:	dd19      	ble.n	307af2 <_ZN13ScriptManager14suspendScriptsEv+0x46>
  307abe:	26ba      	movs	r6, #186
  307ac0:	2400      	movs	r4, #0
  307ac2:	00b6      	lsls	r6, r6, #2
  307ac4:	4698      	mov	r8, r3
  307ac6:	e004      	b.n	307ad2 <_ZN13ScriptManager14suspendScriptsEv+0x26>
  307ac8:	4642      	mov	r2, r8
  307aca:	58ab      	ldr	r3, [r5, r2]
  307acc:	3401      	adds	r4, #1
  307ace:	42a3      	cmp	r3, r4
  307ad0:	dd0f      	ble.n	307af2 <_ZN13ScriptManager14suspendScriptsEv+0x46>
  307ad2:	59ab      	ldr	r3, [r5, r6]
  307ad4:	00a7      	lsls	r7, r4, #2
  307ad6:	59d8      	ldr	r0, [r3, r7]
  307ad8:	f7e0 f842 	bl	2e7b60 <_ZNK6Script8getStateEv>
  307adc:	2802      	cmp	r0, #2
  307ade:	d1f3      	bne.n	307ac8 <_ZN13ScriptManager14suspendScriptsEv+0x1c>
  307ae0:	59ab      	ldr	r3, [r5, r6]
  307ae2:	3401      	adds	r4, #1
  307ae4:	59d8      	ldr	r0, [r3, r7]
  307ae6:	f7e0 f82b 	bl	2e7b40 <_ZN6Script7suspendEv>
  307aea:	4642      	mov	r2, r8
  307aec:	58ab      	ldr	r3, [r5, r2]
  307aee:	42a3      	cmp	r3, r4
  307af0:	dcef      	bgt.n	307ad2 <_ZN13ScriptManager14suspendScriptsEv+0x26>
  307af2:	bc04      	pop	{r2}
  307af4:	4690      	mov	r8, r2
  307af6:	bdf0      	pop	{r4, r5, r6, r7, pc}
