/* _Z23chapterIntroEndCallbackRKN7gameswf7fn_callE
 * chapterIntroEndCallback(gameswf::fn_call const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55278
 * Address: 0x003567e5  Size: 0x42
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:chapterIntroEndCallback
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55278
 * Status: analysis listing
 */

003567e4 <_Z23chapterIntroEndCallbackRKN7gameswf7fn_callE>:
  3567e4:	b510      	push	{r4, lr}
  3567e6:	f7ff fb79 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  3567ea:	2481      	movs	r4, #129
  3567ec:	00a4      	lsls	r4, r4, #2
  3567ee:	5903      	ldr	r3, [r0, r4]
  3567f0:	2b02      	cmp	r3, #2
  3567f2:	d009      	beq.n	356808 <_Z23chapterIntroEndCallbackRKN7gameswf7fn_callE+0x24>
  3567f4:	f7ff fb72 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  3567f8:	5903      	ldr	r3, [r0, r4]
  3567fa:	2b01      	cmp	r3, #1
  3567fc:	d00e      	beq.n	35681c <_Z23chapterIntroEndCallbackRKN7gameswf7fn_callE+0x38>
  3567fe:	f7ff fb6d 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  356802:	2301      	movs	r3, #1
  356804:	5103      	str	r3, [r0, r4]
  356806:	bd10      	pop	{r4, pc}
  356808:	f7ff fb68 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35680c:	2303      	movs	r3, #3
  35680e:	5103      	str	r3, [r0, r4]
  356810:	f7ff fb64 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  356814:	2101      	movs	r1, #1
  356816:	f7ff fe59 	bl	3564cc <_ZN11MenuManager11swapTextureEb>
  35681a:	e7f4      	b.n	356806 <_Z23chapterIntroEndCallbackRKN7gameswf7fn_callE+0x22>
  35681c:	f7ff fb5e 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  356820:	2302      	movs	r3, #2
  356822:	5103      	str	r3, [r0, r4]
  356824:	e7ef      	b.n	356806 <_Z23chapterIntroEndCallbackRKN7gameswf7fn_callE+0x22>
