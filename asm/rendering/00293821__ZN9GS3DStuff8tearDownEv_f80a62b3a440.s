/* _ZN9GS3DStuff8tearDownEv
 * GS3DStuff::tearDown()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52531
 * Address: 0x00293821  Size: 0x22c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52531
 * Status: analysis listing
 */

00293820 <_ZN9GS3DStuff8tearDownEv>:
  293820:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  293822:	4c74      	ldr	r4, [pc, #464]	(2939f4 <_ZN9GS3DStuff8tearDownEv+0x1d4>)
  293824:	4b74      	ldr	r3, [pc, #464]	(2939f8 <_ZN9GS3DStuff8tearDownEv+0x1d8>)
  293826:	4e75      	ldr	r6, [pc, #468]	(2939fc <_ZN9GS3DStuff8tearDownEv+0x1dc>)
  293828:	447c      	add	r4, pc
  29382a:	58e3      	ldr	r3, [r4, r3]
  29382c:	6818      	ldr	r0, [r3, #0]
  29382e:	f00a f8ef 	bl	29da10 <_ZN17GameObjectManager5ClearEv>
  293832:	f093 fe7d 	bl	327530 <_ZN6Player12DeletePlayerEv>
  293836:	f09a febb 	bl	32e5b0 <_ZN10SpawnPoint22ClearAllSpawnInstancesEv>
  29383a:	f020 f875 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  29383e:	f020 fa85 	bl	2b3d4c <_ZN16SceneNodeManager8tearDownEv>
  293842:	f081 f845 	bl	3148d0 <_Z15DeinitAllInOnesv>
  293846:	f035 fcd9 	bl	2c91fc <_ZN15BehaviorManager8tearDownEv>
  29384a:	f0d9 fe07 	bl	36d45c <_ZN19CharacterSFXManager14deleteInstanceEv>
  29384e:	f08c f90f 	bl	31fa70 <_ZN7DayTime6deinitEv>
  293852:	f036 fb03 	bl	2c9e5c <_ZN18WantedLevelManager13CleanInstanceEv>
  293856:	59a3      	ldr	r3, [r4, r6]
  293858:	685a      	ldr	r2, [r3, #4]
  29385a:	681b      	ldr	r3, [r3, #0]
  29385c:	1ad1      	subs	r1, r2, r3
  29385e:	1089      	asrs	r1, r1, #2
  293860:	2900      	cmp	r1, #0
  293862:	d00f      	beq.n	293884 <_ZN9GS3DStuff8tearDownEv+0x64>
  293864:	2100      	movs	r1, #0
  293866:	2500      	movs	r5, #0
  293868:	0089      	lsls	r1, r1, #2
  29386a:	58c8      	ldr	r0, [r1, r3]
  29386c:	3501      	adds	r5, #1
  29386e:	6803      	ldr	r3, [r0, #0]
  293870:	6e9b      	ldr	r3, [r3, #104]
  293872:	4798      	blx	r3
  293874:	59a3      	ldr	r3, [r4, r6]
  293876:	1c29      	adds	r1, r5, #0
  293878:	685a      	ldr	r2, [r3, #4]
  29387a:	681b      	ldr	r3, [r3, #0]
  29387c:	1ad0      	subs	r0, r2, r3
  29387e:	1080      	asrs	r0, r0, #2
  293880:	42a8      	cmp	r0, r5
  293882:	d8f1      	bhi.n	293868 <_ZN9GS3DStuff8tearDownEv+0x48>
  293884:	429a      	cmp	r2, r3
  293886:	d001      	beq.n	29388c <_ZN9GS3DStuff8tearDownEv+0x6c>
  293888:	59a2      	ldr	r2, [r4, r6]
  29388a:	6053      	str	r3, [r2, #4]
  29388c:	f7ee fdbc 	bl	282408 <_ZN11Application11GetInstanceEv>
  293890:	4b5b      	ldr	r3, [pc, #364]	(293a00 <_ZN9GS3DStuff8tearDownEv+0x1e0>)
  293892:	58e0      	ldr	r0, [r4, r3]
  293894:	f7fb fa2a 	bl	28ecec <_Z5DropZIN6glitch5scene10ISceneNodeEEvRPT_>
  293898:	4b5a      	ldr	r3, [pc, #360]	(293a04 <_ZN9GS3DStuff8tearDownEv+0x1e4>)
  29389a:	58e0      	ldr	r0, [r4, r3]
  29389c:	f7fb fa26 	bl	28ecec <_Z5DropZIN6glitch5scene10ISceneNodeEEvRPT_>
  2938a0:	4b59      	ldr	r3, [pc, #356]	(293a08 <_ZN9GS3DStuff8tearDownEv+0x1e8>)
  2938a2:	58e0      	ldr	r0, [r4, r3]
  2938a4:	f7fb fa34 	bl	28ed10 <_Z5DropZIN6glitch5scene19CBillboardSceneNodeEEvRPT_>
  2938a8:	4b58      	ldr	r3, [pc, #352]	(293a0c <_ZN9GS3DStuff8tearDownEv+0x1ec>)
  2938aa:	58e0      	ldr	r0, [r4, r3]
  2938ac:	f7fb fa30 	bl	28ed10 <_Z5DropZIN6glitch5scene19CBillboardSceneNodeEEvRPT_>
  2938b0:	4b57      	ldr	r3, [pc, #348]	(293a10 <_ZN9GS3DStuff8tearDownEv+0x1f0>)
  2938b2:	58e5      	ldr	r5, [r4, r3]
  2938b4:	6828      	ldr	r0, [r5, #0]
  2938b6:	2800      	cmp	r0, #0
  2938b8:	d00b      	beq.n	2938d2 <_ZN9GS3DStuff8tearDownEv+0xb2>
  2938ba:	6803      	ldr	r3, [r0, #0]
  2938bc:	6e9b      	ldr	r3, [r3, #104]
  2938be:	4798      	blx	r3
  2938c0:	682b      	ldr	r3, [r5, #0]
  2938c2:	681a      	ldr	r2, [r3, #0]
  2938c4:	3a0c      	subs	r2, #12
  2938c6:	6810      	ldr	r0, [r2, #0]
  2938c8:	1818      	adds	r0, r3, r0
  2938ca:	f7ee fc0f 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2938ce:	2300      	movs	r3, #0
  2938d0:	602b      	str	r3, [r5, #0]
  2938d2:	4b50      	ldr	r3, [pc, #320]	(293a14 <_ZN9GS3DStuff8tearDownEv+0x1f4>)
  2938d4:	58e0      	ldr	r0, [r4, r3]
  2938d6:	f7fb fa09 	bl	28ecec <_Z5DropZIN6glitch5scene10ISceneNodeEEvRPT_>
  2938da:	4b4f      	ldr	r3, [pc, #316]	(293a18 <_ZN9GS3DStuff8tearDownEv+0x1f8>)
  2938dc:	2200      	movs	r2, #0
  2938de:	58e3      	ldr	r3, [r4, r3]
  2938e0:	6818      	ldr	r0, [r3, #0]
  2938e2:	601a      	str	r2, [r3, #0]
  2938e4:	2800      	cmp	r0, #0
  2938e6:	d001      	beq.n	2938ec <_ZN9GS3DStuff8tearDownEv+0xcc>
  2938e8:	f7ee fc00 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2938ec:	4b4b      	ldr	r3, [pc, #300]	(293a1c <_ZN9GS3DStuff8tearDownEv+0x1fc>)
  2938ee:	58e5      	ldr	r5, [r4, r3]
  2938f0:	6828      	ldr	r0, [r5, #0]
  2938f2:	2800      	cmp	r0, #0
  2938f4:	d00b      	beq.n	29390e <_ZN9GS3DStuff8tearDownEv+0xee>
  2938f6:	6803      	ldr	r3, [r0, #0]
  2938f8:	6e9b      	ldr	r3, [r3, #104]
  2938fa:	4798      	blx	r3
  2938fc:	682b      	ldr	r3, [r5, #0]
  2938fe:	681a      	ldr	r2, [r3, #0]
  293900:	3a0c      	subs	r2, #12
  293902:	6810      	ldr	r0, [r2, #0]
  293904:	1818      	adds	r0, r3, r0
  293906:	f7ee fbf1 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  29390a:	2300      	movs	r3, #0
  29390c:	602b      	str	r3, [r5, #0]
  29390e:	4b44      	ldr	r3, [pc, #272]	(293a20 <_ZN9GS3DStuff8tearDownEv+0x200>)
  293910:	4e44      	ldr	r6, [pc, #272]	(293a24 <_ZN9GS3DStuff8tearDownEv+0x204>)
  293912:	4f45      	ldr	r7, [pc, #276]	(293a28 <_ZN9GS3DStuff8tearDownEv+0x208>)
  293914:	58e0      	ldr	r0, [r4, r3]
  293916:	f7fb f9e9 	bl	28ecec <_Z5DropZIN6glitch5scene10ISceneNodeEEvRPT_>
  29391a:	4b44      	ldr	r3, [pc, #272]	(293a2c <_ZN9GS3DStuff8tearDownEv+0x20c>)
  29391c:	58e0      	ldr	r0, [r4, r3]
  29391e:	f7fb f9e5 	bl	28ecec <_Z5DropZIN6glitch5scene10ISceneNodeEEvRPT_>
  293922:	4b43      	ldr	r3, [pc, #268]	(293a30 <_ZN9GS3DStuff8tearDownEv+0x210>)
  293924:	58e0      	ldr	r0, [r4, r3]
  293926:	f7fb f9e1 	bl	28ecec <_Z5DropZIN6glitch5scene10ISceneNodeEEvRPT_>
  29392a:	59a3      	ldr	r3, [r4, r6]
  29392c:	59e5      	ldr	r5, [r4, r7]
  29392e:	681b      	ldr	r3, [r3, #0]
  293930:	18eb      	adds	r3, r5, r3
  293932:	42ab      	cmp	r3, r5
  293934:	d909      	bls.n	29394a <_ZN9GS3DStuff8tearDownEv+0x12a>
  293936:	1c28      	adds	r0, r5, #0
  293938:	f7fe fd14 	bl	292364 <_ZN11SSegmentExtD1Ev>
  29393c:	59a3      	ldr	r3, [r4, r6]
  29393e:	59e2      	ldr	r2, [r4, r7]
  293940:	3518      	adds	r5, #24
  293942:	681b      	ldr	r3, [r3, #0]
  293944:	18d3      	adds	r3, r2, r3
  293946:	429d      	cmp	r5, r3
  293948:	d3f5      	bcc.n	293936 <_ZN9GS3DStuff8tearDownEv+0x116>
  29394a:	59a2      	ldr	r2, [r4, r6]
  29394c:	2300      	movs	r3, #0
  29394e:	4e39      	ldr	r6, [pc, #228]	(293a34 <_ZN9GS3DStuff8tearDownEv+0x214>)
  293950:	6013      	str	r3, [r2, #0]
  293952:	4a39      	ldr	r2, [pc, #228]	(293a38 <_ZN9GS3DStuff8tearDownEv+0x218>)
  293954:	58a2      	ldr	r2, [r4, r2]
  293956:	6013      	str	r3, [r2, #0]
  293958:	4a38      	ldr	r2, [pc, #224]	(293a3c <_ZN9GS3DStuff8tearDownEv+0x21c>)
  29395a:	58a2      	ldr	r2, [r4, r2]
  29395c:	6013      	str	r3, [r2, #0]
  29395e:	f04d ff3f 	bl	2e17e0 <_ZN21CStreamTextureManager3GetEv>
  293962:	f04e f911 	bl	2e1b88 <_ZN21CStreamTextureManager6UninitEv>
  293966:	f0bd fb57 	bl	351018 <_ZN13CameraManager5cleanEv>
  29396a:	f014 fead 	bl	2a86c8 <_ZN16PhysicAttributes5CleanEv>
  29396e:	f08f fcc3 	bl	3232f8 <_ZN4Lock5cleanEv>
  293972:	f050 fea7 	bl	2e46c4 <_ZN18SideMissionManager5cleanEv>
  293976:	59a3      	ldr	r3, [r4, r6]
  293978:	681d      	ldr	r5, [r3, #0]
  29397a:	2d00      	cmp	r5, #0
  29397c:	d005      	beq.n	29398a <_ZN9GS3DStuff8tearDownEv+0x16a>
  29397e:	1c28      	adds	r0, r5, #0
  293980:	f090 fb2e 	bl	323fe0 <_ZN12MetroManagerD1Ev>
  293984:	1c28      	adds	r0, r5, #0
  293986:	f7ed fd4d 	bl	281424 <_ZdlPv>
  29398a:	59a3      	ldr	r3, [r4, r6]
  29398c:	2200      	movs	r2, #0
  29398e:	4d2c      	ldr	r5, [pc, #176]	(293a40 <_ZN9GS3DStuff8tearDownEv+0x220>)
  293990:	601a      	str	r2, [r3, #0]
  293992:	f011 fe6f 	bl	2a5674 <_ZN16PhysicAttributes10CleanWorldEv>
  293996:	f075 f9f7 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  29399a:	f073 faa3 	bl	306ee4 <_ZN13ScriptManager7disableEv>
  29399e:	5963      	ldr	r3, [r4, r5]
  2939a0:	6818      	ldr	r0, [r3, #0]
  2939a2:	2800      	cmp	r0, #0
  2939a4:	d002      	beq.n	2939ac <_ZN9GS3DStuff8tearDownEv+0x18c>
  2939a6:	6803      	ldr	r3, [r0, #0]
  2939a8:	685b      	ldr	r3, [r3, #4]
  2939aa:	4798      	blx	r3
  2939ac:	5963      	ldr	r3, [r4, r5]
  2939ae:	2200      	movs	r2, #0
  2939b0:	601a      	str	r2, [r3, #0]
  2939b2:	f00b ff79 	bl	29f8a8 <_ZN11LevelObject14freeHighlightsEv>
  2939b6:	f027 fa79 	bl	2baeac <_ZN3Map12FreeInstanceEv>
  2939ba:	f0d7 fcbd 	bl	36b338 <_ZN9CarSounds5CleanEv>
  2939be:	4b21      	ldr	r3, [pc, #132]	(293a44 <_ZN9GS3DStuff8tearDownEv+0x224>)
  2939c0:	58e3      	ldr	r3, [r4, r3]
  2939c2:	6818      	ldr	r0, [r3, #0]
  2939c4:	2800      	cmp	r0, #0
  2939c6:	d002      	beq.n	2939ce <_ZN9GS3DStuff8tearDownEv+0x1ae>
  2939c8:	6803      	ldr	r3, [r0, #0]
  2939ca:	685b      	ldr	r3, [r3, #4]
  2939cc:	4798      	blx	r3
  2939ce:	4e1e      	ldr	r6, [pc, #120]	(293a48 <_ZN9GS3DStuff8tearDownEv+0x228>)
  2939d0:	59a3      	ldr	r3, [r4, r6]
  2939d2:	681d      	ldr	r5, [r3, #0]
  2939d4:	2d00      	cmp	r5, #0
  2939d6:	d005      	beq.n	2939e4 <_ZN9GS3DStuff8tearDownEv+0x1c4>
  2939d8:	1c28      	adds	r0, r5, #0
  2939da:	f08d fa77 	bl	320ecc <_ZN10EnvZoneMgrD1Ev>
  2939de:	1c28      	adds	r0, r5, #0
  2939e0:	f7ed fd20 	bl	281424 <_ZdlPv>
  2939e4:	59a3      	ldr	r3, [r4, r6]
  2939e6:	2200      	movs	r2, #0
  2939e8:	601a      	str	r2, [r3, #0]
  2939ea:	f09c fc3d 	bl	330268 <_ZN16AnimationManager14deleteInstanceEv>
  2939ee:	f047 f81d 	bl	2daa2c <_Z14ClearMapTexMatv>
  2939f2:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2939f4:	003e035c 	.word	0x003e035c
  2939f8:	000021ac 	.word	0x000021ac
  2939fc:	00002f64 	.word	0x00002f64
  293a00:	00000be8 	.word	0x00000be8
  293a04:	00000f4c 	.word	0x00000f4c
  293a08:	000020f4 	.word	0x000020f4
  293a0c:	00000f58 	.word	0x00000f58
  293a10:	000004d4 	.word	0x000004d4
  293a14:	00000590 	.word	0x00000590
  293a18:	00000b24 	.word	0x00000b24
  293a1c:	0000068c 	.word	0x0000068c
  293a20:	00000bfc 	.word	0x00000bfc
  293a24:	00002418 	.word	0x00002418
  293a28:	00002a1c 	.word	0x00002a1c
  293a2c:	000012f4 	.word	0x000012f4
  293a30:	00003414 	.word	0x00003414
  293a34:	00000518 	.word	0x00000518
  293a38:	00001aec 	.word	0x00001aec
  293a3c:	00002000 	.word	0x00002000
  293a40:	00002560 	.word	0x00002560
  293a44:	00002c80 	.word	0x00002c80
  293a48:	00000b44 	.word	0x00000b44
