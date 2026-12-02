/* _ZN7Vehicle13dropSceneNodeEv
 * Vehicle::dropSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65075
 * Address: 0x0034bb5d  Size: 0x14e
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65075
 * Status: analysis listing
 */

0034bb5c <_ZN7Vehicle13dropSceneNodeEv>:
  34bb5c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  34bb5e:	4657      	mov	r7, sl
  34bb60:	4646      	mov	r6, r8
  34bb62:	b4c0      	push	{r6, r7}
  34bb64:	259c      	movs	r5, #156
  34bb66:	00ad      	lsls	r5, r5, #2
  34bb68:	1c04      	adds	r4, r0, #0
  34bb6a:	6906      	ldr	r6, [r0, #16]
  34bb6c:	5940      	ldr	r0, [r0, r5]
  34bb6e:	2800      	cmp	r0, #0
  34bb70:	d00a      	beq.n	34bb88 <_ZN7Vehicle13dropSceneNodeEv+0x2c>
  34bb72:	6803      	ldr	r3, [r0, #0]
  34bb74:	2100      	movs	r1, #0
  34bb76:	6c9b      	ldr	r3, [r3, #72]
  34bb78:	4798      	blx	r3
  34bb7a:	6833      	ldr	r3, [r6, #0]
  34bb7c:	5961      	ldr	r1, [r4, r5]
  34bb7e:	1c30      	adds	r0, r6, #0
  34bb80:	6ddb      	ldr	r3, [r3, #92]
  34bb82:	4798      	blx	r3
  34bb84:	2300      	movs	r3, #0
  34bb86:	5163      	str	r3, [r4, r5]
  34bb88:	1c20      	adds	r0, r4, #0
  34bb8a:	f756 f933 	bl	2a1df4 <_ZN11LevelObject13dropSceneNodeEv>
  34bb8e:	22e3      	movs	r2, #227
  34bb90:	2300      	movs	r3, #0
  34bb92:	0092      	lsls	r2, r2, #2
  34bb94:	50a3      	str	r3, [r4, r2]
  34bb96:	22a3      	movs	r2, #163
  34bb98:	0092      	lsls	r2, r2, #2
  34bb9a:	50a3      	str	r3, [r4, r2]
  34bb9c:	22a4      	movs	r2, #164
  34bb9e:	0092      	lsls	r2, r2, #2
  34bba0:	50a3      	str	r3, [r4, r2]
  34bba2:	22a8      	movs	r2, #168
  34bba4:	0052      	lsls	r2, r2, #1
  34bba6:	50a3      	str	r3, [r4, r2]
  34bba8:	22aa      	movs	r2, #170
  34bbaa:	0052      	lsls	r2, r2, #1
  34bbac:	50a3      	str	r3, [r4, r2]
  34bbae:	22ac      	movs	r2, #172
  34bbb0:	0052      	lsls	r2, r2, #1
  34bbb2:	50a3      	str	r3, [r4, r2]
  34bbb4:	22ae      	movs	r2, #174
  34bbb6:	0052      	lsls	r2, r2, #1
  34bbb8:	50a3      	str	r3, [r4, r2]
  34bbba:	22b0      	movs	r2, #176
  34bbbc:	0052      	lsls	r2, r2, #1
  34bbbe:	50a3      	str	r3, [r4, r2]
  34bbc0:	22b2      	movs	r2, #178
  34bbc2:	0052      	lsls	r2, r2, #1
  34bbc4:	50a3      	str	r3, [r4, r2]
  34bbc6:	22de      	movs	r2, #222
  34bbc8:	0052      	lsls	r2, r2, #1
  34bbca:	58a0      	ldr	r0, [r4, r2]
  34bbcc:	50a3      	str	r3, [r4, r2]
  34bbce:	2800      	cmp	r0, #0
  34bbd0:	d001      	beq.n	34bbd6 <_ZN7Vehicle13dropSceneNodeEv+0x7a>
  34bbd2:	f736 fa8b 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  34bbd6:	23e0      	movs	r3, #224
  34bbd8:	005b      	lsls	r3, r3, #1
  34bbda:	58e0      	ldr	r0, [r4, r3]
  34bbdc:	2200      	movs	r2, #0
  34bbde:	50e2      	str	r2, [r4, r3]
  34bbe0:	2800      	cmp	r0, #0
  34bbe2:	d001      	beq.n	34bbe8 <_ZN7Vehicle13dropSceneNodeEv+0x8c>
  34bbe4:	f736 fa82 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  34bbe8:	23e2      	movs	r3, #226
  34bbea:	005b      	lsls	r3, r3, #1
  34bbec:	2200      	movs	r2, #0
  34bbee:	50e2      	str	r2, [r4, r3]
  34bbf0:	2384      	movs	r3, #132
  34bbf2:	58e3      	ldr	r3, [r4, r3]
  34bbf4:	2b00      	cmp	r3, #0
  34bbf6:	dd0a      	ble.n	34bc0e <_ZN7Vehicle13dropSceneNodeEv+0xb2>
  34bbf8:	2300      	movs	r3, #0
  34bbfa:	2688      	movs	r6, #136
  34bbfc:	2500      	movs	r5, #0
  34bbfe:	2084      	movs	r0, #132
  34bc00:	59a1      	ldr	r1, [r4, r6]
  34bc02:	3301      	adds	r3, #1
  34bc04:	508d      	str	r5, [r1, r2]
  34bc06:	5821      	ldr	r1, [r4, r0]
  34bc08:	3248      	adds	r2, #72
  34bc0a:	4299      	cmp	r1, r3
  34bc0c:	dcf8      	bgt.n	34bc00 <_ZN7Vehicle13dropSceneNodeEv+0xa4>
  34bc0e:	239e      	movs	r3, #158
  34bc10:	2700      	movs	r7, #0
  34bc12:	009b      	lsls	r3, r3, #2
  34bc14:	50e7      	str	r7, [r4, r3]
  34bc16:	23b0      	movs	r3, #176
  34bc18:	009b      	lsls	r3, r3, #2
  34bc1a:	50e7      	str	r7, [r4, r3]
  34bc1c:	f767 fe84 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  34bc20:	25af      	movs	r5, #175
  34bc22:	23ae      	movs	r3, #174
  34bc24:	009b      	lsls	r3, r3, #2
  34bc26:	00ad      	lsls	r5, r5, #2
  34bc28:	58e1      	ldr	r1, [r4, r3]
  34bc2a:	5962      	ldr	r2, [r4, r5]
  34bc2c:	4680      	mov	r8, r0
  34bc2e:	26b2      	movs	r6, #178
  34bc30:	f767 fc0e 	bl	2b3450 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  34bc34:	23b1      	movs	r3, #177
  34bc36:	009b      	lsls	r3, r3, #2
  34bc38:	00b6      	lsls	r6, r6, #2
  34bc3a:	58e1      	ldr	r1, [r4, r3]
  34bc3c:	59a2      	ldr	r2, [r4, r6]
  34bc3e:	4640      	mov	r0, r8
  34bc40:	f767 fc06 	bl	2b3450 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  34bc44:	23b3      	movs	r3, #179
  34bc46:	009b      	lsls	r3, r3, #2
  34bc48:	5167      	str	r7, [r4, r5]
  34bc4a:	18e5      	adds	r5, r4, r3
  34bc4c:	2301      	movs	r3, #1
  34bc4e:	425b      	negs	r3, r3
  34bc50:	51a7      	str	r7, [r4, r6]
  34bc52:	469a      	mov	sl, r3
  34bc54:	2600      	movs	r6, #0
  34bc56:	68e8      	ldr	r0, [r5, #12]
  34bc58:	2800      	cmp	r0, #0
  34bc5a:	d003      	beq.n	34bc64 <_ZN7Vehicle13dropSceneNodeEv+0x108>
  34bc5c:	6803      	ldr	r3, [r0, #0]
  34bc5e:	6869      	ldr	r1, [r5, #4]
  34bc60:	6e1b      	ldr	r3, [r3, #96]
  34bc62:	4798      	blx	r3
  34bc64:	6928      	ldr	r0, [r5, #16]
  34bc66:	2800      	cmp	r0, #0
  34bc68:	d003      	beq.n	34bc72 <_ZN7Vehicle13dropSceneNodeEv+0x116>
  34bc6a:	6803      	ldr	r3, [r0, #0]
  34bc6c:	68a9      	ldr	r1, [r5, #8]
  34bc6e:	6e1b      	ldr	r3, [r3, #96]
  34bc70:	4798      	blx	r3
  34bc72:	6829      	ldr	r1, [r5, #0]
  34bc74:	686a      	ldr	r2, [r5, #4]
  34bc76:	4640      	mov	r0, r8
  34bc78:	f767 fbea 	bl	2b3450 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  34bc7c:	6829      	ldr	r1, [r5, #0]
  34bc7e:	68aa      	ldr	r2, [r5, #8]
  34bc80:	4640      	mov	r0, r8
  34bc82:	f767 fbe5 	bl	2b3450 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  34bc86:	3701      	adds	r7, #1
  34bc88:	4653      	mov	r3, sl
  34bc8a:	60ae      	str	r6, [r5, #8]
  34bc8c:	606e      	str	r6, [r5, #4]
  34bc8e:	612e      	str	r6, [r5, #16]
  34bc90:	60ee      	str	r6, [r5, #12]
  34bc92:	602b      	str	r3, [r5, #0]
  34bc94:	3524      	adds	r5, #36
  34bc96:	2f03      	cmp	r7, #3
  34bc98:	d1dd      	bne.n	34bc56 <_ZN7Vehicle13dropSceneNodeEv+0xfa>
  34bc9a:	23fb      	movs	r3, #251
  34bc9c:	009b      	lsls	r3, r3, #2
  34bc9e:	2201      	movs	r2, #1
  34bca0:	54e2      	strb	r2, [r4, r3]
  34bca2:	bc0c      	pop	{r2, r3}
  34bca4:	4690      	mov	r8, r2
  34bca6:	469a      	mov	sl, r3
  34bca8:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
