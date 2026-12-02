/* _ZN19CCustomSceneManager25getLowResCitySceneManagerEv
 * CCustomSceneManager::getLowResCitySceneManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48817
 * Address: 0x002d7829  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomSceneManager
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48817
 * Status: analysis listing
 */

002d7828 <_ZN19CCustomSceneManager25getLowResCitySceneManagerEv>:
  2d7828:	b570      	push	{r4, r5, r6, lr}
  2d782a:	24a3      	movs	r4, #163
  2d782c:	00a4      	lsls	r4, r4, #2
  2d782e:	4b11      	ldr	r3, [pc, #68]	(2d7874 <_ZN19CCustomSceneManager25getLowResCitySceneManagerEv+0x4c>)
  2d7830:	5902      	ldr	r2, [r0, r4]
  2d7832:	b082      	sub	sp, #8
  2d7834:	447b      	add	r3, pc
  2d7836:	1c05      	adds	r5, r0, #0
  2d7838:	1e16      	subs	r6, r2, #0
  2d783a:	d002      	beq.n	2d7842 <_ZN19CCustomSceneManager25getLowResCitySceneManagerEv+0x1a>
  2d783c:	b002      	add	sp, #8
  2d783e:	1c30      	adds	r0, r6, #0
  2d7840:	bd70      	pop	{r4, r5, r6, pc}
  2d7842:	490d      	ldr	r1, [pc, #52]	(2d7878 <_ZN19CCustomSceneManager25getLowResCitySceneManagerEv+0x50>)
  2d7844:	20b0      	movs	r0, #176
  2d7846:	3252      	adds	r2, #82
  2d7848:	1859      	adds	r1, r3, r1
  2d784a:	32ff      	adds	r2, #255
  2d784c:	2301      	movs	r3, #1
  2d784e:	0080      	lsls	r0, r0, #2
  2d7850:	f7a9 fe66 	bl	281520 <_Z11CustomAllocjPKcii>
  2d7854:	1c06      	adds	r6, r0, #0
  2d7856:	20b8      	movs	r0, #184
  2d7858:	0040      	lsls	r0, r0, #1
  2d785a:	5828      	ldr	r0, [r5, r0]
  2d785c:	1c2a      	adds	r2, r5, #0
  2d785e:	6969      	ldr	r1, [r5, #20]
  2d7860:	9000      	str	r0, [sp, #0]
  2d7862:	6a68      	ldr	r0, [r5, #36]
  2d7864:	3220      	adds	r2, #32
  2d7866:	6aab      	ldr	r3, [r5, #40]
  2d7868:	9001      	str	r0, [sp, #4]
  2d786a:	1c30      	adds	r0, r6, #0
  2d786c:	f7ff ff6a 	bl	2d7744 <_ZN23CLowResCitySceneManagerC1EPN6glitch5video12IVideoDriverERKN5boost13intrusive_ptrINS0_2io11IFileSystemEEEPNS0_3gui14ICursorControlEPNS0_5scene10IMeshCacheEPNSB_15IGUIEnvironmentE>
  2d7870:	512e      	str	r6, [r5, r4]
  2d7872:	e7e3      	b.n	2d783c <_ZN19CCustomSceneManager25getLowResCitySceneManagerEv+0x14>
  2d7874:	0039c350 	.word	0x0039c350
  2d7878:	fff476c4 	.word	0xfff476c4
