/* _ZN23CLowResCitySceneManagerC1EPN6glitch5video12IVideoDriverERKN5boost13intrusive_ptrINS0_2io11IFileSystemEEEPNS0_3gui14ICursorControlEPNS0_5scene10IMeshCacheEPNSB_15IGUIEnvironmentE
 * CLowResCitySceneManager::CLowResCitySceneManager(glitch::video::IVideoDriver*, boost::intrusive_ptr<glitch::io::IFileSystem> const&, glitch::gui::ICursorControl*, glitch::scene::IMeshCache*, glitch::gui::IGUIEnvironment*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62585
 * Address: 0x002d7745  Size: 0x8c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLowResCitySceneManager
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62585
 * Status: analysis listing
 */

002d7744 <_ZN23CLowResCitySceneManagerC1EPN6glitch5video12IVideoDriverERKN5boost13intrusive_ptrINS0_2io11IFileSystemEEEPNS0_3gui14ICursorControlEPNS0_5scene10IMeshCacheEPNSB_15IGUIEnvironmentE>:
  2d7744:	b5f0      	push	{r4, r5, r6, r7, lr}
  2d7746:	1c17      	adds	r7, r2, #0
  2d7748:	22af      	movs	r2, #175
  2d774a:	468c      	mov	ip, r1
  2d774c:	0092      	lsls	r2, r2, #2
  2d774e:	2101      	movs	r1, #1
  2d7750:	4d1a      	ldr	r5, [pc, #104]	(2d77bc <_ZN23CLowResCitySceneManagerC1EPN6glitch5video12IVideoDriverERKN5boost13intrusive_ptrINS0_2io11IFileSystemEEEPNS0_3gui14ICursorControlEPNS0_5scene10IMeshCacheEPNSB_15IGUIEnvironmentE+0x78>)
  2d7752:	5081      	str	r1, [r0, r2]
  2d7754:	4a1a      	ldr	r2, [pc, #104]	(2d77c0 <_ZN23CLowResCitySceneManagerC1EPN6glitch5video12IVideoDriverERKN5boost13intrusive_ptrINS0_2io11IFileSystemEEEPNS0_3gui14ICursorControlEPNS0_5scene10IMeshCacheEPNSB_15IGUIEnvironmentE+0x7c>)
  2d7756:	447d      	add	r5, pc
  2d7758:	26ae      	movs	r6, #174
  2d775a:	58aa      	ldr	r2, [r5, r2]
  2d775c:	00b6      	lsls	r6, r6, #2
  2d775e:	b085      	sub	sp, #20
  2d7760:	3208      	adds	r2, #8
  2d7762:	5182      	str	r2, [r0, r6]
  2d7764:	4a17      	ldr	r2, [pc, #92]	(2d77c4 <_ZN23CLowResCitySceneManagerC1EPN6glitch5video12IVideoDriverERKN5boost13intrusive_ptrINS0_2io11IFileSystemEEEPNS0_3gui14ICursorControlEPNS0_5scene10IMeshCacheEPNSB_15IGUIEnvironmentE+0x80>)
  2d7766:	1c04      	adds	r4, r0, #0
  2d7768:	58a9      	ldr	r1, [r5, r2]
  2d776a:	6a4a      	ldr	r2, [r1, #36]
  2d776c:	6002      	str	r2, [r0, #0]
  2d776e:	3a0c      	subs	r2, #12
  2d7770:	6812      	ldr	r2, [r2, #0]
  2d7772:	9300      	str	r3, [sp, #0]
  2d7774:	9b0a      	ldr	r3, [sp, #40]
  2d7776:	6a88      	ldr	r0, [r1, #40]
  2d7778:	3104      	adds	r1, #4
  2d777a:	9301      	str	r3, [sp, #4]
  2d777c:	9b0b      	ldr	r3, [sp, #44]
  2d777e:	50a0      	str	r0, [r4, r2]
  2d7780:	4662      	mov	r2, ip
  2d7782:	9302      	str	r3, [sp, #8]
  2d7784:	1c20      	adds	r0, r4, #0
  2d7786:	1c3b      	adds	r3, r7, #0
  2d7788:	f7ff ffae 	bl	2d76e8 <_ZN19CCustomSceneManagerC2EPN6glitch5video12IVideoDriverERKN5boost13intrusive_ptrINS0_2io11IFileSystemEEEPNS0_3gui14ICursorControlEPNS0_5scene10IMeshCacheEPNSB_15IGUIEnvironmentE>
  2d778c:	4b0e      	ldr	r3, [pc, #56]	(2d77c8 <_ZN23CLowResCitySceneManagerC1EPN6glitch5video12IVideoDriverERKN5boost13intrusive_ptrINS0_2io11IFileSystemEEEPNS0_3gui14ICursorControlEPNS0_5scene10IMeshCacheEPNSB_15IGUIEnvironmentE+0x84>)
  2d778e:	b005      	add	sp, #20
  2d7790:	1c20      	adds	r0, r4, #0
  2d7792:	58eb      	ldr	r3, [r5, r3]
  2d7794:	1c1a      	adds	r2, r3, #0
  2d7796:	321c      	adds	r2, #28
  2d7798:	33b4      	adds	r3, #180
  2d779a:	6022      	str	r2, [r4, #0]
  2d779c:	51a3      	str	r3, [r4, r6]
  2d779e:	23aa      	movs	r3, #170
  2d77a0:	2200      	movs	r2, #0
  2d77a2:	009b      	lsls	r3, r3, #2
  2d77a4:	50e2      	str	r2, [r4, r3]
  2d77a6:	23ab      	movs	r3, #171
  2d77a8:	009b      	lsls	r3, r3, #2
  2d77aa:	50e2      	str	r2, [r4, r3]
  2d77ac:	23ac      	movs	r3, #172
  2d77ae:	009b      	lsls	r3, r3, #2
  2d77b0:	50e2      	str	r2, [r4, r3]
  2d77b2:	4a06      	ldr	r2, [pc, #24]	(2d77cc <_ZN23CLowResCitySceneManagerC1EPN6glitch5video12IVideoDriverERKN5boost13intrusive_ptrINS0_2io11IFileSystemEEEPNS0_3gui14ICursorControlEPNS0_5scene10IMeshCacheEPNSB_15IGUIEnvironmentE+0x88>)
  2d77b4:	23ad      	movs	r3, #173
  2d77b6:	009b      	lsls	r3, r3, #2
  2d77b8:	50e2      	str	r2, [r4, r3]
  2d77ba:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2d77bc:	0039c42e 	.word	0x0039c42e
  2d77c0:	00001f2c 	.word	0x00001f2c
  2d77c4:	000033fc 	.word	0x000033fc
  2d77c8:	00001eac 	.word	0x00001eac
  2d77cc:	469c4000 	.word	0x469c4000
