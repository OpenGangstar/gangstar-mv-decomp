/* _ZN19CCustomSceneManagerC2EPN6glitch5video12IVideoDriverERKN5boost13intrusive_ptrINS0_2io11IFileSystemEEEPNS0_3gui14ICursorControlEPNS0_5scene10IMeshCacheEPNSB_15IGUIEnvironmentE
 * CCustomSceneManager::CCustomSceneManager(glitch::video::IVideoDriver*, boost::intrusive_ptr<glitch::io::IFileSystem> const&, glitch::gui::ICursorControl*, glitch::scene::IMeshCache*, glitch::gui::IGUIEnvironment*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48384
 * Address: 0x002d76e9  Size: 0x5a
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomSceneManager
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48384
 * Status: analysis listing
 */

002d76e8 <_ZN19CCustomSceneManagerC2EPN6glitch5video12IVideoDriverERKN5boost13intrusive_ptrINS0_2io11IFileSystemEEEPNS0_3gui14ICursorControlEPNS0_5scene10IMeshCacheEPNSB_15IGUIEnvironmentE>:
  2d76e8:	b530      	push	{r4, r5, lr}
  2d76ea:	b085      	sub	sp, #20
  2d76ec:	1c04      	adds	r4, r0, #0
  2d76ee:	9808      	ldr	r0, [sp, #32]
  2d76f0:	1c0d      	adds	r5, r1, #0
  2d76f2:	3104      	adds	r1, #4
  2d76f4:	9000      	str	r0, [sp, #0]
  2d76f6:	9809      	ldr	r0, [sp, #36]
  2d76f8:	9001      	str	r0, [sp, #4]
  2d76fa:	980a      	ldr	r0, [sp, #40]
  2d76fc:	9002      	str	r0, [sp, #8]
  2d76fe:	1c20      	adds	r0, r4, #0
  2d7700:	f105 f85e 	bl	3dc7c0 <_ZN6glitch5scene13CSceneManagerC2EPNS_5video12IVideoDriverERKN5boost13intrusive_ptrINS_2io11IFileSystemEEEPNS_3gui14ICursorControlEPNS0_10IMeshCacheEPNSC_15IGUIEnvironmentE>
  2d7704:	682b      	ldr	r3, [r5, #0]
  2d7706:	b005      	add	sp, #20
  2d7708:	1c20      	adds	r0, r4, #0
  2d770a:	6023      	str	r3, [r4, #0]
  2d770c:	3b1c      	subs	r3, #28
  2d770e:	692a      	ldr	r2, [r5, #16]
  2d7710:	681b      	ldr	r3, [r3, #0]
  2d7712:	50e2      	str	r2, [r4, r3]
  2d7714:	6823      	ldr	r3, [r4, #0]
  2d7716:	696a      	ldr	r2, [r5, #20]
  2d7718:	3b0c      	subs	r3, #12
  2d771a:	681b      	ldr	r3, [r3, #0]
  2d771c:	50e2      	str	r2, [r4, r3]
  2d771e:	23a6      	movs	r3, #166
  2d7720:	2200      	movs	r2, #0
  2d7722:	009b      	lsls	r3, r3, #2
  2d7724:	50e2      	str	r2, [r4, r3]
  2d7726:	23a7      	movs	r3, #167
  2d7728:	009b      	lsls	r3, r3, #2
  2d772a:	50e2      	str	r2, [r4, r3]
  2d772c:	23a8      	movs	r3, #168
  2d772e:	009b      	lsls	r3, r3, #2
  2d7730:	50e2      	str	r2, [r4, r3]
  2d7732:	23a3      	movs	r3, #163
  2d7734:	2200      	movs	r2, #0
  2d7736:	009b      	lsls	r3, r3, #2
  2d7738:	50e2      	str	r2, [r4, r3]
  2d773a:	23a5      	movs	r3, #165
  2d773c:	009b      	lsls	r3, r3, #2
  2d773e:	50e2      	str	r2, [r4, r3]
  2d7740:	bd30      	pop	{r4, r5, pc}
