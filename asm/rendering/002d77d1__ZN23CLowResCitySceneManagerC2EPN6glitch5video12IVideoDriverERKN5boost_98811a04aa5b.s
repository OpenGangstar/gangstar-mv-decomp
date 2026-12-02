/* _ZN23CLowResCitySceneManagerC2EPN6glitch5video12IVideoDriverERKN5boost13intrusive_ptrINS0_2io11IFileSystemEEEPNS0_3gui14ICursorControlEPNS0_5scene10IMeshCacheEPNSB_15IGUIEnvironmentE
 * CLowResCitySceneManager::CLowResCitySceneManager(glitch::video::IVideoDriver*, boost::intrusive_ptr<glitch::io::IFileSystem> const&, glitch::gui::ICursorControl*, glitch::scene::IMeshCache*, glitch::gui::IGUIEnvironment*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53606
 * Address: 0x002d77d1  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLowResCitySceneManager
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53606
 * Status: analysis listing
 */

002d77d0 <_ZN23CLowResCitySceneManagerC2EPN6glitch5video12IVideoDriverERKN5boost13intrusive_ptrINS0_2io11IFileSystemEEEPNS0_3gui14ICursorControlEPNS0_5scene10IMeshCacheEPNSB_15IGUIEnvironmentE>:
  2d77d0:	b530      	push	{r4, r5, lr}
  2d77d2:	b085      	sub	sp, #20
  2d77d4:	1c04      	adds	r4, r0, #0
  2d77d6:	9808      	ldr	r0, [sp, #32]
  2d77d8:	1c0d      	adds	r5, r1, #0
  2d77da:	3104      	adds	r1, #4
  2d77dc:	9000      	str	r0, [sp, #0]
  2d77de:	9809      	ldr	r0, [sp, #36]
  2d77e0:	9001      	str	r0, [sp, #4]
  2d77e2:	980a      	ldr	r0, [sp, #40]
  2d77e4:	9002      	str	r0, [sp, #8]
  2d77e6:	1c20      	adds	r0, r4, #0
  2d77e8:	f7ff ff7e 	bl	2d76e8 <_ZN19CCustomSceneManagerC2EPN6glitch5video12IVideoDriverERKN5boost13intrusive_ptrINS0_2io11IFileSystemEEEPNS0_3gui14ICursorControlEPNS0_5scene10IMeshCacheEPNSB_15IGUIEnvironmentE>
  2d77ec:	682b      	ldr	r3, [r5, #0]
  2d77ee:	b005      	add	sp, #20
  2d77f0:	1c20      	adds	r0, r4, #0
  2d77f2:	6023      	str	r3, [r4, #0]
  2d77f4:	3b1c      	subs	r3, #28
  2d77f6:	69ea      	ldr	r2, [r5, #28]
  2d77f8:	681b      	ldr	r3, [r3, #0]
  2d77fa:	50e2      	str	r2, [r4, r3]
  2d77fc:	6823      	ldr	r3, [r4, #0]
  2d77fe:	6a2a      	ldr	r2, [r5, #32]
  2d7800:	3b0c      	subs	r3, #12
  2d7802:	681b      	ldr	r3, [r3, #0]
  2d7804:	50e2      	str	r2, [r4, r3]
  2d7806:	23aa      	movs	r3, #170
  2d7808:	2200      	movs	r2, #0
  2d780a:	009b      	lsls	r3, r3, #2
  2d780c:	50e2      	str	r2, [r4, r3]
  2d780e:	23ab      	movs	r3, #171
  2d7810:	009b      	lsls	r3, r3, #2
  2d7812:	50e2      	str	r2, [r4, r3]
  2d7814:	23ac      	movs	r3, #172
  2d7816:	009b      	lsls	r3, r3, #2
  2d7818:	50e2      	str	r2, [r4, r3]
  2d781a:	4a02      	ldr	r2, [pc, #8]	(2d7824 <_ZN23CLowResCitySceneManagerC2EPN6glitch5video12IVideoDriverERKN5boost13intrusive_ptrINS0_2io11IFileSystemEEEPNS0_3gui14ICursorControlEPNS0_5scene10IMeshCacheEPNSB_15IGUIEnvironmentE+0x54>)
  2d781c:	23ad      	movs	r3, #173
  2d781e:	009b      	lsls	r3, r3, #2
  2d7820:	50e2      	str	r2, [r4, r3]
  2d7822:	bd30      	pop	{r4, r5, pc}
  2d7824:	469c4000 	.word	0x469c4000
