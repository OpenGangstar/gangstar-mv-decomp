/* _ZN11OptimTweaksC1Ev
 * OptimTweaks::OptimTweaks()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66819
 * Address: 0x0028b0dd  Size: 0x3e8
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:OptimTweaks; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66819
 * Status: analysis listing
 */

0028b0dc <_ZN11OptimTweaksC1Ev>:
  28b0dc:	b5f0      	push	{r4, r5, r6, r7, lr}
  28b0de:	4647      	mov	r7, r8
  28b0e0:	b480      	push	{r7}
  28b0e2:	1c05      	adds	r5, r0, #0
  28b0e4:	f7f7 f990 	bl	282408 <_ZN11Application11GetInstanceEv>
  28b0e8:	4ba5      	ldr	r3, [pc, #660]	(28b380 <_ZN11OptimTweaksC1Ev+0x2a4>)
  28b0ea:	4ca6      	ldr	r4, [pc, #664]	(28b384 <_ZN11OptimTweaksC1Ev+0x2a8>)
  28b0ec:	4ea6      	ldr	r6, [pc, #664]	(28b388 <_ZN11OptimTweaksC1Ev+0x2ac>)
  28b0ee:	58c1      	ldr	r1, [r0, r3]
  28b0f0:	1c28      	adds	r0, r5, #0
  28b0f2:	f7ff f8c7 	bl	28a284 <_ZN6glitch8debugger10CTweakableC2EPNS_7IDeviceE>
  28b0f6:	4ba5      	ldr	r3, [pc, #660]	(28b38c <_ZN11OptimTweaksC1Ev+0x2b0>)
  28b0f8:	447c      	add	r4, pc
  28b0fa:	49a5      	ldr	r1, [pc, #660]	(28b390 <_ZN11OptimTweaksC1Ev+0x2b4>)
  28b0fc:	58e3      	ldr	r3, [r4, r3]
  28b0fe:	1c28      	adds	r0, r5, #0
  28b100:	1861      	adds	r1, r4, r1
  28b102:	3308      	adds	r3, #8
  28b104:	602b      	str	r3, [r5, #0]
  28b106:	1d8a      	adds	r2, r1, #6
  28b108:	3054      	adds	r0, #84
  28b10a:	f7ff fcbf 	bl	28aa8c <_ZNSs9_M_assignEPKcS0_>
  28b10e:	4ba1      	ldr	r3, [pc, #644]	(28b394 <_ZN11OptimTweaksC1Ev+0x2b8>)
  28b110:	49a1      	ldr	r1, [pc, #644]	(28b398 <_ZN11OptimTweaksC1Ev+0x2bc>)
  28b112:	1c28      	adds	r0, r5, #0
  28b114:	58e2      	ldr	r2, [r4, r3]
  28b116:	1861      	adds	r1, r4, r1
  28b118:	f7ff fd8e 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b11c:	4b9f      	ldr	r3, [pc, #636]	(28b39c <_ZN11OptimTweaksC1Ev+0x2c0>)
  28b11e:	49a0      	ldr	r1, [pc, #640]	(28b3a0 <_ZN11OptimTweaksC1Ev+0x2c4>)
  28b120:	1c28      	adds	r0, r5, #0
  28b122:	58e2      	ldr	r2, [r4, r3]
  28b124:	1861      	adds	r1, r4, r1
  28b126:	f7ff fd87 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b12a:	4b9e      	ldr	r3, [pc, #632]	(28b3a4 <_ZN11OptimTweaksC1Ev+0x2c8>)
  28b12c:	19a6      	adds	r6, r4, r6
  28b12e:	1c28      	adds	r0, r5, #0
  28b130:	58e2      	ldr	r2, [r4, r3]
  28b132:	1c31      	adds	r1, r6, #0
  28b134:	f7ff fd52 	bl	28abdc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  28b138:	4a9b      	ldr	r2, [pc, #620]	(28b3a8 <_ZN11OptimTweaksC1Ev+0x2cc>)
  28b13a:	1c28      	adds	r0, r5, #0
  28b13c:	1c31      	adds	r1, r6, #0
  28b13e:	18a2      	adds	r2, r4, r2
  28b140:	f7ff ffa6 	bl	28b090 <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_.clone.8>
  28b144:	4b99      	ldr	r3, [pc, #612]	(28b3ac <_ZN11OptimTweaksC1Ev+0x2d0>)
  28b146:	499a      	ldr	r1, [pc, #616]	(28b3b0 <_ZN11OptimTweaksC1Ev+0x2d4>)
  28b148:	1c28      	adds	r0, r5, #0
  28b14a:	58e2      	ldr	r2, [r4, r3]
  28b14c:	1861      	adds	r1, r4, r1
  28b14e:	f7ff fd73 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b152:	4b98      	ldr	r3, [pc, #608]	(28b3b4 <_ZN11OptimTweaksC1Ev+0x2d8>)
  28b154:	4998      	ldr	r1, [pc, #608]	(28b3b8 <_ZN11OptimTweaksC1Ev+0x2dc>)
  28b156:	1c28      	adds	r0, r5, #0
  28b158:	58e2      	ldr	r2, [r4, r3]
  28b15a:	1861      	adds	r1, r4, r1
  28b15c:	f7ff fd6c 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b160:	4b96      	ldr	r3, [pc, #600]	(28b3bc <_ZN11OptimTweaksC1Ev+0x2e0>)
  28b162:	4997      	ldr	r1, [pc, #604]	(28b3c0 <_ZN11OptimTweaksC1Ev+0x2e4>)
  28b164:	1c28      	adds	r0, r5, #0
  28b166:	58e2      	ldr	r2, [r4, r3]
  28b168:	1861      	adds	r1, r4, r1
  28b16a:	f7ff fd65 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b16e:	4b95      	ldr	r3, [pc, #596]	(28b3c4 <_ZN11OptimTweaksC1Ev+0x2e8>)
  28b170:	4995      	ldr	r1, [pc, #596]	(28b3c8 <_ZN11OptimTweaksC1Ev+0x2ec>)
  28b172:	1c28      	adds	r0, r5, #0
  28b174:	58e2      	ldr	r2, [r4, r3]
  28b176:	1861      	adds	r1, r4, r1
  28b178:	f7ff fd30 	bl	28abdc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  28b17c:	4b93      	ldr	r3, [pc, #588]	(28b3cc <_ZN11OptimTweaksC1Ev+0x2f0>)
  28b17e:	4994      	ldr	r1, [pc, #592]	(28b3d0 <_ZN11OptimTweaksC1Ev+0x2f4>)
  28b180:	1c28      	adds	r0, r5, #0
  28b182:	58e2      	ldr	r2, [r4, r3]
  28b184:	1861      	adds	r1, r4, r1
  28b186:	f7ff fd57 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b18a:	4b92      	ldr	r3, [pc, #584]	(28b3d4 <_ZN11OptimTweaksC1Ev+0x2f8>)
  28b18c:	4992      	ldr	r1, [pc, #584]	(28b3d8 <_ZN11OptimTweaksC1Ev+0x2fc>)
  28b18e:	1c28      	adds	r0, r5, #0
  28b190:	58e2      	ldr	r2, [r4, r3]
  28b192:	1861      	adds	r1, r4, r1
  28b194:	f7ff fd50 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b198:	4b90      	ldr	r3, [pc, #576]	(28b3dc <_ZN11OptimTweaksC1Ev+0x300>)
  28b19a:	4991      	ldr	r1, [pc, #580]	(28b3e0 <_ZN11OptimTweaksC1Ev+0x304>)
  28b19c:	1c28      	adds	r0, r5, #0
  28b19e:	58e2      	ldr	r2, [r4, r3]
  28b1a0:	1861      	adds	r1, r4, r1
  28b1a2:	f7ff fd49 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b1a6:	4b8f      	ldr	r3, [pc, #572]	(28b3e4 <_ZN11OptimTweaksC1Ev+0x308>)
  28b1a8:	498f      	ldr	r1, [pc, #572]	(28b3e8 <_ZN11OptimTweaksC1Ev+0x30c>)
  28b1aa:	1c28      	adds	r0, r5, #0
  28b1ac:	58e2      	ldr	r2, [r4, r3]
  28b1ae:	1861      	adds	r1, r4, r1
  28b1b0:	f7ff fd42 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b1b4:	4b8d      	ldr	r3, [pc, #564]	(28b3ec <_ZN11OptimTweaksC1Ev+0x310>)
  28b1b6:	498e      	ldr	r1, [pc, #568]	(28b3f0 <_ZN11OptimTweaksC1Ev+0x314>)
  28b1b8:	1c28      	adds	r0, r5, #0
  28b1ba:	58e2      	ldr	r2, [r4, r3]
  28b1bc:	1861      	adds	r1, r4, r1
  28b1be:	f7ff fd3b 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b1c2:	4b8c      	ldr	r3, [pc, #560]	(28b3f4 <_ZN11OptimTweaksC1Ev+0x318>)
  28b1c4:	498c      	ldr	r1, [pc, #560]	(28b3f8 <_ZN11OptimTweaksC1Ev+0x31c>)
  28b1c6:	1c28      	adds	r0, r5, #0
  28b1c8:	58e2      	ldr	r2, [r4, r3]
  28b1ca:	1861      	adds	r1, r4, r1
  28b1cc:	f7ff fd34 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b1d0:	4b8a      	ldr	r3, [pc, #552]	(28b3fc <_ZN11OptimTweaksC1Ev+0x320>)
  28b1d2:	498b      	ldr	r1, [pc, #556]	(28b400 <_ZN11OptimTweaksC1Ev+0x324>)
  28b1d4:	1c28      	adds	r0, r5, #0
  28b1d6:	58e2      	ldr	r2, [r4, r3]
  28b1d8:	1861      	adds	r1, r4, r1
  28b1da:	4e8a      	ldr	r6, [pc, #552]	(28b404 <_ZN11OptimTweaksC1Ev+0x328>)
  28b1dc:	f7ff fd2c 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b1e0:	4b89      	ldr	r3, [pc, #548]	(28b408 <_ZN11OptimTweaksC1Ev+0x32c>)
  28b1e2:	19a6      	adds	r6, r4, r6
  28b1e4:	1c28      	adds	r0, r5, #0
  28b1e6:	58e2      	ldr	r2, [r4, r3]
  28b1e8:	1c31      	adds	r1, r6, #0
  28b1ea:	f7ff fcf7 	bl	28abdc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  28b1ee:	4a87      	ldr	r2, [pc, #540]	(28b40c <_ZN11OptimTweaksC1Ev+0x330>)
  28b1f0:	1c28      	adds	r0, r5, #0
  28b1f2:	1c31      	adds	r1, r6, #0
  28b1f4:	18a2      	adds	r2, r4, r2
  28b1f6:	f7ff ff4b 	bl	28b090 <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_.clone.8>
  28b1fa:	4b85      	ldr	r3, [pc, #532]	(28b410 <_ZN11OptimTweaksC1Ev+0x334>)
  28b1fc:	4985      	ldr	r1, [pc, #532]	(28b414 <_ZN11OptimTweaksC1Ev+0x338>)
  28b1fe:	1c28      	adds	r0, r5, #0
  28b200:	58e2      	ldr	r2, [r4, r3]
  28b202:	1861      	adds	r1, r4, r1
  28b204:	4e84      	ldr	r6, [pc, #528]	(28b418 <_ZN11OptimTweaksC1Ev+0x33c>)
  28b206:	f7ff fd17 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b20a:	4b84      	ldr	r3, [pc, #528]	(28b41c <_ZN11OptimTweaksC1Ev+0x340>)
  28b20c:	19a6      	adds	r6, r4, r6
  28b20e:	1c28      	adds	r0, r5, #0
  28b210:	58e2      	ldr	r2, [r4, r3]
  28b212:	1c31      	adds	r1, r6, #0
  28b214:	f7ff fce2 	bl	28abdc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  28b218:	4a81      	ldr	r2, [pc, #516]	(28b420 <_ZN11OptimTweaksC1Ev+0x344>)
  28b21a:	1c28      	adds	r0, r5, #0
  28b21c:	1c31      	adds	r1, r6, #0
  28b21e:	18a2      	adds	r2, r4, r2
  28b220:	f7ff ff36 	bl	28b090 <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_.clone.8>
  28b224:	4b7f      	ldr	r3, [pc, #508]	(28b424 <_ZN11OptimTweaksC1Ev+0x348>)
  28b226:	4980      	ldr	r1, [pc, #512]	(28b428 <_ZN11OptimTweaksC1Ev+0x34c>)
  28b228:	1c28      	adds	r0, r5, #0
  28b22a:	58e2      	ldr	r2, [r4, r3]
  28b22c:	1861      	adds	r1, r4, r1
  28b22e:	f7ff fcd5 	bl	28abdc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  28b232:	4b7e      	ldr	r3, [pc, #504]	(28b42c <_ZN11OptimTweaksC1Ev+0x350>)
  28b234:	497e      	ldr	r1, [pc, #504]	(28b430 <_ZN11OptimTweaksC1Ev+0x354>)
  28b236:	1c28      	adds	r0, r5, #0
  28b238:	58e2      	ldr	r2, [r4, r3]
  28b23a:	1861      	adds	r1, r4, r1
  28b23c:	f7ff fcce 	bl	28abdc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  28b240:	4b7c      	ldr	r3, [pc, #496]	(28b434 <_ZN11OptimTweaksC1Ev+0x358>)
  28b242:	497d      	ldr	r1, [pc, #500]	(28b438 <_ZN11OptimTweaksC1Ev+0x35c>)
  28b244:	1c28      	adds	r0, r5, #0
  28b246:	58e2      	ldr	r2, [r4, r3]
  28b248:	1861      	adds	r1, r4, r1
  28b24a:	f7ff fcc7 	bl	28abdc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  28b24e:	4b7b      	ldr	r3, [pc, #492]	(28b43c <_ZN11OptimTweaksC1Ev+0x360>)
  28b250:	497b      	ldr	r1, [pc, #492]	(28b440 <_ZN11OptimTweaksC1Ev+0x364>)
  28b252:	1c28      	adds	r0, r5, #0
  28b254:	58e6      	ldr	r6, [r4, r3]
  28b256:	1861      	adds	r1, r4, r1
  28b258:	4f7a      	ldr	r7, [pc, #488]	(28b444 <_ZN11OptimTweaksC1Ev+0x368>)
  28b25a:	1c32      	adds	r2, r6, #0
  28b25c:	f7ff fcec 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b260:	f7f7 f8d2 	bl	282408 <_ZN11Application11GetInstanceEv>
  28b264:	7831      	ldrb	r1, [r6, #0]
  28b266:	f289 ff4d 	bl	515104 <_ZN3glf3App20EnableProfilerEventsEb>
  28b26a:	4b77      	ldr	r3, [pc, #476]	(28b448 <_ZN11OptimTweaksC1Ev+0x36c>)
  28b26c:	4977      	ldr	r1, [pc, #476]	(28b44c <_ZN11OptimTweaksC1Ev+0x370>)
  28b26e:	1c28      	adds	r0, r5, #0
  28b270:	58e2      	ldr	r2, [r4, r3]
  28b272:	1861      	adds	r1, r4, r1
  28b274:	f7ff fce0 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b278:	4b75      	ldr	r3, [pc, #468]	(28b450 <_ZN11OptimTweaksC1Ev+0x374>)
  28b27a:	4976      	ldr	r1, [pc, #472]	(28b454 <_ZN11OptimTweaksC1Ev+0x378>)
  28b27c:	1c28      	adds	r0, r5, #0
  28b27e:	58e2      	ldr	r2, [r4, r3]
  28b280:	1861      	adds	r1, r4, r1
  28b282:	f7ff fcab 	bl	28abdc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  28b286:	4b74      	ldr	r3, [pc, #464]	(28b458 <_ZN11OptimTweaksC1Ev+0x37c>)
  28b288:	4974      	ldr	r1, [pc, #464]	(28b45c <_ZN11OptimTweaksC1Ev+0x380>)
  28b28a:	1c28      	adds	r0, r5, #0
  28b28c:	58e2      	ldr	r2, [r4, r3]
  28b28e:	1861      	adds	r1, r4, r1
  28b290:	f7ff fcd2 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b294:	4b72      	ldr	r3, [pc, #456]	(28b460 <_ZN11OptimTweaksC1Ev+0x384>)
  28b296:	4973      	ldr	r1, [pc, #460]	(28b464 <_ZN11OptimTweaksC1Ev+0x388>)
  28b298:	1c28      	adds	r0, r5, #0
  28b29a:	58e2      	ldr	r2, [r4, r3]
  28b29c:	1861      	adds	r1, r4, r1
  28b29e:	f7ff fccb 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b2a2:	4b71      	ldr	r3, [pc, #452]	(28b468 <_ZN11OptimTweaksC1Ev+0x38c>)
  28b2a4:	4971      	ldr	r1, [pc, #452]	(28b46c <_ZN11OptimTweaksC1Ev+0x390>)
  28b2a6:	1c28      	adds	r0, r5, #0
  28b2a8:	58e2      	ldr	r2, [r4, r3]
  28b2aa:	1861      	adds	r1, r4, r1
  28b2ac:	f7ff fcc4 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b2b0:	4b6f      	ldr	r3, [pc, #444]	(28b470 <_ZN11OptimTweaksC1Ev+0x394>)
  28b2b2:	4970      	ldr	r1, [pc, #448]	(28b474 <_ZN11OptimTweaksC1Ev+0x398>)
  28b2b4:	1c28      	adds	r0, r5, #0
  28b2b6:	58e2      	ldr	r2, [r4, r3]
  28b2b8:	1861      	adds	r1, r4, r1
  28b2ba:	f7ff fcbd 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b2be:	4b6e      	ldr	r3, [pc, #440]	(28b478 <_ZN11OptimTweaksC1Ev+0x39c>)
  28b2c0:	496e      	ldr	r1, [pc, #440]	(28b47c <_ZN11OptimTweaksC1Ev+0x3a0>)
  28b2c2:	1c28      	adds	r0, r5, #0
  28b2c4:	58e2      	ldr	r2, [r4, r3]
  28b2c6:	1861      	adds	r1, r4, r1
  28b2c8:	f7ff fcb6 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b2cc:	4b6c      	ldr	r3, [pc, #432]	(28b480 <_ZN11OptimTweaksC1Ev+0x3a4>)
  28b2ce:	496d      	ldr	r1, [pc, #436]	(28b484 <_ZN11OptimTweaksC1Ev+0x3a8>)
  28b2d0:	1c28      	adds	r0, r5, #0
  28b2d2:	58e2      	ldr	r2, [r4, r3]
  28b2d4:	1861      	adds	r1, r4, r1
  28b2d6:	f7ff fcaf 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b2da:	4b6b      	ldr	r3, [pc, #428]	(28b488 <_ZN11OptimTweaksC1Ev+0x3ac>)
  28b2dc:	496b      	ldr	r1, [pc, #428]	(28b48c <_ZN11OptimTweaksC1Ev+0x3b0>)
  28b2de:	1c28      	adds	r0, r5, #0
  28b2e0:	58e2      	ldr	r2, [r4, r3]
  28b2e2:	1861      	adds	r1, r4, r1
  28b2e4:	f7ff fca8 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b2e8:	4b69      	ldr	r3, [pc, #420]	(28b490 <_ZN11OptimTweaksC1Ev+0x3b4>)
  28b2ea:	496a      	ldr	r1, [pc, #424]	(28b494 <_ZN11OptimTweaksC1Ev+0x3b8>)
  28b2ec:	4e6a      	ldr	r6, [pc, #424]	(28b498 <_ZN11OptimTweaksC1Ev+0x3bc>)
  28b2ee:	58e2      	ldr	r2, [r4, r3]
  28b2f0:	1c28      	adds	r0, r5, #0
  28b2f2:	1861      	adds	r1, r4, r1
  28b2f4:	f7ff fca0 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b2f8:	59a6      	ldr	r6, [r4, r6]
  28b2fa:	19e7      	adds	r7, r4, r7
  28b2fc:	1c28      	adds	r0, r5, #0
  28b2fe:	1c32      	adds	r2, r6, #0
  28b300:	1c39      	adds	r1, r7, #0
  28b302:	320c      	adds	r2, #12
  28b304:	f7ff fc6a 	bl	28abdc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  28b308:	4b64      	ldr	r3, [pc, #400]	(28b49c <_ZN11OptimTweaksC1Ev+0x3c0>)
  28b30a:	1c39      	adds	r1, r7, #0
  28b30c:	4f64      	ldr	r7, [pc, #400]	(28b4a0 <_ZN11OptimTweaksC1Ev+0x3c4>)
  28b30e:	191b      	adds	r3, r3, r4
  28b310:	1c1a      	adds	r2, r3, #0
  28b312:	1c28      	adds	r0, r5, #0
  28b314:	4698      	mov	r8, r3
  28b316:	19e7      	adds	r7, r4, r7
  28b318:	f7ff feba 	bl	28b090 <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_.clone.8>
  28b31c:	1c32      	adds	r2, r6, #0
  28b31e:	1c39      	adds	r1, r7, #0
  28b320:	1c28      	adds	r0, r5, #0
  28b322:	3210      	adds	r2, #16
  28b324:	f7ff fc5a 	bl	28abdc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  28b328:	4e5e      	ldr	r6, [pc, #376]	(28b4a4 <_ZN11OptimTweaksC1Ev+0x3c8>)
  28b32a:	1c39      	adds	r1, r7, #0
  28b32c:	4642      	mov	r2, r8
  28b32e:	1c28      	adds	r0, r5, #0
  28b330:	f7ff feae 	bl	28b090 <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_.clone.8>
  28b334:	4b5c      	ldr	r3, [pc, #368]	(28b4a8 <_ZN11OptimTweaksC1Ev+0x3cc>)
  28b336:	19a6      	adds	r6, r4, r6
  28b338:	1c28      	adds	r0, r5, #0
  28b33a:	58e2      	ldr	r2, [r4, r3]
  28b33c:	1c31      	adds	r1, r6, #0
  28b33e:	f7ff fc4d 	bl	28abdc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  28b342:	4a5a      	ldr	r2, [pc, #360]	(28b4ac <_ZN11OptimTweaksC1Ev+0x3d0>)
  28b344:	1c28      	adds	r0, r5, #0
  28b346:	1c31      	adds	r1, r6, #0
  28b348:	18a2      	adds	r2, r4, r2
  28b34a:	4e59      	ldr	r6, [pc, #356]	(28b4b0 <_ZN11OptimTweaksC1Ev+0x3d4>)
  28b34c:	f7ff fea0 	bl	28b090 <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_.clone.8>
  28b350:	4b58      	ldr	r3, [pc, #352]	(28b4b4 <_ZN11OptimTweaksC1Ev+0x3d8>)
  28b352:	19a6      	adds	r6, r4, r6
  28b354:	1c31      	adds	r1, r6, #0
  28b356:	58e2      	ldr	r2, [r4, r3]
  28b358:	1c28      	adds	r0, r5, #0
  28b35a:	f7ff fc3f 	bl	28abdc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  28b35e:	4a56      	ldr	r2, [pc, #344]	(28b4b8 <_ZN11OptimTweaksC1Ev+0x3dc>)
  28b360:	1c31      	adds	r1, r6, #0
  28b362:	1c28      	adds	r0, r5, #0
  28b364:	18a2      	adds	r2, r4, r2
  28b366:	f7ff fe93 	bl	28b090 <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_.clone.8>
  28b36a:	4b54      	ldr	r3, [pc, #336]	(28b4bc <_ZN11OptimTweaksC1Ev+0x3e0>)
  28b36c:	4954      	ldr	r1, [pc, #336]	(28b4c0 <_ZN11OptimTweaksC1Ev+0x3e4>)
  28b36e:	1c28      	adds	r0, r5, #0
  28b370:	58e2      	ldr	r2, [r4, r3]
  28b372:	1861      	adds	r1, r4, r1
  28b374:	f7ff fc60 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b378:	1c28      	adds	r0, r5, #0
  28b37a:	bc04      	pop	{r2}
  28b37c:	4690      	mov	r8, r2
  28b37e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  28b380:	000179bc 	.word	0x000179bc
  28b384:	003e8a8c 	.word	0x003e8a8c
  28b388:	fff43dcc 	.word	0xfff43dcc
  28b38c:	00002ef8 	.word	0x00002ef8
  28b390:	fff43da0 	.word	0xfff43da0
  28b394:	000012a0 	.word	0x000012a0
  28b398:	fff43da8 	.word	0xfff43da8
  28b39c:	00001718 	.word	0x00001718
  28b3a0:	fff43db4 	.word	0xfff43db4
  28b3a4:	00002128 	.word	0x00002128
  28b3a8:	fff43de0 	.word	0xfff43de0
  28b3ac:	0000237c 	.word	0x0000237c
  28b3b0:	fff43de8 	.word	0xfff43de8
  28b3b4:	00000968 	.word	0x00000968
  28b3b8:	fff43df4 	.word	0xfff43df4
  28b3bc:	00002b8c 	.word	0x00002b8c
  28b3c0:	fff43e00 	.word	0xfff43e00
  28b3c4:	000024a4 	.word	0x000024a4
  28b3c8:	fff43e14 	.word	0xfff43e14
  28b3cc:	00002d10 	.word	0x00002d10
  28b3d0:	fff43e30 	.word	0xfff43e30
  28b3d4:	00001dac 	.word	0x00001dac
  28b3d8:	fff43e3c 	.word	0xfff43e3c
  28b3dc:	0000233c 	.word	0x0000233c
  28b3e0:	fff43e48 	.word	0xfff43e48
  28b3e4:	000008ac 	.word	0x000008ac
  28b3e8:	fff43e5c 	.word	0xfff43e5c
  28b3ec:	00001d64 	.word	0x00001d64
  28b3f0:	fff43e6c 	.word	0xfff43e6c
  28b3f4:	00000580 	.word	0x00000580
  28b3f8:	fff43e80 	.word	0xfff43e80
  28b3fc:	00002fa4 	.word	0x00002fa4
  28b400:	fff43e94 	.word	0xfff43e94
  28b404:	fff43eac 	.word	0xfff43eac
  28b408:	00001960 	.word	0x00001960
  28b40c:	fff43ec8 	.word	0xfff43ec8
  28b410:	00001e90 	.word	0x00001e90
  28b414:	fff43ed4 	.word	0xfff43ed4
  28b418:	fff43ee8 	.word	0xfff43ee8
  28b41c:	0000366c 	.word	0x0000366c
  28b420:	fff43f00 	.word	0xfff43f00
  28b424:	000021ec 	.word	0x000021ec
  28b428:	fff43f0c 	.word	0xfff43f0c
  28b42c:	00003568 	.word	0x00003568
  28b430:	fff43f2c 	.word	0xfff43f2c
  28b434:	00001b68 	.word	0x00001b68
  28b438:	fff43f50 	.word	0xfff43f50
  28b43c:	00003364 	.word	0x00003364
  28b440:	fff43a34 	.word	0xfff43a34
  28b444:	fff44010 	.word	0xfff44010
  28b448:	00001d34 	.word	0x00001d34
  28b44c:	fff43f6c 	.word	0xfff43f6c
  28b450:	00000708 	.word	0x00000708
  28b454:	fff43f8c 	.word	0xfff43f8c
  28b458:	00000a90 	.word	0x00000a90
  28b45c:	fff43f98 	.word	0xfff43f98
  28b460:	000034ec 	.word	0x000034ec
  28b464:	fff43fa4 	.word	0xfff43fa4
  28b468:	00001cd4 	.word	0x00001cd4
  28b46c:	fff43fb8 	.word	0xfff43fb8
  28b470:	00001218 	.word	0x00001218
  28b474:	fff43fc4 	.word	0xfff43fc4
  28b478:	00002c60 	.word	0x00002c60
  28b47c:	fff43fd4 	.word	0xfff43fd4
  28b480:	0000179c 	.word	0x0000179c
  28b484:	fff43fe4 	.word	0xfff43fe4
  28b488:	000010bc 	.word	0x000010bc
  28b48c:	fff43ff4 	.word	0xfff43ff4
  28b490:	00002cc4 	.word	0x00002cc4
  28b494:	fff44004 	.word	0xfff44004
  28b498:	00001354 	.word	0x00001354
  28b49c:	fff44020 	.word	0xfff44020
  28b4a0:	fff4402c 	.word	0xfff4402c
  28b4a4:	fff4403c 	.word	0xfff4403c
  28b4a8:	0000220c 	.word	0x0000220c
  28b4ac:	fff44050 	.word	0xfff44050
  28b4b0:	fff4405c 	.word	0xfff4405c
  28b4b4:	00001468 	.word	0x00001468
  28b4b8:	fff44070 	.word	0xfff44070
  28b4bc:	00000748 	.word	0x00000748
  28b4c0:	fff4407c 	.word	0xfff4407c
