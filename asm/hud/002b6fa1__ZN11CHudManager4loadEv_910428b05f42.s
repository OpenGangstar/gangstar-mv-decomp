/* _ZN11CHudManager4loadEv
 * CHudManager::load()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62239
 * Address: 0x002b6fa1  Size: 0xb72
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62239
 * Status: analysis listing
 */

002b6fa0 <_ZN11CHudManager4loadEv>:
  2b6fa0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b6fa2:	465f      	mov	r7, fp
  2b6fa4:	4656      	mov	r6, sl
  2b6fa6:	464d      	mov	r5, r9
  2b6fa8:	4644      	mov	r4, r8
  2b6faa:	b4f0      	push	{r4, r5, r6, r7}
  2b6fac:	4dfc      	ldr	r5, [pc, #1008]	(2b73a0 <_ZN11CHudManager4loadEv+0x400>)
  2b6fae:	4ffd      	ldr	r7, [pc, #1012]	(2b73a4 <_ZN11CHudManager4loadEv+0x404>)
  2b6fb0:	b0a5      	sub	sp, #148
  2b6fb2:	447d      	add	r5, pc
  2b6fb4:	1c04      	adds	r4, r0, #0
  2b6fb6:	2301      	movs	r3, #1
  2b6fb8:	2273      	movs	r2, #115
  2b6fba:	19e9      	adds	r1, r5, r7
  2b6fbc:	2034      	movs	r0, #52
  2b6fbe:	f7ca faaf 	bl	281520 <_Z11CustomAllocjPKcii>
  2b6fc2:	49f9      	ldr	r1, [pc, #996]	(2b73a8 <_ZN11CHudManager4loadEv+0x408>)
  2b6fc4:	1c06      	adds	r6, r0, #0
  2b6fc6:	1869      	adds	r1, r5, r1
  2b6fc8:	f0ad fdae 	bl	364b28 <_ZN7ASpriteC1EPKc>
  2b6fcc:	2100      	movs	r1, #0
  2b6fce:	2200      	movs	r2, #0
  2b6fd0:	6266      	str	r6, [r4, #36]
  2b6fd2:	1c30      	adds	r0, r6, #0
  2b6fd4:	f0ac fc5a 	bl	36388c <_ZN7ASprite9MakeImageEij>
  2b6fd8:	6a62      	ldr	r2, [r4, #36]
  2b6fda:	2321      	movs	r3, #33
  2b6fdc:	2100      	movs	r1, #0
  2b6fde:	54d1      	strb	r1, [r2, r3]
  2b6fe0:	6a63      	ldr	r3, [r4, #36]
  2b6fe2:	68db      	ldr	r3, [r3, #12]
  2b6fe4:	9323      	str	r3, [sp, #140]
  2b6fe6:	2b00      	cmp	r3, #0
  2b6fe8:	d002      	beq.n	2b6ff0 <_ZN11CHudManager4loadEv+0x50>
  2b6fea:	685a      	ldr	r2, [r3, #4]
  2b6fec:	3201      	adds	r2, #1
  2b6fee:	605a      	str	r2, [r3, #4]
  2b6ff0:	a823      	add	r0, sp, #140
  2b6ff2:	f0ae f8d5 	bl	3651a0 <_ZN7ASprite14CreateRendererEN5boost13intrusive_ptrIN6glitch5video8ITextureEEE>
  2b6ff6:	9823      	ldr	r0, [sp, #140]
  2b6ff8:	2800      	cmp	r0, #0
  2b6ffa:	d001      	beq.n	2b7000 <_ZN11CHudManager4loadEv+0x60>
  2b6ffc:	f7cb f876 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2b7000:	19ed      	adds	r5, r5, r7
  2b7002:	1c29      	adds	r1, r5, #0
  2b7004:	2279      	movs	r2, #121
  2b7006:	2301      	movs	r3, #1
  2b7008:	208c      	movs	r0, #140
  2b700a:	f7ca fa89 	bl	281520 <_Z11CustomAllocjPKcii>
  2b700e:	6a61      	ldr	r1, [r4, #36]
  2b7010:	1c06      	adds	r6, r0, #0
  2b7012:	2200      	movs	r2, #0
  2b7014:	2301      	movs	r3, #1
  2b7016:	f001 fd69 	bl	2b8aec <_ZN11AnalogStickC1EP7ASpriteii>
  2b701a:	1c29      	adds	r1, r5, #0
  2b701c:	2301      	movs	r3, #1
  2b701e:	62a6      	str	r6, [r4, #40]
  2b7020:	227a      	movs	r2, #122
  2b7022:	2074      	movs	r0, #116
  2b7024:	f7ca fa7c 	bl	281520 <_Z11CustomAllocjPKcii>
  2b7028:	6a61      	ldr	r1, [r4, #36]
  2b702a:	1c06      	adds	r6, r0, #0
  2b702c:	227b      	movs	r2, #123
  2b702e:	f009 fd6f 	bl	2c0b10 <_ZN5WheelC1EP7ASpritei>
  2b7032:	1c29      	adds	r1, r5, #0
  2b7034:	62e6      	str	r6, [r4, #44]
  2b7036:	227d      	movs	r2, #125
  2b7038:	2301      	movs	r3, #1
  2b703a:	205c      	movs	r0, #92
  2b703c:	f7ca fa70 	bl	281520 <_Z11CustomAllocjPKcii>
  2b7040:	2601      	movs	r6, #1
  2b7042:	1c07      	adds	r7, r0, #0
  2b7044:	6a61      	ldr	r1, [r4, #36]
  2b7046:	2271      	movs	r2, #113
  2b7048:	2302      	movs	r3, #2
  2b704a:	9600      	str	r6, [sp, #0]
  2b704c:	f008 fda4 	bl	2bfb98 <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  2b7050:	1c29      	adds	r1, r5, #0
  2b7052:	6327      	str	r7, [r4, #48]
  2b7054:	227e      	movs	r2, #126
  2b7056:	2301      	movs	r3, #1
  2b7058:	205c      	movs	r0, #92
  2b705a:	f7ca fa61 	bl	281520 <_Z11CustomAllocjPKcii>
  2b705e:	6a61      	ldr	r1, [r4, #36]
  2b7060:	1c07      	adds	r7, r0, #0
  2b7062:	2270      	movs	r2, #112
  2b7064:	2300      	movs	r3, #0
  2b7066:	9600      	str	r6, [sp, #0]
  2b7068:	f008 fd96 	bl	2bfb98 <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  2b706c:	1c29      	adds	r1, r5, #0
  2b706e:	6367      	str	r7, [r4, #52]
  2b7070:	227f      	movs	r2, #127
  2b7072:	2301      	movs	r3, #1
  2b7074:	205c      	movs	r0, #92
  2b7076:	f7ca fa53 	bl	281520 <_Z11CustomAllocjPKcii>
  2b707a:	6a61      	ldr	r1, [r4, #36]
  2b707c:	1c07      	adds	r7, r0, #0
  2b707e:	2272      	movs	r2, #114
  2b7080:	2304      	movs	r3, #4
  2b7082:	9600      	str	r6, [sp, #0]
  2b7084:	f008 fd88 	bl	2bfb98 <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  2b7088:	1c29      	adds	r1, r5, #0
  2b708a:	63a7      	str	r7, [r4, #56]
  2b708c:	2280      	movs	r2, #128
  2b708e:	2301      	movs	r3, #1
  2b7090:	205c      	movs	r0, #92
  2b7092:	f7ca fa45 	bl	281520 <_Z11CustomAllocjPKcii>
  2b7096:	6a61      	ldr	r1, [r4, #36]
  2b7098:	1c07      	adds	r7, r0, #0
  2b709a:	2273      	movs	r2, #115
  2b709c:	2305      	movs	r3, #5
  2b709e:	9600      	str	r6, [sp, #0]
  2b70a0:	f008 fd7a 	bl	2bfb98 <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  2b70a4:	1c29      	adds	r1, r5, #0
  2b70a6:	63e7      	str	r7, [r4, #60]
  2b70a8:	2281      	movs	r2, #129
  2b70aa:	2301      	movs	r3, #1
  2b70ac:	205c      	movs	r0, #92
  2b70ae:	f7ca fa37 	bl	281520 <_Z11CustomAllocjPKcii>
  2b70b2:	6a61      	ldr	r1, [r4, #36]
  2b70b4:	1c07      	adds	r7, r0, #0
  2b70b6:	22b6      	movs	r2, #182
  2b70b8:	2304      	movs	r3, #4
  2b70ba:	9600      	str	r6, [sp, #0]
  2b70bc:	f008 fd6c 	bl	2bfb98 <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  2b70c0:	1c29      	adds	r1, r5, #0
  2b70c2:	6427      	str	r7, [r4, #64]
  2b70c4:	2282      	movs	r2, #130
  2b70c6:	2301      	movs	r3, #1
  2b70c8:	205c      	movs	r0, #92
  2b70ca:	f7ca fa29 	bl	281520 <_Z11CustomAllocjPKcii>
  2b70ce:	6a61      	ldr	r1, [r4, #36]
  2b70d0:	1c07      	adds	r7, r0, #0
  2b70d2:	22b7      	movs	r2, #183
  2b70d4:	2305      	movs	r3, #5
  2b70d6:	9600      	str	r6, [sp, #0]
  2b70d8:	f008 fd5e 	bl	2bfb98 <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  2b70dc:	1c29      	adds	r1, r5, #0
  2b70de:	6467      	str	r7, [r4, #68]
  2b70e0:	2284      	movs	r2, #132
  2b70e2:	2301      	movs	r3, #1
  2b70e4:	2088      	movs	r0, #136
  2b70e6:	f7ca fa1b 	bl	281520 <_Z11CustomAllocjPKcii>
  2b70ea:	6a61      	ldr	r1, [r4, #36]
  2b70ec:	1c07      	adds	r7, r0, #0
  2b70ee:	226c      	movs	r2, #108
  2b70f0:	236d      	movs	r3, #109
  2b70f2:	9600      	str	r6, [sp, #0]
  2b70f4:	f007 f9f2 	bl	2be4dc <_ZN12SlideControlC1EP7ASpriteiiNS_16SlideControlModeE>
  2b70f8:	1c29      	adds	r1, r5, #0
  2b70fa:	6567      	str	r7, [r4, #84]
  2b70fc:	2285      	movs	r2, #133
  2b70fe:	2301      	movs	r3, #1
  2b7100:	2088      	movs	r0, #136
  2b7102:	f7ca fa0d 	bl	281520 <_Z11CustomAllocjPKcii>
  2b7106:	2200      	movs	r2, #0
  2b7108:	4693      	mov	fp, r2
  2b710a:	1c07      	adds	r7, r0, #0
  2b710c:	6a61      	ldr	r1, [r4, #36]
  2b710e:	9200      	str	r2, [sp, #0]
  2b7110:	236f      	movs	r3, #111
  2b7112:	226e      	movs	r2, #110
  2b7114:	f007 f9e2 	bl	2be4dc <_ZN12SlideControlC1EP7ASpriteiiNS_16SlideControlModeE>
  2b7118:	1c29      	adds	r1, r5, #0
  2b711a:	65a7      	str	r7, [r4, #88]
  2b711c:	2287      	movs	r2, #135
  2b711e:	2301      	movs	r3, #1
  2b7120:	205c      	movs	r0, #92
  2b7122:	f7ca f9fd 	bl	281520 <_Z11CustomAllocjPKcii>
  2b7126:	6a61      	ldr	r1, [r4, #36]
  2b7128:	1c07      	adds	r7, r0, #0
  2b712a:	226a      	movs	r2, #106
  2b712c:	2302      	movs	r3, #2
  2b712e:	9600      	str	r6, [sp, #0]
  2b7130:	f008 fd32 	bl	2bfb98 <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  2b7134:	1c29      	adds	r1, r5, #0
  2b7136:	65e7      	str	r7, [r4, #92]
  2b7138:	2288      	movs	r2, #136
  2b713a:	2301      	movs	r3, #1
  2b713c:	205c      	movs	r0, #92
  2b713e:	f7ca f9ef 	bl	281520 <_Z11CustomAllocjPKcii>
  2b7142:	6a61      	ldr	r1, [r4, #36]
  2b7144:	1c07      	adds	r7, r0, #0
  2b7146:	226b      	movs	r2, #107
  2b7148:	2300      	movs	r3, #0
  2b714a:	9600      	str	r6, [sp, #0]
  2b714c:	f008 fd24 	bl	2bfb98 <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  2b7150:	1c29      	adds	r1, r5, #0
  2b7152:	6627      	str	r7, [r4, #96]
  2b7154:	2289      	movs	r2, #137
  2b7156:	2301      	movs	r3, #1
  2b7158:	205c      	movs	r0, #92
  2b715a:	f7ca f9e1 	bl	281520 <_Z11CustomAllocjPKcii>
  2b715e:	6a61      	ldr	r1, [r4, #36]
  2b7160:	1c07      	adds	r7, r0, #0
  2b7162:	22b5      	movs	r2, #181
  2b7164:	2302      	movs	r3, #2
  2b7166:	9600      	str	r6, [sp, #0]
  2b7168:	f008 fd16 	bl	2bfb98 <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  2b716c:	1c29      	adds	r1, r5, #0
  2b716e:	6667      	str	r7, [r4, #100]
  2b7170:	228a      	movs	r2, #138
  2b7172:	2301      	movs	r3, #1
  2b7174:	205c      	movs	r0, #92
  2b7176:	f7ca f9d3 	bl	281520 <_Z11CustomAllocjPKcii>
  2b717a:	6a61      	ldr	r1, [r4, #36]
  2b717c:	1c07      	adds	r7, r0, #0
  2b717e:	22b4      	movs	r2, #180
  2b7180:	2300      	movs	r3, #0
  2b7182:	9600      	str	r6, [sp, #0]
  2b7184:	f008 fd08 	bl	2bfb98 <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  2b7188:	1c29      	adds	r1, r5, #0
  2b718a:	66a7      	str	r7, [r4, #104]
  2b718c:	228c      	movs	r2, #140
  2b718e:	2301      	movs	r3, #1
  2b7190:	205c      	movs	r0, #92
  2b7192:	f7ca f9c5 	bl	281520 <_Z11CustomAllocjPKcii>
  2b7196:	6a61      	ldr	r1, [r4, #36]
  2b7198:	1c07      	adds	r7, r0, #0
  2b719a:	22b9      	movs	r2, #185
  2b719c:	230e      	movs	r3, #14
  2b719e:	9600      	str	r6, [sp, #0]
  2b71a0:	f008 fcfa 	bl	2bfb98 <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  2b71a4:	1c29      	adds	r1, r5, #0
  2b71a6:	66e7      	str	r7, [r4, #108]
  2b71a8:	228d      	movs	r2, #141
  2b71aa:	2301      	movs	r3, #1
  2b71ac:	205c      	movs	r0, #92
  2b71ae:	f7ca f9b7 	bl	281520 <_Z11CustomAllocjPKcii>
  2b71b2:	6a61      	ldr	r1, [r4, #36]
  2b71b4:	1c07      	adds	r7, r0, #0
  2b71b6:	22cc      	movs	r2, #204
  2b71b8:	230f      	movs	r3, #15
  2b71ba:	9600      	str	r6, [sp, #0]
  2b71bc:	f008 fcec 	bl	2bfb98 <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  2b71c0:	1c29      	adds	r1, r5, #0
  2b71c2:	6727      	str	r7, [r4, #112]
  2b71c4:	228f      	movs	r2, #143
  2b71c6:	2301      	movs	r3, #1
  2b71c8:	205c      	movs	r0, #92
  2b71ca:	f7ca f9a9 	bl	281520 <_Z11CustomAllocjPKcii>
  2b71ce:	6a61      	ldr	r1, [r4, #36]
  2b71d0:	1c07      	adds	r7, r0, #0
  2b71d2:	2277      	movs	r2, #119
  2b71d4:	2303      	movs	r3, #3
  2b71d6:	9600      	str	r6, [sp, #0]
  2b71d8:	f008 fcde 	bl	2bfb98 <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  2b71dc:	1c29      	adds	r1, r5, #0
  2b71de:	64e7      	str	r7, [r4, #76]
  2b71e0:	2291      	movs	r2, #145
  2b71e2:	2301      	movs	r3, #1
  2b71e4:	205c      	movs	r0, #92
  2b71e6:	f7ca f99b 	bl	281520 <_Z11CustomAllocjPKcii>
  2b71ea:	6a61      	ldr	r1, [r4, #36]
  2b71ec:	1c07      	adds	r7, r0, #0
  2b71ee:	2202      	movs	r2, #2
  2b71f0:	2302      	movs	r3, #2
  2b71f2:	9600      	str	r6, [sp, #0]
  2b71f4:	f008 fcd0 	bl	2bfb98 <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  2b71f8:	1c29      	adds	r1, r5, #0
  2b71fa:	64a7      	str	r7, [r4, #72]
  2b71fc:	2292      	movs	r2, #146
  2b71fe:	2301      	movs	r3, #1
  2b7200:	205c      	movs	r0, #92
  2b7202:	f7ca f98d 	bl	281520 <_Z11CustomAllocjPKcii>
  2b7206:	6a61      	ldr	r1, [r4, #36]
  2b7208:	1c07      	adds	r7, r0, #0
  2b720a:	2203      	movs	r2, #3
  2b720c:	2300      	movs	r3, #0
  2b720e:	9600      	str	r6, [sp, #0]
  2b7210:	f008 fcc2 	bl	2bfb98 <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  2b7214:	1c29      	adds	r1, r5, #0
  2b7216:	6527      	str	r7, [r4, #80]
  2b7218:	2296      	movs	r2, #150
  2b721a:	2301      	movs	r3, #1
  2b721c:	2060      	movs	r0, #96
  2b721e:	f7ca f97f 	bl	281520 <_Z11CustomAllocjPKcii>
  2b7222:	465b      	mov	r3, fp
  2b7224:	6a61      	ldr	r1, [r4, #36]
  2b7226:	9300      	str	r3, [sp, #0]
  2b7228:	222a      	movs	r2, #42
  2b722a:	230d      	movs	r3, #13
  2b722c:	1c07      	adds	r7, r0, #0
  2b722e:	f001 feef 	bl	2b9010 <_ZN14AnimatedButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  2b7232:	2394      	movs	r3, #148
  2b7234:	1c29      	adds	r1, r5, #0
  2b7236:	50e7      	str	r7, [r4, r3]
  2b7238:	2298      	movs	r2, #152
  2b723a:	2301      	movs	r3, #1
  2b723c:	206c      	movs	r0, #108
  2b723e:	f7ca f96f 	bl	281520 <_Z11CustomAllocjPKcii>
  2b7242:	1c07      	adds	r7, r0, #0
  2b7244:	f005 ff16 	bl	2bd074 <_ZN11RetroEffectC1Ev>
  2b7248:	2398      	movs	r3, #152
  2b724a:	50e7      	str	r7, [r4, r3]
  2b724c:	1c29      	adds	r1, r5, #0
  2b724e:	229a      	movs	r2, #154
  2b7250:	2301      	movs	r3, #1
  2b7252:	2094      	movs	r0, #148
  2b7254:	f7ca f964 	bl	281520 <_Z11CustomAllocjPKcii>
  2b7258:	2307      	movs	r3, #7
  2b725a:	9300      	str	r3, [sp, #0]
  2b725c:	2319      	movs	r3, #25
  2b725e:	6a61      	ldr	r1, [r4, #36]
  2b7260:	9301      	str	r3, [sp, #4]
  2b7262:	2205      	movs	r2, #5
  2b7264:	2306      	movs	r3, #6
  2b7266:	1c07      	adds	r7, r0, #0
  2b7268:	f004 fe24 	bl	2bbeb4 <_ZN7MiniMapC1EP7ASpriteiiii>
  2b726c:	229c      	movs	r2, #156
  2b726e:	50a7      	str	r7, [r4, r2]
  2b7270:	1c29      	adds	r1, r5, #0
  2b7272:	229f      	movs	r2, #159
  2b7274:	2301      	movs	r3, #1
  2b7276:	2090      	movs	r0, #144
  2b7278:	f7ca f952 	bl	281520 <_Z11CustomAllocjPKcii>
  2b727c:	231c      	movs	r3, #28
  2b727e:	6a61      	ldr	r1, [r4, #36]
  2b7280:	9300      	str	r3, [sp, #0]
  2b7282:	221a      	movs	r2, #26
  2b7284:	231b      	movs	r3, #27
  2b7286:	1c07      	adds	r7, r0, #0
  2b7288:	f003 f8ba 	bl	2ba400 <_ZN9HealthBarC1EP7ASpriteiii>
  2b728c:	23a0      	movs	r3, #160
  2b728e:	50e7      	str	r7, [r4, r3]
  2b7290:	1c29      	adds	r1, r5, #0
  2b7292:	22a3      	movs	r2, #163
  2b7294:	2301      	movs	r3, #1
  2b7296:	2090      	movs	r0, #144
  2b7298:	f7ca f942 	bl	281520 <_Z11CustomAllocjPKcii>
  2b729c:	231f      	movs	r3, #31
  2b729e:	6a61      	ldr	r1, [r4, #36]
  2b72a0:	4699      	mov	r9, r3
  2b72a2:	9300      	str	r3, [sp, #0]
  2b72a4:	221d      	movs	r2, #29
  2b72a6:	231e      	movs	r3, #30
  2b72a8:	1c07      	adds	r7, r0, #0
  2b72aa:	f002 f885 	bl	2b93b8 <_ZN8ArmorBarC1EP7ASpriteiii>
  2b72ae:	23a4      	movs	r3, #164
  2b72b0:	50e7      	str	r7, [r4, r3]
  2b72b2:	1c29      	adds	r1, r5, #0
  2b72b4:	22a7      	movs	r2, #167
  2b72b6:	2301      	movs	r3, #1
  2b72b8:	2090      	movs	r0, #144
  2b72ba:	f7ca f931 	bl	281520 <_Z11CustomAllocjPKcii>
  2b72be:	237a      	movs	r3, #122
  2b72c0:	6a61      	ldr	r1, [r4, #36]
  2b72c2:	9300      	str	r3, [sp, #0]
  2b72c4:	2278      	movs	r2, #120
  2b72c6:	2379      	movs	r3, #121
  2b72c8:	1c07      	adds	r7, r0, #0
  2b72ca:	f002 fa8f 	bl	2b97ec <_ZN6CarBarC1EP7ASpriteiii>
  2b72ce:	23a8      	movs	r3, #168
  2b72d0:	50e7      	str	r7, [r4, r3]
  2b72d2:	1c29      	adds	r1, r5, #0
  2b72d4:	22ab      	movs	r2, #171
  2b72d6:	2301      	movs	r3, #1
  2b72d8:	2090      	movs	r0, #144
  2b72da:	f7ca f921 	bl	281520 <_Z11CustomAllocjPKcii>
  2b72de:	2301      	movs	r3, #1
  2b72e0:	425b      	negs	r3, r3
  2b72e2:	6a61      	ldr	r1, [r4, #36]
  2b72e4:	9300      	str	r3, [sp, #0]
  2b72e6:	22ca      	movs	r2, #202
  2b72e8:	23cb      	movs	r3, #203
  2b72ea:	1c07      	adds	r7, r0, #0
  2b72ec:	f008 fa02 	bl	2bf6f4 <_ZN8ThrowBarC1EP7ASpriteiii>
  2b72f0:	23ac      	movs	r3, #172
  2b72f2:	50e7      	str	r7, [r4, r3]
  2b72f4:	1c29      	adds	r1, r5, #0
  2b72f6:	22b0      	movs	r2, #176
  2b72f8:	2301      	movs	r3, #1
  2b72fa:	20a0      	movs	r0, #160
  2b72fc:	f7ca f910 	bl	281520 <_Z11CustomAllocjPKcii>
  2b7300:	2397      	movs	r3, #151
  2b7302:	22b8      	movs	r2, #184
  2b7304:	9300      	str	r3, [sp, #0]
  2b7306:	2375      	movs	r3, #117
  2b7308:	6a61      	ldr	r1, [r4, #36]
  2b730a:	9301      	str	r3, [sp, #4]
  2b730c:	4692      	mov	sl, r2
  2b730e:	9202      	str	r2, [sp, #8]
  2b7310:	2395      	movs	r3, #149
  2b7312:	2294      	movs	r2, #148
  2b7314:	1c07      	adds	r7, r0, #0
  2b7316:	f007 fc8b 	bl	2bec30 <_ZN8SpyGaugeC1EP7ASpriteiiiii>
  2b731a:	23b0      	movs	r3, #176
  2b731c:	50e7      	str	r7, [r4, r3]
  2b731e:	1c29      	adds	r1, r5, #0
  2b7320:	22b6      	movs	r2, #182
  2b7322:	2301      	movs	r3, #1
  2b7324:	2090      	movs	r0, #144
  2b7326:	f7ca f8fb 	bl	281520 <_Z11CustomAllocjPKcii>
  2b732a:	4b20      	ldr	r3, [pc, #128]	(2b73ac <_ZN11CHudManager4loadEv+0x40c>)
  2b732c:	27fa      	movs	r7, #250
  2b732e:	4680      	mov	r8, r0
  2b7330:	9300      	str	r3, [sp, #0]
  2b7332:	465b      	mov	r3, fp
  2b7334:	007f      	lsls	r7, r7, #1
  2b7336:	6a61      	ldr	r1, [r4, #36]
  2b7338:	9302      	str	r3, [sp, #8]
  2b733a:	2211      	movs	r2, #17
  2b733c:	2361      	movs	r3, #97
  2b733e:	9701      	str	r7, [sp, #4]
  2b7340:	f002 fc32 	bl	2b9ba8 <_ZN4CashC1EP7ASpriteiiiii>
  2b7344:	4642      	mov	r2, r8
  2b7346:	23b4      	movs	r3, #180
  2b7348:	50e2      	str	r2, [r4, r3]
  2b734a:	1c29      	adds	r1, r5, #0
  2b734c:	22b8      	movs	r2, #184
  2b734e:	2301      	movs	r3, #1
  2b7350:	2090      	movs	r0, #144
  2b7352:	f7ca f8e5 	bl	281520 <_Z11CustomAllocjPKcii>
  2b7356:	4b16      	ldr	r3, [pc, #88]	(2b73b0 <_ZN11CHudManager4loadEv+0x410>)
  2b7358:	4680      	mov	r8, r0
  2b735a:	6a61      	ldr	r1, [r4, #36]
  2b735c:	9300      	str	r3, [sp, #0]
  2b735e:	465b      	mov	r3, fp
  2b7360:	9302      	str	r3, [sp, #8]
  2b7362:	2204      	movs	r2, #4
  2b7364:	2373      	movs	r3, #115
  2b7366:	9701      	str	r7, [sp, #4]
  2b7368:	f002 fc1e 	bl	2b9ba8 <_ZN4CashC1EP7ASpriteiiiii>
  2b736c:	4643      	mov	r3, r8
  2b736e:	4652      	mov	r2, sl
  2b7370:	50a3      	str	r3, [r4, r2]
  2b7372:	1c29      	adds	r1, r5, #0
  2b7374:	2301      	movs	r3, #1
  2b7376:	22bb      	movs	r2, #187
  2b7378:	2074      	movs	r0, #116
  2b737a:	f7ca f8d1 	bl	281520 <_Z11CustomAllocjPKcii>
  2b737e:	6a61      	ldr	r1, [r4, #36]
  2b7380:	2201      	movs	r2, #1
  2b7382:	1c07      	adds	r7, r0, #0
  2b7384:	f008 fdb0 	bl	2bfee8 <_ZN11WantedMeterC1EP7ASpritei>
  2b7388:	23bc      	movs	r3, #188
  2b738a:	50e7      	str	r7, [r4, r3]
  2b738c:	1c29      	adds	r1, r5, #0
  2b738e:	22bd      	movs	r2, #189
  2b7390:	2301      	movs	r3, #1
  2b7392:	2064      	movs	r0, #100
  2b7394:	f7ca f8c4 	bl	281520 <_Z11CustomAllocjPKcii>
  2b7398:	6a61      	ldr	r1, [r4, #36]
  2b739a:	1c07      	adds	r7, r0, #0
  2b739c:	e00a      	b.n	2b73b4 <_ZN11CHudManager4loadEv+0x414>
  2b739e:	46c0      	nop			(mov r8, r8)
  2b73a0:	003bcbd2 	.word	0x003bcbd2
  2b73a4:	fff45d3c 	.word	0xfff45d3c
  2b73a8:	fff45d78 	.word	0xfff45d78
  2b73ac:	00001388 	.word	0x00001388
  2b73b0:	00000bb8 	.word	0x00000bb8
  2b73b4:	2299      	movs	r2, #153
  2b73b6:	239b      	movs	r3, #155
  2b73b8:	f008 fa54 	bl	2bf864 <_ZN12ToggleButtonC1EP7ASpriteii>
  2b73bc:	1c29      	adds	r1, r5, #0
  2b73be:	6767      	str	r7, [r4, #116]
  2b73c0:	22be      	movs	r2, #190
  2b73c2:	2301      	movs	r3, #1
  2b73c4:	2078      	movs	r0, #120
  2b73c6:	f7ca f8ab 	bl	281520 <_Z11CustomAllocjPKcii>
  2b73ca:	2320      	movs	r3, #32
  2b73cc:	9300      	str	r3, [sp, #0]
  2b73ce:	2325      	movs	r3, #37
  2b73d0:	9301      	str	r3, [sp, #4]
  2b73d2:	464a      	mov	r2, r9
  2b73d4:	239a      	movs	r3, #154
  2b73d6:	1c07      	adds	r7, r0, #0
  2b73d8:	6a61      	ldr	r1, [r4, #36]
  2b73da:	9302      	str	r3, [sp, #8]
  2b73dc:	9203      	str	r2, [sp, #12]
  2b73de:	231a      	movs	r3, #26
  2b73e0:	2298      	movs	r2, #152
  2b73e2:	f005 fd7b 	bl	2bcedc <_ZN5RadioC1EP7ASpriteiiiiii>
  2b73e6:	1c29      	adds	r1, r5, #0
  2b73e8:	2301      	movs	r3, #1
  2b73ea:	67a7      	str	r7, [r4, #120]
  2b73ec:	22c1      	movs	r2, #193
  2b73ee:	206c      	movs	r0, #108
  2b73f0:	f7ca f896 	bl	281520 <_Z11CustomAllocjPKcii>
  2b73f4:	6a61      	ldr	r1, [r4, #36]
  2b73f6:	2200      	movs	r2, #0
  2b73f8:	1c07      	adds	r7, r0, #0
  2b73fa:	f008 fff7 	bl	2c03ec <_ZN14WeaponSelectorC1EP7ASpritei>
  2b73fe:	23d0      	movs	r3, #208
  2b7400:	50e7      	str	r7, [r4, r3]
  2b7402:	1c29      	adds	r1, r5, #0
  2b7404:	2301      	movs	r3, #1
  2b7406:	22c3      	movs	r2, #195
  2b7408:	2078      	movs	r0, #120
  2b740a:	f7ca f889 	bl	281520 <_Z11CustomAllocjPKcii>
  2b740e:	6a61      	ldr	r1, [r4, #36]
  2b7410:	227c      	movs	r2, #124
  2b7412:	1c07      	adds	r7, r0, #0
  2b7414:	f003 f980 	bl	2ba718 <_ZN10HitWarningC1EP7ASpritei>
  2b7418:	23c0      	movs	r3, #192
  2b741a:	50e7      	str	r7, [r4, r3]
  2b741c:	1c29      	adds	r1, r5, #0
  2b741e:	22c5      	movs	r2, #197
  2b7420:	2301      	movs	r3, #1
  2b7422:	2058      	movs	r0, #88
  2b7424:	f7ca f87c 	bl	281520 <_Z11CustomAllocjPKcii>
  2b7428:	6a61      	ldr	r1, [r4, #36]
  2b742a:	228a      	movs	r2, #138
  2b742c:	2300      	movs	r3, #0
  2b742e:	1c07      	adds	r7, r0, #0
  2b7430:	f003 f9e2 	bl	2ba7f8 <_ZN10HudElementC1EP7ASpriteib>
  2b7434:	2380      	movs	r3, #128
  2b7436:	50e7      	str	r7, [r4, r3]
  2b7438:	1c29      	adds	r1, r5, #0
  2b743a:	22c6      	movs	r2, #198
  2b743c:	2301      	movs	r3, #1
  2b743e:	205c      	movs	r0, #92
  2b7440:	f7ca f86e 	bl	281520 <_Z11CustomAllocjPKcii>
  2b7444:	6a61      	ldr	r1, [r4, #36]
  2b7446:	228d      	movs	r2, #141
  2b7448:	230c      	movs	r3, #12
  2b744a:	1c07      	adds	r7, r0, #0
  2b744c:	9600      	str	r6, [sp, #0]
  2b744e:	f008 fba3 	bl	2bfb98 <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  2b7452:	2388      	movs	r3, #136
  2b7454:	50e7      	str	r7, [r4, r3]
  2b7456:	1c29      	adds	r1, r5, #0
  2b7458:	22c7      	movs	r2, #199
  2b745a:	2301      	movs	r3, #1
  2b745c:	205c      	movs	r0, #92
  2b745e:	f7ca f85f 	bl	281520 <_Z11CustomAllocjPKcii>
  2b7462:	6a61      	ldr	r1, [r4, #36]
  2b7464:	228c      	movs	r2, #140
  2b7466:	2300      	movs	r3, #0
  2b7468:	1c07      	adds	r7, r0, #0
  2b746a:	9600      	str	r6, [sp, #0]
  2b746c:	f008 fb94 	bl	2bfb98 <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  2b7470:	238c      	movs	r3, #140
  2b7472:	1c29      	adds	r1, r5, #0
  2b7474:	50e7      	str	r7, [r4, r3]
  2b7476:	22c8      	movs	r2, #200
  2b7478:	2301      	movs	r3, #1
  2b747a:	2060      	movs	r0, #96
  2b747c:	f7ca f850 	bl	281520 <_Z11CustomAllocjPKcii>
  2b7480:	6a61      	ldr	r1, [r4, #36]
  2b7482:	228b      	movs	r2, #139
  2b7484:	1c06      	adds	r6, r0, #0
  2b7486:	f002 f871 	bl	2b956c <_ZN10BackgroundC1EP7ASpritei>
  2b748a:	2384      	movs	r3, #132
  2b748c:	50e6      	str	r6, [r4, r3]
  2b748e:	1c29      	adds	r1, r5, #0
  2b7490:	22ca      	movs	r2, #202
  2b7492:	2301      	movs	r3, #1
  2b7494:	2098      	movs	r0, #152
  2b7496:	f7ca f843 	bl	281520 <_Z11CustomAllocjPKcii>
  2b749a:	230e      	movs	r3, #14
  2b749c:	6a61      	ldr	r1, [r4, #36]
  2b749e:	9300      	str	r3, [sp, #0]
  2b74a0:	2209      	movs	r2, #9
  2b74a2:	230c      	movs	r3, #12
  2b74a4:	1c06      	adds	r6, r0, #0
  2b74a6:	f004 f967 	bl	2bb778 <_ZN7MessageC1EP7ASpriteN11MenuManager5eTextEii>
  2b74aa:	23c4      	movs	r3, #196
  2b74ac:	50e6      	str	r6, [r4, r3]
  2b74ae:	1c29      	adds	r1, r5, #0
  2b74b0:	22cb      	movs	r2, #203
  2b74b2:	2301      	movs	r3, #1
  2b74b4:	2098      	movs	r0, #152
  2b74b6:	f7ca f833 	bl	281520 <_Z11CustomAllocjPKcii>
  2b74ba:	233d      	movs	r3, #61
  2b74bc:	6a61      	ldr	r1, [r4, #36]
  2b74be:	9300      	str	r3, [sp, #0]
  2b74c0:	220a      	movs	r2, #10
  2b74c2:	233c      	movs	r3, #60
  2b74c4:	1c06      	adds	r6, r0, #0
  2b74c6:	f004 f9e3 	bl	2bb890 <_ZN16MissionObjectiveC1EP7ASpriteN11MenuManager5eTextEii>
  2b74ca:	23cc      	movs	r3, #204
  2b74cc:	50e6      	str	r6, [r4, r3]
  2b74ce:	1c29      	adds	r1, r5, #0
  2b74d0:	22cc      	movs	r2, #204
  2b74d2:	2301      	movs	r3, #1
  2b74d4:	2098      	movs	r0, #152
  2b74d6:	f7ca f823 	bl	281520 <_Z11CustomAllocjPKcii>
  2b74da:	2303      	movs	r3, #3
  2b74dc:	425b      	negs	r3, r3
  2b74de:	9300      	str	r3, [sp, #0]
  2b74e0:	2302      	movs	r3, #2
  2b74e2:	6a61      	ldr	r1, [r4, #36]
  2b74e4:	220b      	movs	r2, #11
  2b74e6:	425b      	negs	r3, r3
  2b74e8:	1c06      	adds	r6, r0, #0
  2b74ea:	f004 f945 	bl	2bb778 <_ZN7MessageC1EP7ASpriteN11MenuManager5eTextEii>
  2b74ee:	23c8      	movs	r3, #200
  2b74f0:	50e6      	str	r6, [r4, r3]
  2b74f2:	1c29      	adds	r1, r5, #0
  2b74f4:	22ce      	movs	r2, #206
  2b74f6:	2301      	movs	r3, #1
  2b74f8:	2060      	movs	r0, #96
  2b74fa:	f7ca f811 	bl	281520 <_Z11CustomAllocjPKcii>
  2b74fe:	465b      	mov	r3, fp
  2b7500:	1c06      	adds	r6, r0, #0
  2b7502:	6a61      	ldr	r1, [r4, #36]
  2b7504:	9300      	str	r3, [sp, #0]
  2b7506:	2236      	movs	r2, #54
  2b7508:	2310      	movs	r3, #16
  2b750a:	f001 fd81 	bl	2b9010 <_ZN14AnimatedButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  2b750e:	1c29      	adds	r1, r5, #0
  2b7510:	22d0      	movs	r2, #208
  2b7512:	2301      	movs	r3, #1
  2b7514:	67e6      	str	r6, [r4, #124]
  2b7516:	2094      	movs	r0, #148
  2b7518:	f7ca f802 	bl	281520 <_Z11CustomAllocjPKcii>
  2b751c:	1c05      	adds	r5, r0, #0
  2b751e:	f006 fd05 	bl	2bdf2c <_ZN9HudScreenC1Ev>
  2b7522:	2390      	movs	r3, #144
  2b7524:	50e5      	str	r5, [r4, r3]
  2b7526:	239c      	movs	r3, #156
  2b7528:	58e2      	ldr	r2, [r4, r3]
  2b752a:	20dc      	movs	r0, #220
  2b752c:	23d8      	movs	r3, #216
  2b752e:	58e1      	ldr	r1, [r4, r3]
  2b7530:	5820      	ldr	r0, [r4, r0]
  2b7532:	1c25      	adds	r5, r4, #0
  2b7534:	35d4      	adds	r5, #212
  2b7536:	9222      	str	r2, [sp, #136]
  2b7538:	4281      	cmp	r1, r0
  2b753a:	d100      	bne.n	2b753e <_ZN11CHudManager4loadEv+0x59e>
  2b753c:	e198      	b.n	2b7870 <_ZN11CHudManager4loadEv+0x8d0>
  2b753e:	600a      	str	r2, [r1, #0]
  2b7540:	58e2      	ldr	r2, [r4, r3]
  2b7542:	3204      	adds	r2, #4
  2b7544:	50e2      	str	r2, [r4, r3]
  2b7546:	2398      	movs	r3, #152
  2b7548:	26d8      	movs	r6, #216
  2b754a:	22dc      	movs	r2, #220
  2b754c:	58e3      	ldr	r3, [r4, r3]
  2b754e:	59a1      	ldr	r1, [r4, r6]
  2b7550:	58a2      	ldr	r2, [r4, r2]
  2b7552:	9321      	str	r3, [sp, #132]
  2b7554:	4291      	cmp	r1, r2
  2b7556:	d100      	bne.n	2b755a <_ZN11CHudManager4loadEv+0x5ba>
  2b7558:	e18f      	b.n	2b787a <_ZN11CHudManager4loadEv+0x8da>
  2b755a:	600b      	str	r3, [r1, #0]
  2b755c:	59a1      	ldr	r1, [r4, r6]
  2b755e:	23dc      	movs	r3, #220
  2b7560:	58e3      	ldr	r3, [r4, r3]
  2b7562:	3104      	adds	r1, #4
  2b7564:	51a1      	str	r1, [r4, r6]
  2b7566:	428b      	cmp	r3, r1
  2b7568:	d100      	bne.n	2b756c <_ZN11CHudManager4loadEv+0x5cc>
  2b756a:	e190      	b.n	2b788e <_ZN11CHudManager4loadEv+0x8ee>
  2b756c:	2380      	movs	r3, #128
  2b756e:	58e3      	ldr	r3, [r4, r3]
  2b7570:	600b      	str	r3, [r1, #0]
  2b7572:	23d8      	movs	r3, #216
  2b7574:	58e2      	ldr	r2, [r4, r3]
  2b7576:	3204      	adds	r2, #4
  2b7578:	50e2      	str	r2, [r4, r3]
  2b757a:	2384      	movs	r3, #132
  2b757c:	58e2      	ldr	r2, [r4, r3]
  2b757e:	20dc      	movs	r0, #220
  2b7580:	23d8      	movs	r3, #216
  2b7582:	58e1      	ldr	r1, [r4, r3]
  2b7584:	5820      	ldr	r0, [r4, r0]
  2b7586:	9220      	str	r2, [sp, #128]
  2b7588:	4281      	cmp	r1, r0
  2b758a:	d100      	bne.n	2b758e <_ZN11CHudManager4loadEv+0x5ee>
  2b758c:	e185      	b.n	2b789a <_ZN11CHudManager4loadEv+0x8fa>
  2b758e:	600a      	str	r2, [r1, #0]
  2b7590:	58e2      	ldr	r2, [r4, r3]
  2b7592:	20dc      	movs	r0, #220
  2b7594:	5820      	ldr	r0, [r4, r0]
  2b7596:	3204      	adds	r2, #4
  2b7598:	50e2      	str	r2, [r4, r3]
  2b759a:	23d8      	movs	r3, #216
  2b759c:	6aa2      	ldr	r2, [r4, #40]
  2b759e:	58e1      	ldr	r1, [r4, r3]
  2b75a0:	921f      	str	r2, [sp, #124]
  2b75a2:	4281      	cmp	r1, r0
  2b75a4:	d100      	bne.n	2b75a8 <_ZN11CHudManager4loadEv+0x608>
  2b75a6:	e185      	b.n	2b78b4 <_ZN11CHudManager4loadEv+0x914>
  2b75a8:	600a      	str	r2, [r1, #0]
  2b75aa:	58e2      	ldr	r2, [r4, r3]
  2b75ac:	20dc      	movs	r0, #220
  2b75ae:	5820      	ldr	r0, [r4, r0]
  2b75b0:	3204      	adds	r2, #4
  2b75b2:	50e2      	str	r2, [r4, r3]
  2b75b4:	23d8      	movs	r3, #216
  2b75b6:	6ae2      	ldr	r2, [r4, #44]
  2b75b8:	58e1      	ldr	r1, [r4, r3]
  2b75ba:	921e      	str	r2, [sp, #120]
  2b75bc:	4281      	cmp	r1, r0
  2b75be:	d100      	bne.n	2b75c2 <_ZN11CHudManager4loadEv+0x622>
  2b75c0:	e185      	b.n	2b78ce <_ZN11CHudManager4loadEv+0x92e>
  2b75c2:	600a      	str	r2, [r1, #0]
  2b75c4:	58e2      	ldr	r2, [r4, r3]
  2b75c6:	20dc      	movs	r0, #220
  2b75c8:	5820      	ldr	r0, [r4, r0]
  2b75ca:	3204      	adds	r2, #4
  2b75cc:	50e2      	str	r2, [r4, r3]
  2b75ce:	23d8      	movs	r3, #216
  2b75d0:	6b22      	ldr	r2, [r4, #48]
  2b75d2:	58e1      	ldr	r1, [r4, r3]
  2b75d4:	921d      	str	r2, [sp, #116]
  2b75d6:	4281      	cmp	r1, r0
  2b75d8:	d100      	bne.n	2b75dc <_ZN11CHudManager4loadEv+0x63c>
  2b75da:	e185      	b.n	2b78e8 <_ZN11CHudManager4loadEv+0x948>
  2b75dc:	600a      	str	r2, [r1, #0]
  2b75de:	58e2      	ldr	r2, [r4, r3]
  2b75e0:	20dc      	movs	r0, #220
  2b75e2:	5820      	ldr	r0, [r4, r0]
  2b75e4:	3204      	adds	r2, #4
  2b75e6:	50e2      	str	r2, [r4, r3]
  2b75e8:	23d8      	movs	r3, #216
  2b75ea:	6b62      	ldr	r2, [r4, #52]
  2b75ec:	58e1      	ldr	r1, [r4, r3]
  2b75ee:	921c      	str	r2, [sp, #112]
  2b75f0:	4281      	cmp	r1, r0
  2b75f2:	d100      	bne.n	2b75f6 <_ZN11CHudManager4loadEv+0x656>
  2b75f4:	e185      	b.n	2b7902 <_ZN11CHudManager4loadEv+0x962>
  2b75f6:	600a      	str	r2, [r1, #0]
  2b75f8:	58e2      	ldr	r2, [r4, r3]
  2b75fa:	20dc      	movs	r0, #220
  2b75fc:	5820      	ldr	r0, [r4, r0]
  2b75fe:	3204      	adds	r2, #4
  2b7600:	50e2      	str	r2, [r4, r3]
  2b7602:	23d8      	movs	r3, #216
  2b7604:	6ba2      	ldr	r2, [r4, #56]
  2b7606:	58e1      	ldr	r1, [r4, r3]
  2b7608:	921b      	str	r2, [sp, #108]
  2b760a:	4281      	cmp	r1, r0
  2b760c:	d100      	bne.n	2b7610 <_ZN11CHudManager4loadEv+0x670>
  2b760e:	e185      	b.n	2b791c <_ZN11CHudManager4loadEv+0x97c>
  2b7610:	600a      	str	r2, [r1, #0]
  2b7612:	58e2      	ldr	r2, [r4, r3]
  2b7614:	20dc      	movs	r0, #220
  2b7616:	5820      	ldr	r0, [r4, r0]
  2b7618:	3204      	adds	r2, #4
  2b761a:	50e2      	str	r2, [r4, r3]
  2b761c:	23d8      	movs	r3, #216
  2b761e:	6be2      	ldr	r2, [r4, #60]
  2b7620:	58e1      	ldr	r1, [r4, r3]
  2b7622:	921a      	str	r2, [sp, #104]
  2b7624:	4281      	cmp	r1, r0
  2b7626:	d100      	bne.n	2b762a <_ZN11CHudManager4loadEv+0x68a>
  2b7628:	e185      	b.n	2b7936 <_ZN11CHudManager4loadEv+0x996>
  2b762a:	600a      	str	r2, [r1, #0]
  2b762c:	58e2      	ldr	r2, [r4, r3]
  2b762e:	20dc      	movs	r0, #220
  2b7630:	5820      	ldr	r0, [r4, r0]
  2b7632:	3204      	adds	r2, #4
  2b7634:	50e2      	str	r2, [r4, r3]
  2b7636:	23d8      	movs	r3, #216
  2b7638:	6c22      	ldr	r2, [r4, #64]
  2b763a:	58e1      	ldr	r1, [r4, r3]
  2b763c:	9219      	str	r2, [sp, #100]
  2b763e:	4281      	cmp	r1, r0
  2b7640:	d100      	bne.n	2b7644 <_ZN11CHudManager4loadEv+0x6a4>
  2b7642:	e185      	b.n	2b7950 <_ZN11CHudManager4loadEv+0x9b0>
  2b7644:	600a      	str	r2, [r1, #0]
  2b7646:	58e2      	ldr	r2, [r4, r3]
  2b7648:	20dc      	movs	r0, #220
  2b764a:	5820      	ldr	r0, [r4, r0]
  2b764c:	3204      	adds	r2, #4
  2b764e:	50e2      	str	r2, [r4, r3]
  2b7650:	23d8      	movs	r3, #216
  2b7652:	6c62      	ldr	r2, [r4, #68]
  2b7654:	58e1      	ldr	r1, [r4, r3]
  2b7656:	9218      	str	r2, [sp, #96]
  2b7658:	4281      	cmp	r1, r0
  2b765a:	d100      	bne.n	2b765e <_ZN11CHudManager4loadEv+0x6be>
  2b765c:	e185      	b.n	2b796a <_ZN11CHudManager4loadEv+0x9ca>
  2b765e:	600a      	str	r2, [r1, #0]
  2b7660:	58e2      	ldr	r2, [r4, r3]
  2b7662:	20dc      	movs	r0, #220
  2b7664:	5820      	ldr	r0, [r4, r0]
  2b7666:	3204      	adds	r2, #4
  2b7668:	50e2      	str	r2, [r4, r3]
  2b766a:	23d8      	movs	r3, #216
  2b766c:	6d62      	ldr	r2, [r4, #84]
  2b766e:	58e1      	ldr	r1, [r4, r3]
  2b7670:	9217      	str	r2, [sp, #92]
  2b7672:	4281      	cmp	r1, r0
  2b7674:	d100      	bne.n	2b7678 <_ZN11CHudManager4loadEv+0x6d8>
  2b7676:	e185      	b.n	2b7984 <_ZN11CHudManager4loadEv+0x9e4>
  2b7678:	600a      	str	r2, [r1, #0]
  2b767a:	58e2      	ldr	r2, [r4, r3]
  2b767c:	20dc      	movs	r0, #220
  2b767e:	5820      	ldr	r0, [r4, r0]
  2b7680:	3204      	adds	r2, #4
  2b7682:	50e2      	str	r2, [r4, r3]
  2b7684:	23d8      	movs	r3, #216
  2b7686:	6da2      	ldr	r2, [r4, #88]
  2b7688:	58e1      	ldr	r1, [r4, r3]
  2b768a:	9216      	str	r2, [sp, #88]
  2b768c:	4281      	cmp	r1, r0
  2b768e:	d100      	bne.n	2b7692 <_ZN11CHudManager4loadEv+0x6f2>
  2b7690:	e185      	b.n	2b799e <_ZN11CHudManager4loadEv+0x9fe>
  2b7692:	600a      	str	r2, [r1, #0]
  2b7694:	58e2      	ldr	r2, [r4, r3]
  2b7696:	20dc      	movs	r0, #220
  2b7698:	5820      	ldr	r0, [r4, r0]
  2b769a:	3204      	adds	r2, #4
  2b769c:	50e2      	str	r2, [r4, r3]
  2b769e:	23d8      	movs	r3, #216
  2b76a0:	6de2      	ldr	r2, [r4, #92]
  2b76a2:	58e1      	ldr	r1, [r4, r3]
  2b76a4:	9215      	str	r2, [sp, #84]
  2b76a6:	4281      	cmp	r1, r0
  2b76a8:	d100      	bne.n	2b76ac <_ZN11CHudManager4loadEv+0x70c>
  2b76aa:	e185      	b.n	2b79b8 <_ZN11CHudManager4loadEv+0xa18>
  2b76ac:	600a      	str	r2, [r1, #0]
  2b76ae:	58e2      	ldr	r2, [r4, r3]
  2b76b0:	20dc      	movs	r0, #220
  2b76b2:	5820      	ldr	r0, [r4, r0]
  2b76b4:	3204      	adds	r2, #4
  2b76b6:	50e2      	str	r2, [r4, r3]
  2b76b8:	23d8      	movs	r3, #216
  2b76ba:	6e22      	ldr	r2, [r4, #96]
  2b76bc:	58e1      	ldr	r1, [r4, r3]
  2b76be:	9214      	str	r2, [sp, #80]
  2b76c0:	4281      	cmp	r1, r0
  2b76c2:	d100      	bne.n	2b76c6 <_ZN11CHudManager4loadEv+0x726>
  2b76c4:	e185      	b.n	2b79d2 <_ZN11CHudManager4loadEv+0xa32>
  2b76c6:	600a      	str	r2, [r1, #0]
  2b76c8:	58e2      	ldr	r2, [r4, r3]
  2b76ca:	20dc      	movs	r0, #220
  2b76cc:	5820      	ldr	r0, [r4, r0]
  2b76ce:	3204      	adds	r2, #4
  2b76d0:	50e2      	str	r2, [r4, r3]
  2b76d2:	23d8      	movs	r3, #216
  2b76d4:	6e62      	ldr	r2, [r4, #100]
  2b76d6:	58e1      	ldr	r1, [r4, r3]
  2b76d8:	9213      	str	r2, [sp, #76]
  2b76da:	4281      	cmp	r1, r0
  2b76dc:	d100      	bne.n	2b76e0 <_ZN11CHudManager4loadEv+0x740>
  2b76de:	e185      	b.n	2b79ec <_ZN11CHudManager4loadEv+0xa4c>
  2b76e0:	600a      	str	r2, [r1, #0]
  2b76e2:	58e2      	ldr	r2, [r4, r3]
  2b76e4:	20dc      	movs	r0, #220
  2b76e6:	5820      	ldr	r0, [r4, r0]
  2b76e8:	3204      	adds	r2, #4
  2b76ea:	50e2      	str	r2, [r4, r3]
  2b76ec:	23d8      	movs	r3, #216
  2b76ee:	6ea2      	ldr	r2, [r4, #104]
  2b76f0:	58e1      	ldr	r1, [r4, r3]
  2b76f2:	9212      	str	r2, [sp, #72]
  2b76f4:	4281      	cmp	r1, r0
  2b76f6:	d100      	bne.n	2b76fa <_ZN11CHudManager4loadEv+0x75a>
  2b76f8:	e185      	b.n	2b7a06 <_ZN11CHudManager4loadEv+0xa66>
  2b76fa:	600a      	str	r2, [r1, #0]
  2b76fc:	58e2      	ldr	r2, [r4, r3]
  2b76fe:	20dc      	movs	r0, #220
  2b7700:	5820      	ldr	r0, [r4, r0]
  2b7702:	3204      	adds	r2, #4
  2b7704:	50e2      	str	r2, [r4, r3]
  2b7706:	23d8      	movs	r3, #216
  2b7708:	6ee2      	ldr	r2, [r4, #108]
  2b770a:	58e1      	ldr	r1, [r4, r3]
  2b770c:	9211      	str	r2, [sp, #68]
  2b770e:	4281      	cmp	r1, r0
  2b7710:	d100      	bne.n	2b7714 <_ZN11CHudManager4loadEv+0x774>
  2b7712:	e185      	b.n	2b7a20 <_ZN11CHudManager4loadEv+0xa80>
  2b7714:	600a      	str	r2, [r1, #0]
  2b7716:	58e2      	ldr	r2, [r4, r3]
  2b7718:	20dc      	movs	r0, #220
  2b771a:	5820      	ldr	r0, [r4, r0]
  2b771c:	3204      	adds	r2, #4
  2b771e:	50e2      	str	r2, [r4, r3]
  2b7720:	23d8      	movs	r3, #216
  2b7722:	6f22      	ldr	r2, [r4, #112]
  2b7724:	58e1      	ldr	r1, [r4, r3]
  2b7726:	9210      	str	r2, [sp, #64]
  2b7728:	4281      	cmp	r1, r0
  2b772a:	d100      	bne.n	2b772e <_ZN11CHudManager4loadEv+0x78e>
  2b772c:	e185      	b.n	2b7a3a <_ZN11CHudManager4loadEv+0xa9a>
  2b772e:	600a      	str	r2, [r1, #0]
  2b7730:	58e2      	ldr	r2, [r4, r3]
  2b7732:	20dc      	movs	r0, #220
  2b7734:	5820      	ldr	r0, [r4, r0]
  2b7736:	3204      	adds	r2, #4
  2b7738:	50e2      	str	r2, [r4, r3]
  2b773a:	23d8      	movs	r3, #216
  2b773c:	6ca2      	ldr	r2, [r4, #72]
  2b773e:	58e1      	ldr	r1, [r4, r3]
  2b7740:	920f      	str	r2, [sp, #60]
  2b7742:	4281      	cmp	r1, r0
  2b7744:	d100      	bne.n	2b7748 <_ZN11CHudManager4loadEv+0x7a8>
  2b7746:	e185      	b.n	2b7a54 <_ZN11CHudManager4loadEv+0xab4>
  2b7748:	600a      	str	r2, [r1, #0]
  2b774a:	58e2      	ldr	r2, [r4, r3]
  2b774c:	20dc      	movs	r0, #220
  2b774e:	5820      	ldr	r0, [r4, r0]
  2b7750:	3204      	adds	r2, #4
  2b7752:	50e2      	str	r2, [r4, r3]
  2b7754:	23d8      	movs	r3, #216
  2b7756:	6ce2      	ldr	r2, [r4, #76]
  2b7758:	58e1      	ldr	r1, [r4, r3]
  2b775a:	920e      	str	r2, [sp, #56]
  2b775c:	4281      	cmp	r1, r0
  2b775e:	d100      	bne.n	2b7762 <_ZN11CHudManager4loadEv+0x7c2>
  2b7760:	e185      	b.n	2b7a6e <_ZN11CHudManager4loadEv+0xace>
  2b7762:	600a      	str	r2, [r1, #0]
  2b7764:	58e2      	ldr	r2, [r4, r3]
  2b7766:	20dc      	movs	r0, #220
  2b7768:	5820      	ldr	r0, [r4, r0]
  2b776a:	3204      	adds	r2, #4
  2b776c:	50e2      	str	r2, [r4, r3]
  2b776e:	23d8      	movs	r3, #216
  2b7770:	6d22      	ldr	r2, [r4, #80]
  2b7772:	58e1      	ldr	r1, [r4, r3]
  2b7774:	920d      	str	r2, [sp, #52]
  2b7776:	4281      	cmp	r1, r0
  2b7778:	d100      	bne.n	2b777c <_ZN11CHudManager4loadEv+0x7dc>
  2b777a:	e185      	b.n	2b7a88 <_ZN11CHudManager4loadEv+0xae8>
  2b777c:	600a      	str	r2, [r1, #0]
  2b777e:	58e2      	ldr	r2, [r4, r3]
  2b7780:	3204      	adds	r2, #4
  2b7782:	50e2      	str	r2, [r4, r3]
  2b7784:	23d0      	movs	r3, #208
  2b7786:	58e2      	ldr	r2, [r4, r3]
  2b7788:	20dc      	movs	r0, #220
  2b778a:	23d8      	movs	r3, #216
  2b778c:	58e1      	ldr	r1, [r4, r3]
  2b778e:	5820      	ldr	r0, [r4, r0]
  2b7790:	920c      	str	r2, [sp, #48]
  2b7792:	4281      	cmp	r1, r0
  2b7794:	d100      	bne.n	2b7798 <_ZN11CHudManager4loadEv+0x7f8>
  2b7796:	e17c      	b.n	2b7a92 <_ZN11CHudManager4loadEv+0xaf2>
  2b7798:	600a      	str	r2, [r1, #0]
  2b779a:	58e2      	ldr	r2, [r4, r3]
  2b779c:	20dc      	movs	r0, #220
  2b779e:	5820      	ldr	r0, [r4, r0]
  2b77a0:	3204      	adds	r2, #4
  2b77a2:	50e2      	str	r2, [r4, r3]
  2b77a4:	23d8      	movs	r3, #216
  2b77a6:	6f62      	ldr	r2, [r4, #116]
  2b77a8:	58e1      	ldr	r1, [r4, r3]
  2b77aa:	920b      	str	r2, [sp, #44]
  2b77ac:	4281      	cmp	r1, r0
  2b77ae:	d100      	bne.n	2b77b2 <_ZN11CHudManager4loadEv+0x812>
  2b77b0:	e17c      	b.n	2b7aac <_ZN11CHudManager4loadEv+0xb0c>
  2b77b2:	600a      	str	r2, [r1, #0]
  2b77b4:	58e2      	ldr	r2, [r4, r3]
  2b77b6:	20dc      	movs	r0, #220
  2b77b8:	5820      	ldr	r0, [r4, r0]
  2b77ba:	3204      	adds	r2, #4
  2b77bc:	50e2      	str	r2, [r4, r3]
  2b77be:	23d8      	movs	r3, #216
  2b77c0:	6fa2      	ldr	r2, [r4, #120]
  2b77c2:	58e1      	ldr	r1, [r4, r3]
  2b77c4:	920a      	str	r2, [sp, #40]
  2b77c6:	4281      	cmp	r1, r0
  2b77c8:	d100      	bne.n	2b77cc <_ZN11CHudManager4loadEv+0x82c>
  2b77ca:	e17c      	b.n	2b7ac6 <_ZN11CHudManager4loadEv+0xb26>
  2b77cc:	600a      	str	r2, [r1, #0]
  2b77ce:	58e2      	ldr	r2, [r4, r3]
  2b77d0:	3204      	adds	r2, #4
  2b77d2:	50e2      	str	r2, [r4, r3]
  2b77d4:	2388      	movs	r3, #136
  2b77d6:	58e2      	ldr	r2, [r4, r3]
  2b77d8:	20dc      	movs	r0, #220
  2b77da:	23d8      	movs	r3, #216
  2b77dc:	58e1      	ldr	r1, [r4, r3]
  2b77de:	5820      	ldr	r0, [r4, r0]
  2b77e0:	9209      	str	r2, [sp, #36]
  2b77e2:	4281      	cmp	r1, r0
  2b77e4:	d100      	bne.n	2b77e8 <_ZN11CHudManager4loadEv+0x848>
  2b77e6:	e173      	b.n	2b7ad0 <_ZN11CHudManager4loadEv+0xb30>
  2b77e8:	600a      	str	r2, [r1, #0]
  2b77ea:	58e2      	ldr	r2, [r4, r3]
  2b77ec:	3204      	adds	r2, #4
  2b77ee:	50e2      	str	r2, [r4, r3]
  2b77f0:	238c      	movs	r3, #140
  2b77f2:	58e2      	ldr	r2, [r4, r3]
  2b77f4:	20dc      	movs	r0, #220
  2b77f6:	23d8      	movs	r3, #216
  2b77f8:	58e1      	ldr	r1, [r4, r3]
  2b77fa:	5820      	ldr	r0, [r4, r0]
  2b77fc:	9208      	str	r2, [sp, #32]
  2b77fe:	4281      	cmp	r1, r0
  2b7800:	d100      	bne.n	2b7804 <_ZN11CHudManager4loadEv+0x864>
  2b7802:	e16a      	b.n	2b7ada <_ZN11CHudManager4loadEv+0xb3a>
  2b7804:	600a      	str	r2, [r1, #0]
  2b7806:	58e2      	ldr	r2, [r4, r3]
  2b7808:	3204      	adds	r2, #4
  2b780a:	50e2      	str	r2, [r4, r3]
  2b780c:	2394      	movs	r3, #148
  2b780e:	58e2      	ldr	r2, [r4, r3]
  2b7810:	20dc      	movs	r0, #220
  2b7812:	23d8      	movs	r3, #216
  2b7814:	58e1      	ldr	r1, [r4, r3]
  2b7816:	5820      	ldr	r0, [r4, r0]
  2b7818:	9207      	str	r2, [sp, #28]
  2b781a:	4281      	cmp	r1, r0
  2b781c:	d100      	bne.n	2b7820 <_ZN11CHudManager4loadEv+0x880>
  2b781e:	e161      	b.n	2b7ae4 <_ZN11CHudManager4loadEv+0xb44>
  2b7820:	600a      	str	r2, [r1, #0]
  2b7822:	58e2      	ldr	r2, [r4, r3]
  2b7824:	20dc      	movs	r0, #220
  2b7826:	5820      	ldr	r0, [r4, r0]
  2b7828:	3204      	adds	r2, #4
  2b782a:	50e2      	str	r2, [r4, r3]
  2b782c:	23d8      	movs	r3, #216
  2b782e:	6fe2      	ldr	r2, [r4, #124]
  2b7830:	58e1      	ldr	r1, [r4, r3]
  2b7832:	9206      	str	r2, [sp, #24]
  2b7834:	4281      	cmp	r1, r0
  2b7836:	d100      	bne.n	2b783a <_ZN11CHudManager4loadEv+0x89a>
  2b7838:	e161      	b.n	2b7afe <_ZN11CHudManager4loadEv+0xb5e>
  2b783a:	600a      	str	r2, [r1, #0]
  2b783c:	58e2      	ldr	r2, [r4, r3]
  2b783e:	3204      	adds	r2, #4
  2b7840:	50e2      	str	r2, [r4, r3]
  2b7842:	23b8      	movs	r3, #184
  2b7844:	58e2      	ldr	r2, [r4, r3]
  2b7846:	20dc      	movs	r0, #220
  2b7848:	23d8      	movs	r3, #216
  2b784a:	58e1      	ldr	r1, [r4, r3]
  2b784c:	5820      	ldr	r0, [r4, r0]
  2b784e:	9205      	str	r2, [sp, #20]
  2b7850:	4281      	cmp	r1, r0
  2b7852:	d100      	bne.n	2b7856 <_ZN11CHudManager4loadEv+0x8b6>
  2b7854:	e158      	b.n	2b7b08 <_ZN11CHudManager4loadEv+0xb68>
  2b7856:	600a      	str	r2, [r1, #0]
  2b7858:	58e2      	ldr	r2, [r4, r3]
  2b785a:	3204      	adds	r2, #4
  2b785c:	50e2      	str	r2, [r4, r3]
  2b785e:	68a3      	ldr	r3, [r4, #8]
  2b7860:	b025      	add	sp, #148
  2b7862:	6063      	str	r3, [r4, #4]
  2b7864:	bc3c      	pop	{r2, r3, r4, r5}
  2b7866:	4690      	mov	r8, r2
  2b7868:	4699      	mov	r9, r3
  2b786a:	46a2      	mov	sl, r4
  2b786c:	46ab      	mov	fp, r5
  2b786e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b7870:	1c28      	adds	r0, r5, #0
  2b7872:	aa22      	add	r2, sp, #136
  2b7874:	f7ff f88c 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b7878:	e665      	b.n	2b7546 <_ZN11CHudManager4loadEv+0x5a6>
  2b787a:	1c28      	adds	r0, r5, #0
  2b787c:	aa21      	add	r2, sp, #132
  2b787e:	f7ff f887 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b7882:	23dc      	movs	r3, #220
  2b7884:	59a1      	ldr	r1, [r4, r6]
  2b7886:	58e3      	ldr	r3, [r4, r3]
  2b7888:	428b      	cmp	r3, r1
  2b788a:	d000      	beq.n	2b788e <_ZN11CHudManager4loadEv+0x8ee>
  2b788c:	e66e      	b.n	2b756c <_ZN11CHudManager4loadEv+0x5cc>
  2b788e:	1c22      	adds	r2, r4, #0
  2b7890:	3280      	adds	r2, #128
  2b7892:	1c28      	adds	r0, r5, #0
  2b7894:	f7ff f87c 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b7898:	e66f      	b.n	2b757a <_ZN11CHudManager4loadEv+0x5da>
  2b789a:	1c28      	adds	r0, r5, #0
  2b789c:	aa20      	add	r2, sp, #128
  2b789e:	f7ff f877 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b78a2:	23d8      	movs	r3, #216
  2b78a4:	20dc      	movs	r0, #220
  2b78a6:	6aa2      	ldr	r2, [r4, #40]
  2b78a8:	58e1      	ldr	r1, [r4, r3]
  2b78aa:	5820      	ldr	r0, [r4, r0]
  2b78ac:	921f      	str	r2, [sp, #124]
  2b78ae:	4281      	cmp	r1, r0
  2b78b0:	d000      	beq.n	2b78b4 <_ZN11CHudManager4loadEv+0x914>
  2b78b2:	e679      	b.n	2b75a8 <_ZN11CHudManager4loadEv+0x608>
  2b78b4:	1c28      	adds	r0, r5, #0
  2b78b6:	aa1f      	add	r2, sp, #124
  2b78b8:	f7ff f86a 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b78bc:	23d8      	movs	r3, #216
  2b78be:	20dc      	movs	r0, #220
  2b78c0:	6ae2      	ldr	r2, [r4, #44]
  2b78c2:	58e1      	ldr	r1, [r4, r3]
  2b78c4:	5820      	ldr	r0, [r4, r0]
  2b78c6:	921e      	str	r2, [sp, #120]
  2b78c8:	4281      	cmp	r1, r0
  2b78ca:	d000      	beq.n	2b78ce <_ZN11CHudManager4loadEv+0x92e>
  2b78cc:	e679      	b.n	2b75c2 <_ZN11CHudManager4loadEv+0x622>
  2b78ce:	1c28      	adds	r0, r5, #0
  2b78d0:	aa1e      	add	r2, sp, #120
  2b78d2:	f7ff f85d 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b78d6:	23d8      	movs	r3, #216
  2b78d8:	20dc      	movs	r0, #220
  2b78da:	6b22      	ldr	r2, [r4, #48]
  2b78dc:	58e1      	ldr	r1, [r4, r3]
  2b78de:	5820      	ldr	r0, [r4, r0]
  2b78e0:	921d      	str	r2, [sp, #116]
  2b78e2:	4281      	cmp	r1, r0
  2b78e4:	d000      	beq.n	2b78e8 <_ZN11CHudManager4loadEv+0x948>
  2b78e6:	e679      	b.n	2b75dc <_ZN11CHudManager4loadEv+0x63c>
  2b78e8:	1c28      	adds	r0, r5, #0
  2b78ea:	aa1d      	add	r2, sp, #116
  2b78ec:	f7ff f850 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b78f0:	23d8      	movs	r3, #216
  2b78f2:	20dc      	movs	r0, #220
  2b78f4:	6b62      	ldr	r2, [r4, #52]
  2b78f6:	58e1      	ldr	r1, [r4, r3]
  2b78f8:	5820      	ldr	r0, [r4, r0]
  2b78fa:	921c      	str	r2, [sp, #112]
  2b78fc:	4281      	cmp	r1, r0
  2b78fe:	d000      	beq.n	2b7902 <_ZN11CHudManager4loadEv+0x962>
  2b7900:	e679      	b.n	2b75f6 <_ZN11CHudManager4loadEv+0x656>
  2b7902:	1c28      	adds	r0, r5, #0
  2b7904:	aa1c      	add	r2, sp, #112
  2b7906:	f7ff f843 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b790a:	23d8      	movs	r3, #216
  2b790c:	20dc      	movs	r0, #220
  2b790e:	6ba2      	ldr	r2, [r4, #56]
  2b7910:	58e1      	ldr	r1, [r4, r3]
  2b7912:	5820      	ldr	r0, [r4, r0]
  2b7914:	921b      	str	r2, [sp, #108]
  2b7916:	4281      	cmp	r1, r0
  2b7918:	d000      	beq.n	2b791c <_ZN11CHudManager4loadEv+0x97c>
  2b791a:	e679      	b.n	2b7610 <_ZN11CHudManager4loadEv+0x670>
  2b791c:	1c28      	adds	r0, r5, #0
  2b791e:	aa1b      	add	r2, sp, #108
  2b7920:	f7ff f836 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b7924:	23d8      	movs	r3, #216
  2b7926:	20dc      	movs	r0, #220
  2b7928:	6be2      	ldr	r2, [r4, #60]
  2b792a:	58e1      	ldr	r1, [r4, r3]
  2b792c:	5820      	ldr	r0, [r4, r0]
  2b792e:	921a      	str	r2, [sp, #104]
  2b7930:	4281      	cmp	r1, r0
  2b7932:	d000      	beq.n	2b7936 <_ZN11CHudManager4loadEv+0x996>
  2b7934:	e679      	b.n	2b762a <_ZN11CHudManager4loadEv+0x68a>
  2b7936:	1c28      	adds	r0, r5, #0
  2b7938:	aa1a      	add	r2, sp, #104
  2b793a:	f7ff f829 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b793e:	23d8      	movs	r3, #216
  2b7940:	20dc      	movs	r0, #220
  2b7942:	6c22      	ldr	r2, [r4, #64]
  2b7944:	58e1      	ldr	r1, [r4, r3]
  2b7946:	5820      	ldr	r0, [r4, r0]
  2b7948:	9219      	str	r2, [sp, #100]
  2b794a:	4281      	cmp	r1, r0
  2b794c:	d000      	beq.n	2b7950 <_ZN11CHudManager4loadEv+0x9b0>
  2b794e:	e679      	b.n	2b7644 <_ZN11CHudManager4loadEv+0x6a4>
  2b7950:	1c28      	adds	r0, r5, #0
  2b7952:	aa19      	add	r2, sp, #100
  2b7954:	f7ff f81c 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b7958:	23d8      	movs	r3, #216
  2b795a:	20dc      	movs	r0, #220
  2b795c:	6c62      	ldr	r2, [r4, #68]
  2b795e:	58e1      	ldr	r1, [r4, r3]
  2b7960:	5820      	ldr	r0, [r4, r0]
  2b7962:	9218      	str	r2, [sp, #96]
  2b7964:	4281      	cmp	r1, r0
  2b7966:	d000      	beq.n	2b796a <_ZN11CHudManager4loadEv+0x9ca>
  2b7968:	e679      	b.n	2b765e <_ZN11CHudManager4loadEv+0x6be>
  2b796a:	1c28      	adds	r0, r5, #0
  2b796c:	aa18      	add	r2, sp, #96
  2b796e:	f7ff f80f 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b7972:	23d8      	movs	r3, #216
  2b7974:	20dc      	movs	r0, #220
  2b7976:	6d62      	ldr	r2, [r4, #84]
  2b7978:	58e1      	ldr	r1, [r4, r3]
  2b797a:	5820      	ldr	r0, [r4, r0]
  2b797c:	9217      	str	r2, [sp, #92]
  2b797e:	4281      	cmp	r1, r0
  2b7980:	d000      	beq.n	2b7984 <_ZN11CHudManager4loadEv+0x9e4>
  2b7982:	e679      	b.n	2b7678 <_ZN11CHudManager4loadEv+0x6d8>
  2b7984:	1c28      	adds	r0, r5, #0
  2b7986:	aa17      	add	r2, sp, #92
  2b7988:	f7ff f802 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b798c:	23d8      	movs	r3, #216
  2b798e:	20dc      	movs	r0, #220
  2b7990:	6da2      	ldr	r2, [r4, #88]
  2b7992:	58e1      	ldr	r1, [r4, r3]
  2b7994:	5820      	ldr	r0, [r4, r0]
  2b7996:	9216      	str	r2, [sp, #88]
  2b7998:	4281      	cmp	r1, r0
  2b799a:	d000      	beq.n	2b799e <_ZN11CHudManager4loadEv+0x9fe>
  2b799c:	e679      	b.n	2b7692 <_ZN11CHudManager4loadEv+0x6f2>
  2b799e:	1c28      	adds	r0, r5, #0
  2b79a0:	aa16      	add	r2, sp, #88
  2b79a2:	f7fe fff5 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b79a6:	23d8      	movs	r3, #216
  2b79a8:	20dc      	movs	r0, #220
  2b79aa:	6de2      	ldr	r2, [r4, #92]
  2b79ac:	58e1      	ldr	r1, [r4, r3]
  2b79ae:	5820      	ldr	r0, [r4, r0]
  2b79b0:	9215      	str	r2, [sp, #84]
  2b79b2:	4281      	cmp	r1, r0
  2b79b4:	d000      	beq.n	2b79b8 <_ZN11CHudManager4loadEv+0xa18>
  2b79b6:	e679      	b.n	2b76ac <_ZN11CHudManager4loadEv+0x70c>
  2b79b8:	1c28      	adds	r0, r5, #0
  2b79ba:	aa15      	add	r2, sp, #84
  2b79bc:	f7fe ffe8 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b79c0:	23d8      	movs	r3, #216
  2b79c2:	20dc      	movs	r0, #220
  2b79c4:	6e22      	ldr	r2, [r4, #96]
  2b79c6:	58e1      	ldr	r1, [r4, r3]
  2b79c8:	5820      	ldr	r0, [r4, r0]
  2b79ca:	9214      	str	r2, [sp, #80]
  2b79cc:	4281      	cmp	r1, r0
  2b79ce:	d000      	beq.n	2b79d2 <_ZN11CHudManager4loadEv+0xa32>
  2b79d0:	e679      	b.n	2b76c6 <_ZN11CHudManager4loadEv+0x726>
  2b79d2:	1c28      	adds	r0, r5, #0
  2b79d4:	aa14      	add	r2, sp, #80
  2b79d6:	f7fe ffdb 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b79da:	23d8      	movs	r3, #216
  2b79dc:	20dc      	movs	r0, #220
  2b79de:	6e62      	ldr	r2, [r4, #100]
  2b79e0:	58e1      	ldr	r1, [r4, r3]
  2b79e2:	5820      	ldr	r0, [r4, r0]
  2b79e4:	9213      	str	r2, [sp, #76]
  2b79e6:	4281      	cmp	r1, r0
  2b79e8:	d000      	beq.n	2b79ec <_ZN11CHudManager4loadEv+0xa4c>
  2b79ea:	e679      	b.n	2b76e0 <_ZN11CHudManager4loadEv+0x740>
  2b79ec:	1c28      	adds	r0, r5, #0
  2b79ee:	aa13      	add	r2, sp, #76
  2b79f0:	f7fe ffce 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b79f4:	23d8      	movs	r3, #216
  2b79f6:	20dc      	movs	r0, #220
  2b79f8:	6ea2      	ldr	r2, [r4, #104]
  2b79fa:	58e1      	ldr	r1, [r4, r3]
  2b79fc:	5820      	ldr	r0, [r4, r0]
  2b79fe:	9212      	str	r2, [sp, #72]
  2b7a00:	4281      	cmp	r1, r0
  2b7a02:	d000      	beq.n	2b7a06 <_ZN11CHudManager4loadEv+0xa66>
  2b7a04:	e679      	b.n	2b76fa <_ZN11CHudManager4loadEv+0x75a>
  2b7a06:	1c28      	adds	r0, r5, #0
  2b7a08:	aa12      	add	r2, sp, #72
  2b7a0a:	f7fe ffc1 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b7a0e:	23d8      	movs	r3, #216
  2b7a10:	20dc      	movs	r0, #220
  2b7a12:	6ee2      	ldr	r2, [r4, #108]
  2b7a14:	58e1      	ldr	r1, [r4, r3]
  2b7a16:	5820      	ldr	r0, [r4, r0]
  2b7a18:	9211      	str	r2, [sp, #68]
  2b7a1a:	4281      	cmp	r1, r0
  2b7a1c:	d000      	beq.n	2b7a20 <_ZN11CHudManager4loadEv+0xa80>
  2b7a1e:	e679      	b.n	2b7714 <_ZN11CHudManager4loadEv+0x774>
  2b7a20:	1c28      	adds	r0, r5, #0
  2b7a22:	aa11      	add	r2, sp, #68
  2b7a24:	f7fe ffb4 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b7a28:	23d8      	movs	r3, #216
  2b7a2a:	20dc      	movs	r0, #220
  2b7a2c:	6f22      	ldr	r2, [r4, #112]
  2b7a2e:	58e1      	ldr	r1, [r4, r3]
  2b7a30:	5820      	ldr	r0, [r4, r0]
  2b7a32:	9210      	str	r2, [sp, #64]
  2b7a34:	4281      	cmp	r1, r0
  2b7a36:	d000      	beq.n	2b7a3a <_ZN11CHudManager4loadEv+0xa9a>
  2b7a38:	e679      	b.n	2b772e <_ZN11CHudManager4loadEv+0x78e>
  2b7a3a:	1c28      	adds	r0, r5, #0
  2b7a3c:	aa10      	add	r2, sp, #64
  2b7a3e:	f7fe ffa7 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b7a42:	23d8      	movs	r3, #216
  2b7a44:	20dc      	movs	r0, #220
  2b7a46:	6ca2      	ldr	r2, [r4, #72]
  2b7a48:	58e1      	ldr	r1, [r4, r3]
  2b7a4a:	5820      	ldr	r0, [r4, r0]
  2b7a4c:	920f      	str	r2, [sp, #60]
  2b7a4e:	4281      	cmp	r1, r0
  2b7a50:	d000      	beq.n	2b7a54 <_ZN11CHudManager4loadEv+0xab4>
  2b7a52:	e679      	b.n	2b7748 <_ZN11CHudManager4loadEv+0x7a8>
  2b7a54:	1c28      	adds	r0, r5, #0
  2b7a56:	aa0f      	add	r2, sp, #60
  2b7a58:	f7fe ff9a 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b7a5c:	23d8      	movs	r3, #216
  2b7a5e:	20dc      	movs	r0, #220
  2b7a60:	6ce2      	ldr	r2, [r4, #76]
  2b7a62:	58e1      	ldr	r1, [r4, r3]
  2b7a64:	5820      	ldr	r0, [r4, r0]
  2b7a66:	920e      	str	r2, [sp, #56]
  2b7a68:	4281      	cmp	r1, r0
  2b7a6a:	d000      	beq.n	2b7a6e <_ZN11CHudManager4loadEv+0xace>
  2b7a6c:	e679      	b.n	2b7762 <_ZN11CHudManager4loadEv+0x7c2>
  2b7a6e:	1c28      	adds	r0, r5, #0
  2b7a70:	aa0e      	add	r2, sp, #56
  2b7a72:	f7fe ff8d 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b7a76:	23d8      	movs	r3, #216
  2b7a78:	20dc      	movs	r0, #220
  2b7a7a:	6d22      	ldr	r2, [r4, #80]
  2b7a7c:	58e1      	ldr	r1, [r4, r3]
  2b7a7e:	5820      	ldr	r0, [r4, r0]
  2b7a80:	920d      	str	r2, [sp, #52]
  2b7a82:	4281      	cmp	r1, r0
  2b7a84:	d000      	beq.n	2b7a88 <_ZN11CHudManager4loadEv+0xae8>
  2b7a86:	e679      	b.n	2b777c <_ZN11CHudManager4loadEv+0x7dc>
  2b7a88:	1c28      	adds	r0, r5, #0
  2b7a8a:	aa0d      	add	r2, sp, #52
  2b7a8c:	f7fe ff80 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b7a90:	e678      	b.n	2b7784 <_ZN11CHudManager4loadEv+0x7e4>
  2b7a92:	1c28      	adds	r0, r5, #0
  2b7a94:	aa0c      	add	r2, sp, #48
  2b7a96:	f7fe ff7b 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b7a9a:	23d8      	movs	r3, #216
  2b7a9c:	20dc      	movs	r0, #220
  2b7a9e:	6f62      	ldr	r2, [r4, #116]
  2b7aa0:	58e1      	ldr	r1, [r4, r3]
  2b7aa2:	5820      	ldr	r0, [r4, r0]
  2b7aa4:	920b      	str	r2, [sp, #44]
  2b7aa6:	4281      	cmp	r1, r0
  2b7aa8:	d000      	beq.n	2b7aac <_ZN11CHudManager4loadEv+0xb0c>
  2b7aaa:	e682      	b.n	2b77b2 <_ZN11CHudManager4loadEv+0x812>
  2b7aac:	1c28      	adds	r0, r5, #0
  2b7aae:	aa0b      	add	r2, sp, #44
  2b7ab0:	f7fe ff6e 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b7ab4:	23d8      	movs	r3, #216
  2b7ab6:	20dc      	movs	r0, #220
  2b7ab8:	6fa2      	ldr	r2, [r4, #120]
  2b7aba:	58e1      	ldr	r1, [r4, r3]
  2b7abc:	5820      	ldr	r0, [r4, r0]
  2b7abe:	920a      	str	r2, [sp, #40]
  2b7ac0:	4281      	cmp	r1, r0
  2b7ac2:	d000      	beq.n	2b7ac6 <_ZN11CHudManager4loadEv+0xb26>
  2b7ac4:	e682      	b.n	2b77cc <_ZN11CHudManager4loadEv+0x82c>
  2b7ac6:	1c28      	adds	r0, r5, #0
  2b7ac8:	aa0a      	add	r2, sp, #40
  2b7aca:	f7fe ff61 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b7ace:	e681      	b.n	2b77d4 <_ZN11CHudManager4loadEv+0x834>
  2b7ad0:	1c28      	adds	r0, r5, #0
  2b7ad2:	aa09      	add	r2, sp, #36
  2b7ad4:	f7fe ff5c 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b7ad8:	e68a      	b.n	2b77f0 <_ZN11CHudManager4loadEv+0x850>
  2b7ada:	1c28      	adds	r0, r5, #0
  2b7adc:	aa08      	add	r2, sp, #32
  2b7ade:	f7fe ff57 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b7ae2:	e693      	b.n	2b780c <_ZN11CHudManager4loadEv+0x86c>
  2b7ae4:	1c28      	adds	r0, r5, #0
  2b7ae6:	aa07      	add	r2, sp, #28
  2b7ae8:	f7fe ff52 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b7aec:	23d8      	movs	r3, #216
  2b7aee:	20dc      	movs	r0, #220
  2b7af0:	6fe2      	ldr	r2, [r4, #124]
  2b7af2:	58e1      	ldr	r1, [r4, r3]
  2b7af4:	5820      	ldr	r0, [r4, r0]
  2b7af6:	9206      	str	r2, [sp, #24]
  2b7af8:	4281      	cmp	r1, r0
  2b7afa:	d000      	beq.n	2b7afe <_ZN11CHudManager4loadEv+0xb5e>
  2b7afc:	e69d      	b.n	2b783a <_ZN11CHudManager4loadEv+0x89a>
  2b7afe:	1c28      	adds	r0, r5, #0
  2b7b00:	aa06      	add	r2, sp, #24
  2b7b02:	f7fe ff45 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b7b06:	e69c      	b.n	2b7842 <_ZN11CHudManager4loadEv+0x8a2>
  2b7b08:	1c28      	adds	r0, r5, #0
  2b7b0a:	aa05      	add	r2, sp, #20
  2b7b0c:	f7fe ff40 	bl	2b6990 <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2b7b10:	e6a5      	b.n	2b785e <_ZN11CHudManager4loadEv+0x8be>
