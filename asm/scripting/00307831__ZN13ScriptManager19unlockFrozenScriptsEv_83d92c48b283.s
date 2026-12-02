/* _ZN13ScriptManager19unlockFrozenScriptsEv
 * ScriptManager::unlockFrozenScripts()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50870
 * Address: 0x00307831  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50870
 * Status: analysis listing
 */

00307830 <_ZN13ScriptManager19unlockFrozenScriptsEv>:
  307830:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  307832:	4657      	mov	r7, sl
  307834:	4646      	mov	r6, r8
  307836:	b4c0      	push	{r6, r7}
  307838:	4b18      	ldr	r3, [pc, #96]	(30789c <_ZN13ScriptManager19unlockFrozenScriptsEv+0x6c>)
  30783a:	4a19      	ldr	r2, [pc, #100]	(3078a0 <_ZN13ScriptManager19unlockFrozenScriptsEv+0x70>)
  30783c:	1c05      	adds	r5, r0, #0
  30783e:	447b      	add	r3, pc
  307840:	589b      	ldr	r3, [r3, r2]
  307842:	681a      	ldr	r2, [r3, #0]
  307844:	4b17      	ldr	r3, [pc, #92]	(3078a4 <_ZN13ScriptManager19unlockFrozenScriptsEv+0x74>)
  307846:	58d3      	ldr	r3, [r2, r3]
  307848:	469a      	mov	sl, r3
  30784a:	23be      	movs	r3, #190
  30784c:	009b      	lsls	r3, r3, #2
  30784e:	58c2      	ldr	r2, [r0, r3]
  307850:	2a00      	cmp	r2, #0
  307852:	dd1f      	ble.n	307894 <_ZN13ScriptManager19unlockFrozenScriptsEv+0x64>
  307854:	26ba      	movs	r6, #186
  307856:	2400      	movs	r4, #0
  307858:	00b6      	lsls	r6, r6, #2
  30785a:	4698      	mov	r8, r3
  30785c:	e004      	b.n	307868 <_ZN13ScriptManager19unlockFrozenScriptsEv+0x38>
  30785e:	4642      	mov	r2, r8
  307860:	58ab      	ldr	r3, [r5, r2]
  307862:	3401      	adds	r4, #1
  307864:	42a3      	cmp	r3, r4
  307866:	dd15      	ble.n	307894 <_ZN13ScriptManager19unlockFrozenScriptsEv+0x64>
  307868:	59ab      	ldr	r3, [r5, r6]
  30786a:	00a7      	lsls	r7, r4, #2
  30786c:	59d8      	ldr	r0, [r3, r7]
  30786e:	f7e0 f977 	bl	2e7b60 <_ZNK6Script8getStateEv>
  307872:	2801      	cmp	r0, #1
  307874:	d1f3      	bne.n	30785e <_ZN13ScriptManager19unlockFrozenScriptsEv+0x2e>
  307876:	59ab      	ldr	r3, [r5, r6]
  307878:	59d8      	ldr	r0, [r3, r7]
  30787a:	6a03      	ldr	r3, [r0, #32]
  30787c:	4553      	cmp	r3, sl
  30787e:	d1ee      	bne.n	30785e <_ZN13ScriptManager19unlockFrozenScriptsEv+0x2e>
  307880:	2201      	movs	r2, #1
  307882:	4252      	negs	r2, r2
  307884:	2102      	movs	r1, #2
  307886:	f7e0 f93b 	bl	2e7b00 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  30788a:	4642      	mov	r2, r8
  30788c:	58ab      	ldr	r3, [r5, r2]
  30788e:	3401      	adds	r4, #1
  307890:	42a3      	cmp	r3, r4
  307892:	dce9      	bgt.n	307868 <_ZN13ScriptManager19unlockFrozenScriptsEv+0x38>
  307894:	bc0c      	pop	{r2, r3}
  307896:	4690      	mov	r8, r2
  307898:	469a      	mov	sl, r3
  30789a:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  30789c:	0036c346 	.word	0x0036c346
  3078a0:	00002844 	.word	0x00002844
  3078a4:	00000754 	.word	0x00000754
