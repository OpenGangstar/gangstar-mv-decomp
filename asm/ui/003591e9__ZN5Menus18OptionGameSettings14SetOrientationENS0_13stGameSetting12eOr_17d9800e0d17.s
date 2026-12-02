/* _ZN5Menus18OptionGameSettings14SetOrientationENS0_13stGameSetting12eOrientationE
 * Menus::OptionGameSettings::SetOrientation(Menus::OptionGameSettings::stGameSetting::eOrientation)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46564
 * Address: 0x003591e9  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46564
 * Status: analysis listing
 */

003591e8 <_ZN5Menus18OptionGameSettings14SetOrientationENS0_13stGameSetting12eOrientationE>:
  3591e8:	b570      	push	{r4, r5, r6, lr}
  3591ea:	4c0e      	ldr	r4, [pc, #56]	(359224 <_ZN5Menus18OptionGameSettings14SetOrientationENS0_13stGameSetting12eOrientationE+0x3c>)
  3591ec:	1c05      	adds	r5, r0, #0
  3591ee:	447c      	add	r4, pc
  3591f0:	2801      	cmp	r0, #1
  3591f2:	d00f      	beq.n	359214 <_ZN5Menus18OptionGameSettings14SetOrientationENS0_13stGameSetting12eOrientationE+0x2c>
  3591f4:	2802      	cmp	r0, #2
  3591f6:	d008      	beq.n	35920a <_ZN5Menus18OptionGameSettings14SetOrientationENS0_13stGameSetting12eOrientationE+0x22>
  3591f8:	2800      	cmp	r0, #0
  3591fa:	d105      	bne.n	359208 <_ZN5Menus18OptionGameSettings14SetOrientationENS0_13stGameSetting12eOrientationE+0x20>
  3591fc:	2003      	movs	r0, #3
  3591fe:	f736 fe95 	bl	28ff2c <_ZN9GS3DStuff21SetCurrentOrientationEN6glitch5video13E_ORIENTATIONE>
  359202:	4b09      	ldr	r3, [pc, #36]	(359228 <_ZN5Menus18OptionGameSettings14SetOrientationENS0_13stGameSetting12eOrientationE+0x40>)
  359204:	58e3      	ldr	r3, [r4, r3]
  359206:	701d      	strb	r5, [r3, #0]
  359208:	bd70      	pop	{r4, r5, r6, pc}
  35920a:	4b07      	ldr	r3, [pc, #28]	(359228 <_ZN5Menus18OptionGameSettings14SetOrientationENS0_13stGameSetting12eOrientationE+0x40>)
  35920c:	2201      	movs	r2, #1
  35920e:	58e3      	ldr	r3, [r4, r3]
  359210:	701a      	strb	r2, [r3, #0]
  359212:	e7f9      	b.n	359208 <_ZN5Menus18OptionGameSettings14SetOrientationENS0_13stGameSetting12eOrientationE+0x20>
  359214:	2001      	movs	r0, #1
  359216:	f736 fe89 	bl	28ff2c <_ZN9GS3DStuff21SetCurrentOrientationEN6glitch5video13E_ORIENTATIONE>
  35921a:	4b03      	ldr	r3, [pc, #12]	(359228 <_ZN5Menus18OptionGameSettings14SetOrientationENS0_13stGameSetting12eOrientationE+0x40>)
  35921c:	2200      	movs	r2, #0
  35921e:	58e3      	ldr	r3, [r4, r3]
  359220:	701a      	strb	r2, [r3, #0]
  359222:	e7f1      	b.n	359208 <_ZN5Menus18OptionGameSettings14SetOrientationENS0_13stGameSetting12eOrientationE+0x20>
  359224:	0031a996 	.word	0x0031a996
  359228:	000027e0 	.word	0x000027e0
