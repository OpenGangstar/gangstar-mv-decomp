/* _ZN13ScriptManager11showLoadingEv
 * ScriptManager::showLoading()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50966
 * Address: 0x003074e9  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50966
 * Status: analysis listing
 */

003074e8 <_ZN13ScriptManager11showLoadingEv>:
  3074e8:	b510      	push	{r4, lr}
  3074ea:	4b08      	ldr	r3, [pc, #32]	(30750c <_ZN13ScriptManager11showLoadingEv+0x24>)
  3074ec:	4a08      	ldr	r2, [pc, #32]	(307510 <_ZN13ScriptManager11showLoadingEv+0x28>)
  3074ee:	447b      	add	r3, pc
  3074f0:	589b      	ldr	r3, [r3, r2]
  3074f2:	781b      	ldrb	r3, [r3, #0]
  3074f4:	2b00      	cmp	r3, #0
  3074f6:	d107      	bne.n	307508 <_ZN13ScriptManager11showLoadingEv+0x20>
  3074f8:	f04e fcf0 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  3074fc:	22c0      	movs	r2, #192
  3074fe:	2116      	movs	r1, #22
  307500:	01d2      	lsls	r2, r2, #7
  307502:	2300      	movs	r3, #0
  307504:	f04d feb6 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  307508:	bd10      	pop	{r4, pc}
  30750a:	46c0      	nop			(mov r8, r8)
  30750c:	0036c696 	.word	0x0036c696
  307510:	00003344 	.word	0x00003344
