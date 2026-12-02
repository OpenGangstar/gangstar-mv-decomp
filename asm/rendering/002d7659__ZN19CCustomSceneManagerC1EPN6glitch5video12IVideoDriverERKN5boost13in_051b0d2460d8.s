/* _ZN19CCustomSceneManagerC1EPN6glitch5video12IVideoDriverERKN5boost13intrusive_ptrINS0_2io11IFileSystemEEEPNS0_3gui14ICursorControlEPNS0_5scene10IMeshCacheEPNSB_15IGUIEnvironmentE
 * CCustomSceneManager::CCustomSceneManager(glitch::video::IVideoDriver*, boost::intrusive_ptr<glitch::io::IFileSystem> const&, glitch::gui::ICursorControl*, glitch::scene::IMeshCache*, glitch::gui::IGUIEnvironment*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61389
 * Address: 0x002d7659  Size: 0x90
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomSceneManager
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61389
 * Status: analysis listing
 */

002d7658 <_ZN19CCustomSceneManagerC1EPN6glitch5video12IVideoDriverERKN5boost13intrusive_ptrINS0_2io11IFileSystemEEEPNS0_3gui14ICursorControlEPNS0_5scene10IMeshCacheEPNSB_15IGUIEnvironmentE>:
  2d7658:	b5f0      	push	{r4, r5, r6, r7, lr}
  2d765a:	1c17      	adds	r7, r2, #0
  2d765c:	22aa      	movs	r2, #170
  2d765e:	468c      	mov	ip, r1
  2d7660:	0092      	lsls	r2, r2, #2
  2d7662:	2101      	movs	r1, #1
  2d7664:	4d1c      	ldr	r5, [pc, #112]	(2d76d8 <_ZN19CCustomSceneManagerC1EPN6glitch5video12IVideoDriverERKN5boost13intrusive_ptrINS0_2io11IFileSystemEEEPNS0_3gui14ICursorControlEPNS0_5scene10IMeshCacheEPNSB_15IGUIEnvironmentE+0x80>)
  2d7666:	5081      	str	r1, [r0, r2]
  2d7668:	4a1c      	ldr	r2, [pc, #112]	(2d76dc <_ZN19CCustomSceneManagerC1EPN6glitch5video12IVideoDriverERKN5boost13intrusive_ptrINS0_2io11IFileSystemEEEPNS0_3gui14ICursorControlEPNS0_5scene10IMeshCacheEPNSB_15IGUIEnvironmentE+0x84>)
  2d766a:	447d      	add	r5, pc
  2d766c:	26a9      	movs	r6, #169
  2d766e:	58aa      	ldr	r2, [r5, r2]
  2d7670:	00b6      	lsls	r6, r6, #2
  2d7672:	b085      	sub	sp, #20
  2d7674:	3208      	adds	r2, #8
  2d7676:	5182      	str	r2, [r0, r6]
  2d7678:	4a19      	ldr	r2, [pc, #100]	(2d76e0 <_ZN19CCustomSceneManagerC1EPN6glitch5video12IVideoDriverERKN5boost13intrusive_ptrINS0_2io11IFileSystemEEEPNS0_3gui14ICursorControlEPNS0_5scene10IMeshCacheEPNSB_15IGUIEnvironmentE+0x88>)
  2d767a:	1c04      	adds	r4, r0, #0
  2d767c:	58a9      	ldr	r1, [r5, r2]
  2d767e:	698a      	ldr	r2, [r1, #24]
  2d7680:	6002      	str	r2, [r0, #0]
  2d7682:	3a0c      	subs	r2, #12
  2d7684:	6812      	ldr	r2, [r2, #0]
  2d7686:	9300      	str	r3, [sp, #0]
  2d7688:	9b0a      	ldr	r3, [sp, #40]
  2d768a:	69c8      	ldr	r0, [r1, #28]
  2d768c:	3104      	adds	r1, #4
  2d768e:	9301      	str	r3, [sp, #4]
  2d7690:	9b0b      	ldr	r3, [sp, #44]
  2d7692:	50a0      	str	r0, [r4, r2]
  2d7694:	4662      	mov	r2, ip
  2d7696:	9302      	str	r3, [sp, #8]
  2d7698:	1c20      	adds	r0, r4, #0
  2d769a:	1c3b      	adds	r3, r7, #0
  2d769c:	f105 f890 	bl	3dc7c0 <_ZN6glitch5scene13CSceneManagerC2EPNS_5video12IVideoDriverERKN5boost13intrusive_ptrINS_2io11IFileSystemEEEPNS_3gui14ICursorControlEPNS0_10IMeshCacheEPNSC_15IGUIEnvironmentE>
  2d76a0:	4b10      	ldr	r3, [pc, #64]	(2d76e4 <_ZN19CCustomSceneManagerC1EPN6glitch5video12IVideoDriverERKN5boost13intrusive_ptrINS0_2io11IFileSystemEEEPNS0_3gui14ICursorControlEPNS0_5scene10IMeshCacheEPNSB_15IGUIEnvironmentE+0x8c>)
  2d76a2:	b005      	add	sp, #20
  2d76a4:	1c20      	adds	r0, r4, #0
  2d76a6:	58eb      	ldr	r3, [r5, r3]
  2d76a8:	1c1a      	adds	r2, r3, #0
  2d76aa:	321c      	adds	r2, #28
  2d76ac:	33b4      	adds	r3, #180
  2d76ae:	6022      	str	r2, [r4, #0]
  2d76b0:	51a3      	str	r3, [r4, r6]
  2d76b2:	23a6      	movs	r3, #166
  2d76b4:	2200      	movs	r2, #0
  2d76b6:	009b      	lsls	r3, r3, #2
  2d76b8:	50e2      	str	r2, [r4, r3]
  2d76ba:	23a7      	movs	r3, #167
  2d76bc:	009b      	lsls	r3, r3, #2
  2d76be:	50e2      	str	r2, [r4, r3]
  2d76c0:	23a8      	movs	r3, #168
  2d76c2:	009b      	lsls	r3, r3, #2
  2d76c4:	50e2      	str	r2, [r4, r3]
  2d76c6:	23a3      	movs	r3, #163
  2d76c8:	2200      	movs	r2, #0
  2d76ca:	009b      	lsls	r3, r3, #2
  2d76cc:	50e2      	str	r2, [r4, r3]
  2d76ce:	23a5      	movs	r3, #165
  2d76d0:	009b      	lsls	r3, r3, #2
  2d76d2:	50e2      	str	r2, [r4, r3]
  2d76d4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2d76d6:	46c0      	nop			(mov r8, r8)
  2d76d8:	0039c51a 	.word	0x0039c51a
  2d76dc:	00001f2c 	.word	0x00001f2c
  2d76e0:	00002804 	.word	0x00002804
  2d76e4:	00002cf8 	.word	0x00002cf8
