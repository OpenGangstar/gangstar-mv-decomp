/* _ZN13ScriptManager18unlockStoryScriptsEv
 * ScriptManager::unlockStoryScripts()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65888
 * Address: 0x0030725d  Size: 0x56
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65888
 * Status: analysis listing
 */

0030725c <_ZN13ScriptManager18unlockStoryScriptsEv>:
  30725c:	b5f0      	push	{r4, r5, r6, r7, lr}
  30725e:	4647      	mov	r7, r8
  307260:	b480      	push	{r7}
  307262:	2380      	movs	r3, #128
  307264:	00db      	lsls	r3, r3, #3
  307266:	58c3      	ldr	r3, [r0, r3]
  307268:	1c05      	adds	r5, r0, #0
  30726a:	2b00      	cmp	r3, #0
  30726c:	d11a      	bne.n	3072a4 <_ZN13ScriptManager18unlockStoryScriptsEv+0x48>
  30726e:	23c0      	movs	r3, #192
  307270:	009b      	lsls	r3, r3, #2
  307272:	58c2      	ldr	r2, [r0, r3]
  307274:	2a00      	cmp	r2, #0
  307276:	dd12      	ble.n	30729e <_ZN13ScriptManager18unlockStoryScriptsEv+0x42>
  307278:	26c1      	movs	r6, #193
  30727a:	27ba      	movs	r7, #186
  30727c:	2400      	movs	r4, #0
  30727e:	00b6      	lsls	r6, r6, #2
  307280:	00bf      	lsls	r7, r7, #2
  307282:	4698      	mov	r8, r3
  307284:	59ab      	ldr	r3, [r5, r6]
  307286:	00a2      	lsls	r2, r4, #2
  307288:	3401      	adds	r4, #1
  30728a:	58d2      	ldr	r2, [r2, r3]
  30728c:	59eb      	ldr	r3, [r5, r7]
  30728e:	0092      	lsls	r2, r2, #2
  307290:	58d0      	ldr	r0, [r2, r3]
  307292:	f7e0 fca5 	bl	2e7be0 <_ZN6Script3runEv>
  307296:	4642      	mov	r2, r8
  307298:	58ab      	ldr	r3, [r5, r2]
  30729a:	42a3      	cmp	r3, r4
  30729c:	dcf2      	bgt.n	307284 <_ZN13ScriptManager18unlockStoryScriptsEv+0x28>
  30729e:	bc04      	pop	{r2}
  3072a0:	4690      	mov	r8, r2
  3072a2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3072a4:	213d      	movs	r1, #61
  3072a6:	2200      	movs	r2, #0
  3072a8:	f7ff fd3c 	bl	306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  3072ac:	f7e0 fc98 	bl	2e7be0 <_ZN6Script3runEv>
  3072b0:	e7f5      	b.n	30729e <_ZN13ScriptManager18unlockStoryScriptsEv+0x42>
