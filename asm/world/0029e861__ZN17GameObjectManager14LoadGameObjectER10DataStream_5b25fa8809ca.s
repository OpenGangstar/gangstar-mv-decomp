/* _ZN17GameObjectManager14LoadGameObjectER10DataStream
 * GameObjectManager::LoadGameObject(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51487
 * Address: 0x0029e861  Size: 0x550
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51487
 * Status: analysis listing
 */

0029e860 <_ZN17GameObjectManager14LoadGameObjectER10DataStream>:
  29e860:	b570      	push	{r4, r5, r6, lr}
  29e862:	4cce      	ldr	r4, [pc, #824]	(29eb9c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x33c>)
  29e864:	b0c0      	sub	sp, #256
  29e866:	1c08      	adds	r0, r1, #0
  29e868:	447c      	add	r4, pc
  29e86a:	1c0d      	adds	r5, r1, #0
  29e86c:	f0ca ffd4 	bl	369818 <_ZN10DataStream5Peek4Ev>
  29e870:	2800      	cmp	r0, #0
  29e872:	d04c      	beq.n	29e90e <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xae>
  29e874:	2804      	cmp	r0, #4
  29e876:	d066      	beq.n	29e946 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xe6>
  29e878:	2805      	cmp	r0, #5
  29e87a:	d100      	bne.n	29e87e <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x1e>
  29e87c:	e082      	b.n	29e984 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x124>
  29e87e:	2806      	cmp	r0, #6
  29e880:	d100      	bne.n	29e884 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x24>
  29e882:	e08f      	b.n	29e9a4 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x144>
  29e884:	2803      	cmp	r0, #3
  29e886:	d100      	bne.n	29e88a <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x2a>
  29e888:	e09b      	b.n	29e9c2 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x162>
  29e88a:	2807      	cmp	r0, #7
  29e88c:	d100      	bne.n	29e890 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x30>
  29e88e:	e0aa      	b.n	29e9e6 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x186>
  29e890:	2808      	cmp	r0, #8
  29e892:	d100      	bne.n	29e896 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x36>
  29e894:	e0f2      	b.n	29ea7c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x21c>
  29e896:	2809      	cmp	r0, #9
  29e898:	d100      	bne.n	29e89c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x3c>
  29e89a:	e107      	b.n	29eaac <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x24c>
  29e89c:	2815      	cmp	r0, #21
  29e89e:	d100      	bne.n	29e8a2 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x42>
  29e8a0:	e11b      	b.n	29eada <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x27a>
  29e8a2:	2816      	cmp	r0, #22
  29e8a4:	d100      	bne.n	29e8a8 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x48>
  29e8a6:	e130      	b.n	29eb0a <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x2aa>
  29e8a8:	280a      	cmp	r0, #10
  29e8aa:	d100      	bne.n	29e8ae <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x4e>
  29e8ac:	e0c9      	b.n	29ea42 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x1e2>
  29e8ae:	280e      	cmp	r0, #14
  29e8b0:	d100      	bne.n	29e8b4 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x54>
  29e8b2:	e141      	b.n	29eb38 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x2d8>
  29e8b4:	2812      	cmp	r0, #18
  29e8b6:	d100      	bne.n	29e8ba <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x5a>
  29e8b8:	e159      	b.n	29eb6e <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x30e>
  29e8ba:	2813      	cmp	r0, #19
  29e8bc:	d100      	bne.n	29e8c0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x60>
  29e8be:	e189      	b.n	29ebd4 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x374>
  29e8c0:	2814      	cmp	r0, #20
  29e8c2:	d100      	bne.n	29e8c6 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x66>
  29e8c4:	e0a6      	b.n	29ea14 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x1b4>
  29e8c6:	2817      	cmp	r0, #23
  29e8c8:	d100      	bne.n	29e8cc <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x6c>
  29e8ca:	e1b9      	b.n	29ec40 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x3e0>
  29e8cc:	2818      	cmp	r0, #24
  29e8ce:	d100      	bne.n	29e8d2 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x72>
  29e8d0:	e1d1      	b.n	29ec76 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x416>
  29e8d2:	281a      	cmp	r0, #26
  29e8d4:	d100      	bne.n	29e8d8 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x78>
  29e8d6:	e1e5      	b.n	29eca4 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x444>
  29e8d8:	280b      	cmp	r0, #11
  29e8da:	d100      	bne.n	29e8de <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x7e>
  29e8dc:	e192      	b.n	29ec04 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x3a4>
  29e8de:	281c      	cmp	r0, #28
  29e8e0:	d100      	bne.n	29e8e4 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x84>
  29e8e2:	e1f7      	b.n	29ecd4 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x474>
  29e8e4:	281d      	cmp	r0, #29
  29e8e6:	d100      	bne.n	29e8ea <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x8a>
  29e8e8:	e20c      	b.n	29ed04 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x4a4>
  29e8ea:	280c      	cmp	r0, #12
  29e8ec:	d100      	bne.n	29e8f0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x90>
  29e8ee:	e23e      	b.n	29ed6e <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x50e>
  29e8f0:	280d      	cmp	r0, #13
  29e8f2:	d100      	bne.n	29e8f6 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x96>
  29e8f4:	e220      	b.n	29ed38 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x4d8>
  29e8f6:	ae01      	add	r6, sp, #4
  29e8f8:	1c30      	adds	r0, r6, #0
  29e8fa:	1c29      	adds	r1, r5, #0
  29e8fc:	f7ff f92a 	bl	29db54 <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  29e900:	49a7      	ldr	r1, [pc, #668]	(29eba0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x340>)
  29e902:	4aa8      	ldr	r2, [pc, #672]	(29eba4 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x344>)
  29e904:	202c      	movs	r0, #44
  29e906:	1861      	adds	r1, r4, r1
  29e908:	f7ff f87c 	bl	29da04 <_ZnwjPKci>
  29e90c:	e00c      	b.n	29e928 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xc8>
  29e90e:	ae01      	add	r6, sp, #4
  29e910:	1c30      	adds	r0, r6, #0
  29e912:	1c29      	adds	r1, r5, #0
  29e914:	f7ff f91e 	bl	29db54 <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  29e918:	49a1      	ldr	r1, [pc, #644]	(29eba0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x340>)
  29e91a:	22f5      	movs	r2, #245
  29e91c:	202c      	movs	r0, #44
  29e91e:	1861      	adds	r1, r4, r1
  29e920:	0052      	lsls	r2, r2, #1
  29e922:	2301      	movs	r3, #1
  29e924:	f7e2 fdfc 	bl	281520 <_Z11CustomAllocjPKcii>
  29e928:	1c04      	adds	r4, r0, #0
  29e92a:	f000 fe4b 	bl	29f5c4 <_ZN11LevelObjectC1Ev>
  29e92e:	1c20      	adds	r0, r4, #0
  29e930:	1c31      	adds	r1, r6, #0
  29e932:	2200      	movs	r2, #0
  29e934:	f003 fac8 	bl	2a1ec8 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  29e938:	6823      	ldr	r3, [r4, #0]
  29e93a:	1c20      	adds	r0, r4, #0
  29e93c:	6c1b      	ldr	r3, [r3, #64]
  29e93e:	4798      	blx	r3
  29e940:	b040      	add	sp, #256
  29e942:	1c20      	adds	r0, r4, #0
  29e944:	bd70      	pop	{r4, r5, r6, pc}
  29e946:	ae01      	add	r6, sp, #4
  29e948:	1c29      	adds	r1, r5, #0
  29e94a:	1c30      	adds	r0, r6, #0
  29e94c:	f7ff fb14 	bl	29df78 <_ZN7Structs7Vehicle4ReadER10DataStream>
  29e950:	1c28      	adds	r0, r5, #0
  29e952:	f0ca fe87 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e956:	4992      	ldr	r1, [pc, #584]	(29eba0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x340>)
  29e958:	23ec      	movs	r3, #236
  29e95a:	50f0      	str	r0, [r6, r3]
  29e95c:	1861      	adds	r1, r4, r1
  29e95e:	4892      	ldr	r0, [pc, #584]	(29eba8 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x348>)
  29e960:	4a92      	ldr	r2, [pc, #584]	(29ebac <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x34c>)
  29e962:	f7ff f84f 	bl	29da04 <_ZnwjPKci>
  29e966:	1c04      	adds	r4, r0, #0
  29e968:	f0a6 fcb8 	bl	3452dc <_ZN4MotoC1Ev>
  29e96c:	6822      	ldr	r2, [r4, #0]
  29e96e:	23ca      	movs	r3, #202
  29e970:	005b      	lsls	r3, r3, #1
  29e972:	58d3      	ldr	r3, [r2, r3]
  29e974:	1c20      	adds	r0, r4, #0
  29e976:	1c31      	adds	r1, r6, #0
  29e978:	4798      	blx	r3
  29e97a:	6823      	ldr	r3, [r4, #0]
  29e97c:	1c20      	adds	r0, r4, #0
  29e97e:	6c1b      	ldr	r3, [r3, #64]
  29e980:	4798      	blx	r3
  29e982:	e7dd      	b.n	29e940 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xe0>
  29e984:	ae01      	add	r6, sp, #4
  29e986:	1c30      	adds	r0, r6, #0
  29e988:	1c29      	adds	r1, r5, #0
  29e98a:	f7ff fbdd 	bl	29e148 <_ZN7Structs4Boat4ReadER10DataStream>
  29e98e:	4984      	ldr	r1, [pc, #528]	(29eba0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x340>)
  29e990:	22f6      	movs	r2, #246
  29e992:	0052      	lsls	r2, r2, #1
  29e994:	1861      	adds	r1, r4, r1
  29e996:	4886      	ldr	r0, [pc, #536]	(29ebb0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x350>)
  29e998:	f7ff f834 	bl	29da04 <_ZnwjPKci>
  29e99c:	1c04      	adds	r4, r0, #0
  29e99e:	f098 fa63 	bl	336e68 <_ZN4BoatC1Ev>
  29e9a2:	e7e3      	b.n	29e96c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x10c>
  29e9a4:	ae01      	add	r6, sp, #4
  29e9a6:	1c30      	adds	r0, r6, #0
  29e9a8:	1c29      	adds	r1, r5, #0
  29e9aa:	f7ff fae5 	bl	29df78 <_ZN7Structs7Vehicle4ReadER10DataStream>
  29e9ae:	497c      	ldr	r1, [pc, #496]	(29eba0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x340>)
  29e9b0:	4a80      	ldr	r2, [pc, #512]	(29ebb4 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x354>)
  29e9b2:	487f      	ldr	r0, [pc, #508]	(29ebb0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x350>)
  29e9b4:	1861      	adds	r1, r4, r1
  29e9b6:	f7ff f825 	bl	29da04 <_ZnwjPKci>
  29e9ba:	1c04      	adds	r4, r0, #0
  29e9bc:	f0a2 fbc2 	bl	341144 <_ZN10HelicopterC1Ev>
  29e9c0:	e7d4      	b.n	29e96c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x10c>
  29e9c2:	ae01      	add	r6, sp, #4
  29e9c4:	1c30      	adds	r0, r6, #0
  29e9c6:	1c29      	adds	r1, r5, #0
  29e9c8:	f7ff fad6 	bl	29df78 <_ZN7Structs7Vehicle4ReadER10DataStream>
  29e9cc:	4974      	ldr	r1, [pc, #464]	(29eba0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x340>)
  29e9ce:	22f7      	movs	r2, #247
  29e9d0:	0052      	lsls	r2, r2, #1
  29e9d2:	1861      	adds	r1, r4, r1
  29e9d4:	4878      	ldr	r0, [pc, #480]	(29ebb8 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x358>)
  29e9d6:	f7ff f815 	bl	29da04 <_ZnwjPKci>
  29e9da:	1c04      	adds	r4, r0, #0
  29e9dc:	f09c f904 	bl	33abe8 <_ZN3CarC1Ev>
  29e9e0:	6822      	ldr	r2, [r4, #0]
  29e9e2:	23e4      	movs	r3, #228
  29e9e4:	e7c5      	b.n	29e972 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x112>
  29e9e6:	ae01      	add	r6, sp, #4
  29e9e8:	1c30      	adds	r0, r6, #0
  29e9ea:	1c29      	adds	r1, r5, #0
  29e9ec:	f7ff fbc6 	bl	29e17c <_ZN7Structs6Weapon4ReadER10DataStream>
  29e9f0:	496b      	ldr	r1, [pc, #428]	(29eba0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x340>)
  29e9f2:	4a72      	ldr	r2, [pc, #456]	(29ebbc <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x35c>)
  29e9f4:	20a4      	movs	r0, #164
  29e9f6:	1861      	adds	r1, r4, r1
  29e9f8:	f7ff f804 	bl	29da04 <_ZnwjPKci>
  29e9fc:	1c04      	adds	r4, r0, #0
  29e9fe:	f028 ff0d 	bl	2c781c <_ZN6WeaponC1Ev>
  29ea02:	1c20      	adds	r0, r4, #0
  29ea04:	1c31      	adds	r1, r6, #0
  29ea06:	f028 fd59 	bl	2c74bc <_ZN6Weapon4LoadERKN7Structs6WeaponE>
  29ea0a:	6823      	ldr	r3, [r4, #0]
  29ea0c:	1c20      	adds	r0, r4, #0
  29ea0e:	6c1b      	ldr	r3, [r3, #64]
  29ea10:	4798      	blx	r3
  29ea12:	e795      	b.n	29e940 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xe0>
  29ea14:	ae01      	add	r6, sp, #4
  29ea16:	1c30      	adds	r0, r6, #0
  29ea18:	1c29      	adds	r1, r5, #0
  29ea1a:	f7ff f935 	bl	29dc88 <_ZN7Structs7Molotov4ReadER10DataStream>
  29ea1e:	4960      	ldr	r1, [pc, #384]	(29eba0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x340>)
  29ea20:	4a67      	ldr	r2, [pc, #412]	(29ebc0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x360>)
  29ea22:	20c4      	movs	r0, #196
  29ea24:	1861      	adds	r1, r4, r1
  29ea26:	f7fe ffed 	bl	29da04 <_ZnwjPKci>
  29ea2a:	1c04      	adds	r4, r0, #0
  29ea2c:	f025 ff2a 	bl	2c4884 <_ZN7MolotovC1Ev>
  29ea30:	1c20      	adds	r0, r4, #0
  29ea32:	1c31      	adds	r1, r6, #0
  29ea34:	f025 fe68 	bl	2c4708 <_ZN7Molotov4LoadERKN7Structs7MolotovE>
  29ea38:	6823      	ldr	r3, [r4, #0]
  29ea3a:	1c20      	adds	r0, r4, #0
  29ea3c:	6c1b      	ldr	r3, [r3, #64]
  29ea3e:	4798      	blx	r3
  29ea40:	e77e      	b.n	29e940 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xe0>
  29ea42:	ae01      	add	r6, sp, #4
  29ea44:	1c29      	adds	r1, r5, #0
  29ea46:	1c30      	adds	r0, r6, #0
  29ea48:	f7ff fc0c 	bl	29e264 <_ZN7Structs11SceneCamera4ReadER10DataStream>
  29ea4c:	4954      	ldr	r1, [pc, #336]	(29eba0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x340>)
  29ea4e:	22fa      	movs	r2, #250
  29ea50:	209c      	movs	r0, #156
  29ea52:	1861      	adds	r1, r4, r1
  29ea54:	0052      	lsls	r2, r2, #1
  29ea56:	f7fe ffd5 	bl	29da04 <_ZnwjPKci>
  29ea5a:	1c05      	adds	r5, r0, #0
  29ea5c:	f0b5 f912 	bl	353c84 <_ZN11SceneCameraC1Ev>
  29ea60:	2d00      	cmp	r5, #0
  29ea62:	d100      	bne.n	29ea66 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x206>
  29ea64:	e165      	b.n	29ed32 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x4d2>
  29ea66:	1c2c      	adds	r4, r5, #0
  29ea68:	342c      	adds	r4, #44
  29ea6a:	1c28      	adds	r0, r5, #0
  29ea6c:	1c31      	adds	r1, r6, #0
  29ea6e:	f0b5 f837 	bl	353ae0 <_ZN11SceneCamera4LoadERKN7Structs11SceneCameraE>
  29ea72:	6823      	ldr	r3, [r4, #0]
  29ea74:	1c20      	adds	r0, r4, #0
  29ea76:	6c1b      	ldr	r3, [r3, #64]
  29ea78:	4798      	blx	r3
  29ea7a:	e761      	b.n	29e940 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xe0>
  29ea7c:	ae01      	add	r6, sp, #4
  29ea7e:	1c30      	adds	r0, r6, #0
  29ea80:	1c29      	adds	r1, r5, #0
  29ea82:	f7ff f9d5 	bl	29de30 <_ZN7Structs3NPC4ReadER10DataStream>
  29ea86:	4946      	ldr	r1, [pc, #280]	(29eba0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x340>)
  29ea88:	22f8      	movs	r2, #248
  29ea8a:	0052      	lsls	r2, r2, #1
  29ea8c:	1861      	adds	r1, r4, r1
  29ea8e:	484d      	ldr	r0, [pc, #308]	(29ebc4 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x364>)
  29ea90:	f7fe ffb8 	bl	29da04 <_ZnwjPKci>
  29ea94:	1c04      	adds	r4, r0, #0
  29ea96:	f087 ff89 	bl	3269ac <_ZN3NPCC1Ev>
  29ea9a:	1c20      	adds	r0, r4, #0
  29ea9c:	1c31      	adds	r1, r6, #0
  29ea9e:	f087 fd81 	bl	3265a4 <_ZN3NPC4LoadERKN7Structs3NPCE>
  29eaa2:	6823      	ldr	r3, [r4, #0]
  29eaa4:	1c20      	adds	r0, r4, #0
  29eaa6:	6c1b      	ldr	r3, [r3, #64]
  29eaa8:	4798      	blx	r3
  29eaaa:	e749      	b.n	29e940 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xe0>
  29eaac:	ae01      	add	r6, sp, #4
  29eaae:	1c30      	adds	r0, r6, #0
  29eab0:	1c29      	adds	r1, r5, #0
  29eab2:	f7ff fbbf 	bl	29e234 <_ZN7Structs10Checkpoint4ReadER10DataStream>
  29eab6:	493a      	ldr	r1, [pc, #232]	(29eba0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x340>)
  29eab8:	4a43      	ldr	r2, [pc, #268]	(29ebc8 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x368>)
  29eaba:	205c      	movs	r0, #92
  29eabc:	1861      	adds	r1, r4, r1
  29eabe:	f7fe ffa1 	bl	29da04 <_ZnwjPKci>
  29eac2:	1c04      	adds	r4, r0, #0
  29eac4:	f07f f9b2 	bl	31de2c <_ZN10CheckpointC1Ev>
  29eac8:	1c20      	adds	r0, r4, #0
  29eaca:	1c31      	adds	r1, r6, #0
  29eacc:	f07f f950 	bl	31dd70 <_ZN10Checkpoint4LoadERKN7Structs10CheckpointE>
  29ead0:	6823      	ldr	r3, [r4, #0]
  29ead2:	1c20      	adds	r0, r4, #0
  29ead4:	6c1b      	ldr	r3, [r3, #64]
  29ead6:	4798      	blx	r3
  29ead8:	e732      	b.n	29e940 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xe0>
  29eada:	ae01      	add	r6, sp, #4
  29eadc:	1c30      	adds	r0, r6, #0
  29eade:	1c29      	adds	r1, r5, #0
  29eae0:	f7ff fba8 	bl	29e234 <_ZN7Structs10Checkpoint4ReadER10DataStream>
  29eae4:	492e      	ldr	r1, [pc, #184]	(29eba0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x340>)
  29eae6:	22f9      	movs	r2, #249
  29eae8:	0052      	lsls	r2, r2, #1
  29eaea:	1861      	adds	r1, r4, r1
  29eaec:	2064      	movs	r0, #100
  29eaee:	f7fe ff89 	bl	29da04 <_ZnwjPKci>
  29eaf2:	1c04      	adds	r4, r0, #0
  29eaf4:	f08d f9d2 	bl	32be9c <_ZN4ShopC1Ev>
  29eaf8:	1c20      	adds	r0, r4, #0
  29eafa:	1c31      	adds	r1, r6, #0
  29eafc:	f08d f95a 	bl	32bdb4 <_ZN4Shop4LoadERKN7Structs14CheckpointShopE>
  29eb00:	6823      	ldr	r3, [r4, #0]
  29eb02:	1c20      	adds	r0, r4, #0
  29eb04:	6c1b      	ldr	r3, [r3, #64]
  29eb06:	4798      	blx	r3
  29eb08:	e71a      	b.n	29e940 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xe0>
  29eb0a:	ae01      	add	r6, sp, #4
  29eb0c:	1c30      	adds	r0, r6, #0
  29eb0e:	1c29      	adds	r1, r5, #0
  29eb10:	f7ff fb90 	bl	29e234 <_ZN7Structs10Checkpoint4ReadER10DataStream>
  29eb14:	4922      	ldr	r1, [pc, #136]	(29eba0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x340>)
  29eb16:	4a2d      	ldr	r2, [pc, #180]	(29ebcc <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x36c>)
  29eb18:	2068      	movs	r0, #104
  29eb1a:	1861      	adds	r1, r4, r1
  29eb1c:	f7fe ff72 	bl	29da04 <_ZnwjPKci>
  29eb20:	1c04      	adds	r4, r0, #0
  29eb22:	f090 fed9 	bl	32f8d8 <_ZN8TeleportC1Ev>
  29eb26:	1c20      	adds	r0, r4, #0
  29eb28:	1c31      	adds	r1, r6, #0
  29eb2a:	f090 fdf1 	bl	32f710 <_ZN8Teleport4LoadERKN7Structs18CheckpointTeleportE>
  29eb2e:	6823      	ldr	r3, [r4, #0]
  29eb30:	1c20      	adds	r0, r4, #0
  29eb32:	6c1b      	ldr	r3, [r3, #64]
  29eb34:	4798      	blx	r3
  29eb36:	e703      	b.n	29e940 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xe0>
  29eb38:	ae01      	add	r6, sp, #4
  29eb3a:	1c30      	adds	r0, r6, #0
  29eb3c:	1c29      	adds	r1, r5, #0
  29eb3e:	f7ff f83f 	bl	29dbc0 <_ZN7Structs6Marker4ReadER10DataStream>
  29eb42:	4917      	ldr	r1, [pc, #92]	(29eba0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x340>)
  29eb44:	22fb      	movs	r2, #251
  29eb46:	0052      	lsls	r2, r2, #1
  29eb48:	1861      	adds	r1, r4, r1
  29eb4a:	204c      	movs	r0, #76
  29eb4c:	f7fe ff5a 	bl	29da04 <_ZnwjPKci>
  29eb50:	1c04      	adds	r4, r0, #0
  29eb52:	f091 f8a9 	bl	32fca8 <_ZN14TransformationC1Ev>
  29eb56:	f7e6 fe63 	bl	285820 <_ZN13CLightFactory11getInstanceEv>
  29eb5a:	1c31      	adds	r1, r6, #0
  29eb5c:	1c02      	adds	r2, r0, #0
  29eb5e:	1c20      	adds	r0, r4, #0
  29eb60:	f091 f840 	bl	32fbe4 <_ZN14Transformation4LoadERKN7Structs6MarkerEPN6glitch7collada15CColladaFactoryE>
  29eb64:	6823      	ldr	r3, [r4, #0]
  29eb66:	1c20      	adds	r0, r4, #0
  29eb68:	6c1b      	ldr	r3, [r3, #64]
  29eb6a:	4798      	blx	r3
  29eb6c:	e6e8      	b.n	29e940 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xe0>
  29eb6e:	ae01      	add	r6, sp, #4
  29eb70:	1c30      	adds	r0, r6, #0
  29eb72:	1c29      	adds	r1, r5, #0
  29eb74:	f7ff f844 	bl	29dc00 <_ZN7Structs6Rocket4ReadER10DataStream>
  29eb78:	4909      	ldr	r1, [pc, #36]	(29eba0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x340>)
  29eb7a:	4a15      	ldr	r2, [pc, #84]	(29ebd0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x370>)
  29eb7c:	2074      	movs	r0, #116
  29eb7e:	1861      	adds	r1, r4, r1
  29eb80:	f7fe ff40 	bl	29da04 <_ZnwjPKci>
  29eb84:	1c04      	adds	r4, r0, #0
  29eb86:	f026 fb0d 	bl	2c51a4 <_ZN6RocketC1Ev>
  29eb8a:	1c20      	adds	r0, r4, #0
  29eb8c:	1c31      	adds	r1, r6, #0
  29eb8e:	f026 fa51 	bl	2c5034 <_ZN6Rocket4LoadERKN7Structs6RocketE>
  29eb92:	6823      	ldr	r3, [r4, #0]
  29eb94:	1c20      	adds	r0, r4, #0
  29eb96:	6c1b      	ldr	r3, [r3, #64]
  29eb98:	4798      	blx	r3
  29eb9a:	e6d1      	b.n	29e940 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xe0>
  29eb9c:	003d531c 	.word	0x003d531c
  29eba0:	fff456e8 	.word	0xfff456e8
  29eba4:	00000212 	.word	0x00000212
  29eba8:	00000464 	.word	0x00000464
  29ebac:	000001eb 	.word	0x000001eb
  29ebb0:	0000045c 	.word	0x0000045c
  29ebb4:	000001ed 	.word	0x000001ed
  29ebb8:	00000424 	.word	0x00000424
  29ebbc:	000001ef 	.word	0x000001ef
  29ebc0:	000001f9 	.word	0x000001f9
  29ebc4:	00000714 	.word	0x00000714
  29ebc8:	000001f1 	.word	0x000001f1
  29ebcc:	000001f3 	.word	0x000001f3
  29ebd0:	000001f7 	.word	0x000001f7
  29ebd4:	ae01      	add	r6, sp, #4
  29ebd6:	1c30      	adds	r0, r6, #0
  29ebd8:	1c29      	adds	r1, r5, #0
  29ebda:	f7ff f833 	bl	29dc44 <_ZN7Structs7Grenade4ReadER10DataStream>
  29ebde:	496e      	ldr	r1, [pc, #440]	(29ed98 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x538>)
  29ebe0:	22fc      	movs	r2, #252
  29ebe2:	0052      	lsls	r2, r2, #1
  29ebe4:	1861      	adds	r1, r4, r1
  29ebe6:	20c0      	movs	r0, #192
  29ebe8:	f7fe ff0c 	bl	29da04 <_ZnwjPKci>
  29ebec:	1c04      	adds	r4, r0, #0
  29ebee:	f025 fa21 	bl	2c4034 <_ZN7GrenadeC1Ev>
  29ebf2:	1c20      	adds	r0, r4, #0
  29ebf4:	1c31      	adds	r1, r6, #0
  29ebf6:	f025 f961 	bl	2c3ebc <_ZN7Grenade4LoadERKN7Structs7GrenadeE>
  29ebfa:	6823      	ldr	r3, [r4, #0]
  29ebfc:	1c20      	adds	r0, r4, #0
  29ebfe:	6c1b      	ldr	r3, [r3, #64]
  29ec00:	4798      	blx	r3
  29ec02:	e69d      	b.n	29e940 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xe0>
  29ec04:	ae01      	add	r6, sp, #4
  29ec06:	1c29      	adds	r1, r5, #0
  29ec08:	1c30      	adds	r0, r6, #0
  29ec0a:	f7ff f8ad 	bl	29dd68 <_ZN7Structs6Player4ReadER10DataStream>
  29ec0e:	4962      	ldr	r1, [pc, #392]	(29ed98 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x538>)
  29ec10:	20fe      	movs	r0, #254
  29ec12:	00c0      	lsls	r0, r0, #3
  29ec14:	1861      	adds	r1, r4, r1
  29ec16:	4a61      	ldr	r2, [pc, #388]	(29ed9c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x53c>)
  29ec18:	f7fe fef4 	bl	29da04 <_ZnwjPKci>
  29ec1c:	1c05      	adds	r5, r0, #0
  29ec1e:	f08b f96b 	bl	329ef8 <_ZN6PlayerC1Ev>
  29ec22:	2d00      	cmp	r5, #0
  29ec24:	d100      	bne.n	29ec28 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x3c8>
  29ec26:	e09c      	b.n	29ed62 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x502>
  29ec28:	682b      	ldr	r3, [r5, #0]
  29ec2a:	1d2c      	adds	r4, r5, #4
  29ec2c:	1c28      	adds	r0, r5, #0
  29ec2e:	68db      	ldr	r3, [r3, #12]
  29ec30:	1c31      	adds	r1, r6, #0
  29ec32:	2200      	movs	r2, #0
  29ec34:	4798      	blx	r3
  29ec36:	6823      	ldr	r3, [r4, #0]
  29ec38:	1c20      	adds	r0, r4, #0
  29ec3a:	6c1b      	ldr	r3, [r3, #64]
  29ec3c:	4798      	blx	r3
  29ec3e:	e67f      	b.n	29e940 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xe0>
  29ec40:	ae01      	add	r6, sp, #4
  29ec42:	1c30      	adds	r0, r6, #0
  29ec44:	1c29      	adds	r1, r5, #0
  29ec46:	f7ff f841 	bl	29dccc <_ZN7Structs4Path4ReadER10DataStream>
  29ec4a:	4953      	ldr	r1, [pc, #332]	(29ed98 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x538>)
  29ec4c:	22fd      	movs	r2, #253
  29ec4e:	0052      	lsls	r2, r2, #1
  29ec50:	1861      	adds	r1, r4, r1
  29ec52:	2080      	movs	r0, #128
  29ec54:	f7fe fed6 	bl	29da04 <_ZnwjPKci>
  29ec58:	1c04      	adds	r4, r0, #0
  29ec5a:	f088 fafb 	bl	327254 <_ZN4PathC1Ev>
  29ec5e:	f7e6 fddf 	bl	285820 <_ZN13CLightFactory11getInstanceEv>
  29ec62:	1c31      	adds	r1, r6, #0
  29ec64:	1c02      	adds	r2, r0, #0
  29ec66:	1c20      	adds	r0, r4, #0
  29ec68:	f088 fbf4 	bl	327454 <_ZN4Path4LoadERKN7Structs4PathEPN6glitch7collada15CColladaFactoryE>
  29ec6c:	6823      	ldr	r3, [r4, #0]
  29ec6e:	1c20      	adds	r0, r4, #0
  29ec70:	6c1b      	ldr	r3, [r3, #64]
  29ec72:	4798      	blx	r3
  29ec74:	e664      	b.n	29e940 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xe0>
  29ec76:	ae01      	add	r6, sp, #4
  29ec78:	1c30      	adds	r0, r6, #0
  29ec7a:	1c29      	adds	r1, r5, #0
  29ec7c:	f7fe ffae 	bl	29dbdc <_ZN7Structs4Item4ReadER10DataStream>
  29ec80:	4945      	ldr	r1, [pc, #276]	(29ed98 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x538>)
  29ec82:	4a47      	ldr	r2, [pc, #284]	(29eda0 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x540>)
  29ec84:	206c      	movs	r0, #108
  29ec86:	1861      	adds	r1, r4, r1
  29ec88:	f7fe febc 	bl	29da04 <_ZnwjPKci>
  29ec8c:	1c04      	adds	r4, r0, #0
  29ec8e:	f083 ff13 	bl	322ab8 <_ZN4ItemC1Ev>
  29ec92:	1c20      	adds	r0, r4, #0
  29ec94:	1c31      	adds	r1, r6, #0
  29ec96:	f084 f917 	bl	322ec8 <_ZN4Item4LoadERKN7Structs4ItemE>
  29ec9a:	6823      	ldr	r3, [r4, #0]
  29ec9c:	1c20      	adds	r0, r4, #0
  29ec9e:	6c1b      	ldr	r3, [r3, #64]
  29eca0:	4798      	blx	r3
  29eca2:	e64d      	b.n	29e940 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xe0>
  29eca4:	ae01      	add	r6, sp, #4
  29eca6:	1c30      	adds	r0, r6, #0
  29eca8:	1c29      	adds	r1, r5, #0
  29ecaa:	f7fe ff53 	bl	29db54 <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  29ecae:	493a      	ldr	r1, [pc, #232]	(29ed98 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x538>)
  29ecb0:	22fe      	movs	r2, #254
  29ecb2:	0052      	lsls	r2, r2, #1
  29ecb4:	1861      	adds	r1, r4, r1
  29ecb6:	2030      	movs	r0, #48
  29ecb8:	f7fe fea4 	bl	29da04 <_ZnwjPKci>
  29ecbc:	1c04      	adds	r4, r0, #0
  29ecbe:	f07f fa21 	bl	31e104 <_ZN11CoverObjectC1Ev>
  29ecc2:	1c20      	adds	r0, r4, #0
  29ecc4:	1c31      	adds	r1, r6, #0
  29ecc6:	f07f f8ef 	bl	31dea8 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE>
  29ecca:	6823      	ldr	r3, [r4, #0]
  29eccc:	1c20      	adds	r0, r4, #0
  29ecce:	6c1b      	ldr	r3, [r3, #64]
  29ecd0:	4798      	blx	r3
  29ecd2:	e635      	b.n	29e940 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xe0>
  29ecd4:	ae01      	add	r6, sp, #4
  29ecd6:	1c30      	adds	r0, r6, #0
  29ecd8:	1c29      	adds	r1, r5, #0
  29ecda:	f7fe ff3b 	bl	29db54 <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  29ecde:	492e      	ldr	r1, [pc, #184]	(29ed98 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x538>)
  29ece0:	22ff      	movs	r2, #255
  29ece2:	0052      	lsls	r2, r2, #1
  29ece4:	1861      	adds	r1, r4, r1
  29ece6:	2070      	movs	r0, #112
  29ece8:	f7fe fe8c 	bl	29da04 <_ZnwjPKci>
  29ecec:	1c04      	adds	r4, r0, #0
  29ecee:	f086 f811 	bl	324d14 <_ZN5MetroC1Ev>
  29ecf2:	1c20      	adds	r0, r4, #0
  29ecf4:	1c31      	adds	r1, r6, #0
  29ecf6:	f085 fddd 	bl	3248b4 <_ZN5Metro4LoadERKN7Structs5MetroE>
  29ecfa:	6823      	ldr	r3, [r4, #0]
  29ecfc:	1c20      	adds	r0, r4, #0
  29ecfe:	6c1b      	ldr	r3, [r3, #64]
  29ed00:	4798      	blx	r3
  29ed02:	e61d      	b.n	29e940 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xe0>
  29ed04:	ae01      	add	r6, sp, #4
  29ed06:	1c30      	adds	r0, r6, #0
  29ed08:	1c29      	adds	r1, r5, #0
  29ed0a:	f7ff f909 	bl	29df20 <_ZN7Structs7EnvZone4ReadER10DataStream>
  29ed0e:	4922      	ldr	r1, [pc, #136]	(29ed98 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x538>)
  29ed10:	4a24      	ldr	r2, [pc, #144]	(29eda4 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x544>)
  29ed12:	2064      	movs	r0, #100
  29ed14:	1861      	adds	r1, r4, r1
  29ed16:	f7fe fe75 	bl	29da04 <_ZnwjPKci>
  29ed1a:	1c04      	adds	r4, r0, #0
  29ed1c:	f082 fd0a 	bl	321734 <_ZN7EnvZoneC1Ev>
  29ed20:	1c20      	adds	r0, r4, #0
  29ed22:	1c31      	adds	r1, r6, #0
  29ed24:	f082 fb1c 	bl	321360 <_ZN7EnvZone4LoadERKN7Structs7EnvZoneE>
  29ed28:	6823      	ldr	r3, [r4, #0]
  29ed2a:	1c20      	adds	r0, r4, #0
  29ed2c:	6c1b      	ldr	r3, [r3, #64]
  29ed2e:	4798      	blx	r3
  29ed30:	e606      	b.n	29e940 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xe0>
  29ed32:	2400      	movs	r4, #0
  29ed34:	2000      	movs	r0, #0
  29ed36:	e699      	b.n	29ea6c <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x20c>
  29ed38:	ae01      	add	r6, sp, #4
  29ed3a:	1c30      	adds	r0, r6, #0
  29ed3c:	1c29      	adds	r1, r5, #0
  29ed3e:	f7ff f85f 	bl	29de00 <_ZN7Structs9SpawnZone4ReadER10DataStream>
  29ed42:	4915      	ldr	r1, [pc, #84]	(29ed98 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x538>)
  29ed44:	4a18      	ldr	r2, [pc, #96]	(29eda8 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x548>)
  29ed46:	2090      	movs	r0, #144
  29ed48:	1861      	adds	r1, r4, r1
  29ed4a:	f7fe fe5b 	bl	29da04 <_ZnwjPKci>
  29ed4e:	1c04      	adds	r4, r0, #0
  29ed50:	f08f fdc8 	bl	32e8e4 <_ZN9SpawnZoneC1Ev>
  29ed54:	6823      	ldr	r3, [r4, #0]
  29ed56:	1c20      	adds	r0, r4, #0
  29ed58:	1c31      	adds	r1, r6, #0
  29ed5a:	689b      	ldr	r3, [r3, #8]
  29ed5c:	4798      	blx	r3
  29ed5e:	2400      	movs	r4, #0
  29ed60:	e5ee      	b.n	29e940 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xe0>
  29ed62:	2300      	movs	r3, #0
  29ed64:	681b      	ldr	r3, [r3, #0]
  29ed66:	2400      	movs	r4, #0
  29ed68:	2000      	movs	r0, #0
  29ed6a:	68db      	ldr	r3, [r3, #12]
  29ed6c:	e760      	b.n	29ec30 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x3d0>
  29ed6e:	ae01      	add	r6, sp, #4
  29ed70:	1c30      	adds	r0, r6, #0
  29ed72:	1c29      	adds	r1, r5, #0
  29ed74:	f7ff f80e 	bl	29dd94 <_ZN7Structs10SpawnPoint4ReadER10DataStream>
  29ed78:	4907      	ldr	r1, [pc, #28]	(29ed98 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x538>)
  29ed7a:	4a0c      	ldr	r2, [pc, #48]	(29edac <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0x54c>)
  29ed7c:	2030      	movs	r0, #48
  29ed7e:	1861      	adds	r1, r4, r1
  29ed80:	f7fe fe40 	bl	29da04 <_ZnwjPKci>
  29ed84:	1c04      	adds	r4, r0, #0
  29ed86:	f08f fbe3 	bl	32e550 <_ZN10SpawnPointC1Ev>
  29ed8a:	1c20      	adds	r0, r4, #0
  29ed8c:	1c31      	adds	r1, r6, #0
  29ed8e:	f08f faef 	bl	32e370 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE>
  29ed92:	2400      	movs	r4, #0
  29ed94:	e5d4      	b.n	29e940 <_ZN17GameObjectManager14LoadGameObjectER10DataStream+0xe0>
  29ed96:	46c0      	nop			(mov r8, r8)
  29ed98:	fff456e8 	.word	0xfff456e8
  29ed9c:	000001fd 	.word	0x000001fd
  29eda0:	000001fb 	.word	0x000001fb
  29eda4:	000001ff 	.word	0x000001ff
  29eda8:	0000020e 	.word	0x0000020e
  29edac:	00000206 	.word	0x00000206
