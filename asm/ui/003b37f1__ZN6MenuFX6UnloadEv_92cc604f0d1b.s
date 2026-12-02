/* _ZN6MenuFX6UnloadEv
 * MenuFX::Unload()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68232
 * Address: 0x003b37f1  Size: 0x84
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFX
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68232
 * Status: analysis listing
 */

003b37f0 <_ZN6MenuFX6UnloadEv>:
  3b37f0:	b570      	push	{r4, r5, r6, lr}
  3b37f2:	1c04      	adds	r4, r0, #0
  3b37f4:	f7fe f806 	bl	3b1804 <_ZN8RenderFX6UnloadEv>
  3b37f8:	1c20      	adds	r0, r4, #0
  3b37fa:	3058      	adds	r0, #88
  3b37fc:	f7fd fba6 	bl	3b0f4c <_ZN8RenderFX10Controller5ResetEv>
  3b3800:	1c20      	adds	r0, r4, #0
  3b3802:	3080      	adds	r0, #128
  3b3804:	f7fd fba2 	bl	3b0f4c <_ZN8RenderFX10Controller5ResetEv>
  3b3808:	1c20      	adds	r0, r4, #0
  3b380a:	30a8      	adds	r0, #168
  3b380c:	f7fd fb9e 	bl	3b0f4c <_ZN8RenderFX10Controller5ResetEv>
  3b3810:	1c20      	adds	r0, r4, #0
  3b3812:	30d0      	adds	r0, #208
  3b3814:	f7fd fb9a 	bl	3b0f4c <_ZN8RenderFX10Controller5ResetEv>
  3b3818:	2384      	movs	r3, #132
  3b381a:	005b      	lsls	r3, r3, #1
  3b381c:	58e3      	ldr	r3, [r4, r3]
  3b381e:	1d60      	adds	r0, r4, #5
  3b3820:	30ff      	adds	r0, #255
  3b3822:	2b00      	cmp	r3, #0
  3b3824:	dd10      	ble.n	3b3848 <_ZN6MenuFX6UnloadEv+0x58>
  3b3826:	2384      	movs	r3, #132
  3b3828:	005b      	lsls	r3, r3, #1
  3b382a:	2200      	movs	r2, #0
  3b382c:	50e2      	str	r2, [r4, r3]
  3b382e:	238a      	movs	r3, #138
  3b3830:	005b      	lsls	r3, r3, #1
  3b3832:	18e0      	adds	r0, r4, r3
  3b3834:	238c      	movs	r3, #140
  3b3836:	005b      	lsls	r3, r3, #1
  3b3838:	58e3      	ldr	r3, [r4, r3]
  3b383a:	2b00      	cmp	r3, #0
  3b383c:	dd0f      	ble.n	3b385e <_ZN6MenuFX6UnloadEv+0x6e>
  3b383e:	238c      	movs	r3, #140
  3b3840:	005b      	lsls	r3, r3, #1
  3b3842:	2200      	movs	r2, #0
  3b3844:	50e2      	str	r2, [r4, r3]
  3b3846:	bd70      	pop	{r4, r5, r6, pc}
  3b3848:	2b00      	cmp	r3, #0
  3b384a:	daec      	bge.n	3b3826 <_ZN6MenuFX6UnloadEv+0x36>
  3b384c:	009a      	lsls	r2, r3, #2
  3b384e:	2500      	movs	r5, #0
  3b3850:	6801      	ldr	r1, [r0, #0]
  3b3852:	3301      	adds	r3, #1
  3b3854:	508d      	str	r5, [r1, r2]
  3b3856:	3204      	adds	r2, #4
  3b3858:	2b00      	cmp	r3, #0
  3b385a:	d1f9      	bne.n	3b3850 <_ZN6MenuFX6UnloadEv+0x60>
  3b385c:	e7e3      	b.n	3b3826 <_ZN6MenuFX6UnloadEv+0x36>
  3b385e:	2b00      	cmp	r3, #0
  3b3860:	daed      	bge.n	3b383e <_ZN6MenuFX6UnloadEv+0x4e>
  3b3862:	009a      	lsls	r2, r3, #2
  3b3864:	2500      	movs	r5, #0
  3b3866:	6801      	ldr	r1, [r0, #0]
  3b3868:	3301      	adds	r3, #1
  3b386a:	508d      	str	r5, [r1, r2]
  3b386c:	3204      	adds	r2, #4
  3b386e:	2b00      	cmp	r3, #0
  3b3870:	d1f9      	bne.n	3b3866 <_ZN6MenuFX6UnloadEv+0x76>
  3b3872:	e7e4      	b.n	3b383e <_ZN6MenuFX6UnloadEv+0x4e>
