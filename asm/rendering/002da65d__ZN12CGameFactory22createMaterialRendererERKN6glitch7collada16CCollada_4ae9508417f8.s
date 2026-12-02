/* _ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE
 * CGameFactory::createMaterialRenderer(glitch::collada::CColladaDatabase const&, glitch::video::IVideoDriver*, glitch::collada::SEffect*, char const*, char const*, glitch::collada::CRootSceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65610
 * Address: 0x002da65d  Size: 0x154
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CGameFactory
 * Source file candidate: CGameFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65610
 * Status: analysis listing
 */

002da65c <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE>:
  2da65c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2da65e:	465f      	mov	r7, fp
  2da660:	4656      	mov	r6, sl
  2da662:	464d      	mov	r5, r9
  2da664:	4644      	mov	r4, r8
  2da666:	b4f0      	push	{r4, r5, r6, r7}
  2da668:	4c4a      	ldr	r4, [pc, #296]	(2da794 <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x138>)
  2da66a:	469b      	mov	fp, r3
  2da66c:	4b4a      	ldr	r3, [pc, #296]	(2da798 <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x13c>)
  2da66e:	b091      	sub	sp, #68
  2da670:	447c      	add	r4, pc
  2da672:	ae09      	add	r6, sp, #36
  2da674:	18e3      	adds	r3, r4, r3
  2da676:	9206      	str	r2, [sp, #24]
  2da678:	9105      	str	r1, [sp, #20]
  2da67a:	331c      	adds	r3, #28
  2da67c:	1c32      	adds	r2, r6, #0
  2da67e:	9d1a      	ldr	r5, [sp, #104]
  2da680:	4682      	mov	sl, r0
  2da682:	cb83      	ldmia	r3!, {r0, r1, r7}
  2da684:	c283      	stmia	r2!, {r0, r1, r7}
  2da686:	681b      	ldr	r3, [r3, #0]
  2da688:	2000      	movs	r0, #0
  2da68a:	4681      	mov	r9, r0
  2da68c:	6013      	str	r3, [r2, #0]
  2da68e:	68eb      	ldr	r3, [r5, #12]
  2da690:	689a      	ldr	r2, [r3, #8]
  2da692:	4b42      	ldr	r3, [pc, #264]	(2da79c <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x140>)
  2da694:	58e3      	ldr	r3, [r4, r3]
  2da696:	781b      	ldrb	r3, [r3, #0]
  2da698:	2b00      	cmp	r3, #0
  2da69a:	d003      	beq.n	2da6a4 <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x48>
  2da69c:	6d93      	ldr	r3, [r2, #88]
  2da69e:	031b      	lsls	r3, r3, #12
  2da6a0:	0fdb      	lsrs	r3, r3, #31
  2da6a2:	4699      	mov	r9, r3
  2da6a4:	6869      	ldr	r1, [r5, #4]
  2da6a6:	466a      	mov	r2, sp
  2da6a8:	3234      	adds	r2, #52
  2da6aa:	4688      	mov	r8, r1
  2da6ac:	9207      	str	r2, [sp, #28]
  2da6ae:	6837      	ldr	r7, [r6, #0]
  2da6b0:	4640      	mov	r0, r8
  2da6b2:	1c39      	adds	r1, r7, #0
  2da6b4:	f7a4 ecaa 	blx	27f00c <_stack+0x1ff00c>
  2da6b8:	2800      	cmp	r0, #0
  2da6ba:	d03b      	beq.n	2da734 <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0xd8>
  2da6bc:	2301      	movs	r3, #1
  2da6be:	4699      	mov	r9, r3
  2da6c0:	4937      	ldr	r1, [pc, #220]	(2da7a0 <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x144>)
  2da6c2:	4640      	mov	r0, r8
  2da6c4:	1861      	adds	r1, r4, r1
  2da6c6:	f7a4 eca2 	blx	27f00c <_stack+0x1ff00c>
  2da6ca:	2800      	cmp	r0, #0
  2da6cc:	d05d      	beq.n	2da78a <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x12e>
  2da6ce:	6928      	ldr	r0, [r5, #16]
  2da6d0:	2800      	cmp	r0, #0
  2da6d2:	dd0e      	ble.n	2da6f2 <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x96>
  2da6d4:	696e      	ldr	r6, [r5, #20]
  2da6d6:	68b3      	ldr	r3, [r6, #8]
  2da6d8:	2b02      	cmp	r3, #2
  2da6da:	d036      	beq.n	2da74a <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0xee>
  2da6dc:	2218      	movs	r2, #24
  2da6de:	2300      	movs	r3, #0
  2da6e0:	e004      	b.n	2da6ec <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x90>
  2da6e2:	18b1      	adds	r1, r6, r2
  2da6e4:	6889      	ldr	r1, [r1, #8]
  2da6e6:	3218      	adds	r2, #24
  2da6e8:	2902      	cmp	r1, #2
  2da6ea:	d02e      	beq.n	2da74a <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0xee>
  2da6ec:	3301      	adds	r3, #1
  2da6ee:	4283      	cmp	r3, r0
  2da6f0:	dbf7      	blt.n	2da6e2 <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x86>
  2da6f2:	9b1c      	ldr	r3, [sp, #112]
  2da6f4:	991b      	ldr	r1, [sp, #108]
  2da6f6:	ae0f      	add	r6, sp, #60
  2da6f8:	9302      	str	r3, [sp, #8]
  2da6fa:	9b1d      	ldr	r3, [sp, #116]
  2da6fc:	9101      	str	r1, [sp, #4]
  2da6fe:	9a06      	ldr	r2, [sp, #24]
  2da700:	9303      	str	r3, [sp, #12]
  2da702:	1c30      	adds	r0, r6, #0
  2da704:	465b      	mov	r3, fp
  2da706:	9905      	ldr	r1, [sp, #20]
  2da708:	9500      	str	r5, [sp, #0]
  2da70a:	f1ac f80d 	bl	486728 <_ZN6glitch7collada15CColladaFactory22createMaterialRendererERKNS0_16CColladaDatabaseEPNS_5video12IVideoDriverEPNS0_7SEffectEPKcSB_PNS0_14CRootSceneNodeE>
  2da70e:	9b0f      	ldr	r3, [sp, #60]
  2da710:	4652      	mov	r2, sl
  2da712:	6013      	str	r3, [r2, #0]
  2da714:	2b00      	cmp	r3, #0
  2da716:	d002      	beq.n	2da71e <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0xc2>
  2da718:	681a      	ldr	r2, [r3, #0]
  2da71a:	3201      	adds	r2, #1
  2da71c:	601a      	str	r2, [r3, #0]
  2da71e:	1c30      	adds	r0, r6, #0
  2da720:	f7a9 f9ce 	bl	283ac0 <_ZN5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEED1Ev>
  2da724:	b011      	add	sp, #68
  2da726:	4650      	mov	r0, sl
  2da728:	bc3c      	pop	{r2, r3, r4, r5}
  2da72a:	4690      	mov	r8, r2
  2da72c:	4699      	mov	r9, r3
  2da72e:	46a2      	mov	sl, r4
  2da730:	46ab      	mov	fp, r5
  2da732:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2da734:	981b      	ldr	r0, [sp, #108]
  2da736:	1c39      	adds	r1, r7, #0
  2da738:	f7a4 ec68 	blx	27f00c <_stack+0x1ff00c>
  2da73c:	2800      	cmp	r0, #0
  2da73e:	d1bd      	bne.n	2da6bc <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x60>
  2da740:	9b07      	ldr	r3, [sp, #28]
  2da742:	3604      	adds	r6, #4
  2da744:	42b3      	cmp	r3, r6
  2da746:	d1b2      	bne.n	2da6ae <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x52>
  2da748:	e7ba      	b.n	2da6c0 <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x64>
  2da74a:	4b16      	ldr	r3, [pc, #88]	(2da7a4 <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x148>)
  2da74c:	4916      	ldr	r1, [pc, #88]	(2da7a8 <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x14c>)
  2da74e:	9807      	ldr	r0, [sp, #28]
  2da750:	58e2      	ldr	r2, [r4, r3]
  2da752:	1861      	adds	r1, r4, r1
  2da754:	f192 fada 	bl	46cd0c <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  2da758:	4b14      	ldr	r3, [pc, #80]	(2da7ac <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x150>)
  2da75a:	2200      	movs	r2, #0
  2da75c:	ae0f      	add	r6, sp, #60
  2da75e:	18e3      	adds	r3, r4, r3
  2da760:	9200      	str	r2, [sp, #0]
  2da762:	1c30      	adds	r0, r6, #0
  2da764:	9907      	ldr	r1, [sp, #28]
  2da766:	465a      	mov	r2, fp
  2da768:	f19a fe00 	bl	47536c <_ZNK6glitch7collada16CColladaDatabase15constructEffectEPNS_5video12IVideoDriverEPKcPNS0_14CRootSceneNodeE>
  2da76c:	9b0f      	ldr	r3, [sp, #60]
  2da76e:	4650      	mov	r0, sl
  2da770:	6003      	str	r3, [r0, #0]
  2da772:	2b00      	cmp	r3, #0
  2da774:	d002      	beq.n	2da77c <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x120>
  2da776:	681a      	ldr	r2, [r3, #0]
  2da778:	3201      	adds	r2, #1
  2da77a:	601a      	str	r2, [r3, #0]
  2da77c:	1c30      	adds	r0, r6, #0
  2da77e:	f7a9 f99f 	bl	283ac0 <_ZN5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEED1Ev>
  2da782:	9807      	ldr	r0, [sp, #28]
  2da784:	f199 fc90 	bl	4740a8 <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  2da788:	e7cc      	b.n	2da724 <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0xc8>
  2da78a:	464f      	mov	r7, r9
  2da78c:	2f00      	cmp	r7, #0
  2da78e:	d1b0      	bne.n	2da6f2 <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x96>
  2da790:	e79d      	b.n	2da6ce <_ZN12CGameFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x72>
  2da792:	46c0      	nop			(mov r8, r8)
  2da794:	00399514 	.word	0x00399514
  2da798:	fffc9774 	.word	0xfffc9774
  2da79c:	00000bcc 	.word	0x00000bcc
  2da7a0:	fff4777c 	.word	0xfff4777c
  2da7a4:	00003310 	.word	0x00003310
  2da7a8:	fff45ff0 	.word	0xfff45ff0
  2da7ac:	fff47784 	.word	0xfff47784
