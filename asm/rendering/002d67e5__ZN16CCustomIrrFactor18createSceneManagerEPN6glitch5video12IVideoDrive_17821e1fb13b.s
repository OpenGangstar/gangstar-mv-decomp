/* _ZN16CCustomIrrFactor18createSceneManagerEPN6glitch5video12IVideoDriverERKN5boost13intrusive_ptrINS0_2io11IFileSystemEEEPNS0_3gui14ICursorControlEPNSB_15IGUIEnvironmentE
 * CCustomIrrFactor::createSceneManager(glitch::video::IVideoDriver*, boost::intrusive_ptr<glitch::io::IFileSystem> const&, glitch::gui::ICursorControl*, glitch::gui::IGUIEnvironment*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70052
 * Address: 0x002d67e5  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomIrrFactor
 * Source file candidate: CCustomIrrFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70052
 * Status: analysis listing
 */

002d67e4 <_ZN16CCustomIrrFactor18createSceneManagerEPN6glitch5video12IVideoDriverERKN5boost13intrusive_ptrINS0_2io11IFileSystemEEEPNS0_3gui14ICursorControlEPNSB_15IGUIEnvironmentE>:
  2d67e4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2d67e6:	4c0d      	ldr	r4, [pc, #52]	(2d681c <_ZN16CCustomIrrFactor18createSceneManagerEPN6glitch5video12IVideoDriverERKN5boost13intrusive_ptrINS0_2io11IFileSystemEEEPNS0_3gui14ICursorControlEPNSB_15IGUIEnvironmentE+0x38>)
  2d67e8:	1c0e      	adds	r6, r1, #0
  2d67ea:	490d      	ldr	r1, [pc, #52]	(2d6820 <_ZN16CCustomIrrFactor18createSceneManagerEPN6glitch5video12IVideoDriverERKN5boost13intrusive_ptrINS0_2io11IFileSystemEEEPNS0_3gui14ICursorControlEPNSB_15IGUIEnvironmentE+0x3c>)
  2d67ec:	447c      	add	r4, pc
  2d67ee:	20ab      	movs	r0, #171
  2d67f0:	b083      	sub	sp, #12
  2d67f2:	1c15      	adds	r5, r2, #0
  2d67f4:	1c1f      	adds	r7, r3, #0
  2d67f6:	1861      	adds	r1, r4, r1
  2d67f8:	2212      	movs	r2, #18
  2d67fa:	2301      	movs	r3, #1
  2d67fc:	0080      	lsls	r0, r0, #2
  2d67fe:	f7aa fe8f 	bl	281520 <_Z11CustomAllocjPKcii>
  2d6802:	2300      	movs	r3, #0
  2d6804:	9300      	str	r3, [sp, #0]
  2d6806:	9b08      	ldr	r3, [sp, #32]
  2d6808:	1c31      	adds	r1, r6, #0
  2d680a:	1c2a      	adds	r2, r5, #0
  2d680c:	9301      	str	r3, [sp, #4]
  2d680e:	1c3b      	adds	r3, r7, #0
  2d6810:	1c04      	adds	r4, r0, #0
  2d6812:	f000 ff21 	bl	2d7658 <_ZN19CCustomSceneManagerC1EPN6glitch5video12IVideoDriverERKN5boost13intrusive_ptrINS0_2io11IFileSystemEEEPNS0_3gui14ICursorControlEPNS0_5scene10IMeshCacheEPNSB_15IGUIEnvironmentE>
  2d6816:	b003      	add	sp, #12
  2d6818:	1c20      	adds	r0, r4, #0
  2d681a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2d681c:	0039d398 	.word	0x0039d398
  2d6820:	fff47524 	.word	0xfff47524
