/* _ZN11Application16UpdateAfterMovieEv
 * Application::UpdateAfterMovie()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52148
 * Address: 0x0028dc29  Size: 0x2e0
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52148
 * Status: analysis listing
 */

0028dc28 <_ZN11Application16UpdateAfterMovieEv>:
  28dc28:	b5f0      	push	{r4, r5, r6, r7, lr}
  28dc2a:	465f      	mov	r7, fp
  28dc2c:	4656      	mov	r6, sl
  28dc2e:	464d      	mov	r5, r9
  28dc30:	4644      	mov	r4, r8
  28dc32:	b4f0      	push	{r4, r5, r6, r7}
  28dc34:	b089      	sub	sp, #36
  28dc36:	1c05      	adds	r5, r0, #0
  28dc38:	f7f7 f9b0 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  28dc3c:	4c9b      	ldr	r4, [pc, #620]	(28deac <_ZN11Application16UpdateAfterMovieEv+0x284>)
  28dc3e:	4e9c      	ldr	r6, [pc, #624]	(28deb0 <_ZN11Application16UpdateAfterMovieEv+0x288>)
  28dc40:	4680      	mov	r8, r0
  28dc42:	447c      	add	r4, pc
  28dc44:	59a7      	ldr	r7, [r4, r6]
  28dc46:	783b      	ldrb	r3, [r7, #0]
  28dc48:	2b00      	cmp	r3, #0
  28dc4a:	d000      	beq.n	28dc4e <_ZN11Application16UpdateAfterMovieEv+0x26>
  28dc4c:	e0f1      	b.n	28de32 <_ZN11Application16UpdateAfterMovieEv+0x20a>
  28dc4e:	4b99      	ldr	r3, [pc, #612]	(28deb4 <_ZN11Application16UpdateAfterMovieEv+0x28c>)
  28dc50:	58e7      	ldr	r7, [r4, r3]
  28dc52:	783b      	ldrb	r3, [r7, #0]
  28dc54:	2b00      	cmp	r3, #0
  28dc56:	d100      	bne.n	28dc5a <_ZN11Application16UpdateAfterMovieEv+0x32>
  28dc58:	e100      	b.n	28de5c <_ZN11Application16UpdateAfterMovieEv+0x234>
  28dc5a:	4b97      	ldr	r3, [pc, #604]	(28deb8 <_ZN11Application16UpdateAfterMovieEv+0x290>)
  28dc5c:	58e3      	ldr	r3, [r4, r3]
  28dc5e:	781b      	ldrb	r3, [r3, #0]
  28dc60:	2b00      	cmp	r3, #0
  28dc62:	d006      	beq.n	28dc72 <_ZN11Application16UpdateAfterMovieEv+0x4a>
  28dc64:	b009      	add	sp, #36
  28dc66:	bc3c      	pop	{r2, r3, r4, r5}
  28dc68:	4690      	mov	r8, r2
  28dc6a:	4699      	mov	r9, r3
  28dc6c:	46a2      	mov	sl, r4
  28dc6e:	46ab      	mov	fp, r5
  28dc70:	bdf0      	pop	{r4, r5, r6, r7, pc}
  28dc72:	f7f4 fbb3 	bl	2823dc <_Z10isinGLLivev>
  28dc76:	1e07      	subs	r7, r0, #0
  28dc78:	d000      	beq.n	28dc7c <_ZN11Application16UpdateAfterMovieEv+0x54>
  28dc7a:	e0f3      	b.n	28de64 <_ZN11Application16UpdateAfterMovieEv+0x23c>
  28dc7c:	4a8f      	ldr	r2, [pc, #572]	(28debc <_ZN11Application16UpdateAfterMovieEv+0x294>)
  28dc7e:	5cab      	ldrb	r3, [r5, r2]
  28dc80:	4692      	mov	sl, r2
  28dc82:	2b00      	cmp	r3, #0
  28dc84:	d000      	beq.n	28dc88 <_ZN11Application16UpdateAfterMovieEv+0x60>
  28dc86:	e0f4      	b.n	28de72 <_ZN11Application16UpdateAfterMovieEv+0x24a>
  28dc88:	f7f3 fc3a 	bl	281500 <_Z15UpdateMemValuesv>
  28dc8c:	4b8c      	ldr	r3, [pc, #560]	(28dec0 <_ZN11Application16UpdateAfterMovieEv+0x298>)
  28dc8e:	58e3      	ldr	r3, [r4, r3]
  28dc90:	6818      	ldr	r0, [r3, #0]
  28dc92:	2800      	cmp	r0, #0
  28dc94:	dd01      	ble.n	28dc9a <_ZN11Application16UpdateAfterMovieEv+0x72>
  28dc96:	f282 fcaf 	bl	5105f8 <_ZN3glf6Thread5SleepEj>
  28dc9a:	1c28      	adds	r0, r5, #0
  28dc9c:	f287 fafe 	bl	51529c <_ZN3glf3App6UpdateEv>
  28dca0:	4b88      	ldr	r3, [pc, #544]	(28dec4 <_ZN11Application16UpdateAfterMovieEv+0x29c>)
  28dca2:	58e8      	ldr	r0, [r5, r3]
  28dca4:	f216 f9fe 	bl	4a40a4 <_ZN6glitch7IDevice3runEv>
  28dca8:	1c28      	adds	r0, r5, #0
  28dcaa:	f7fa fcd3 	bl	288654 <_ZN11Application10UpdateKeysEv>
  28dcae:	4b86      	ldr	r3, [pc, #536]	(28dec8 <_ZN11Application16UpdateAfterMovieEv+0x2a0>)
  28dcb0:	58e3      	ldr	r3, [r4, r3]
  28dcb2:	681a      	ldr	r2, [r3, #0]
  28dcb4:	4b85      	ldr	r3, [pc, #532]	(28decc <_ZN11Application16UpdateAfterMovieEv+0x2a4>)
  28dcb6:	58e3      	ldr	r3, [r4, r3]
  28dcb8:	6819      	ldr	r1, [r3, #0]
  28dcba:	428a      	cmp	r2, r1
  28dcbc:	d004      	beq.n	28dcc8 <_ZN11Application16UpdateAfterMovieEv+0xa0>
  28dcbe:	4884      	ldr	r0, [pc, #528]	(28ded0 <_ZN11Application16UpdateAfterMovieEv+0x2a8>)
  28dcc0:	601a      	str	r2, [r3, #0]
  28dcc2:	1820      	adds	r0, r4, r0
  28dcc4:	f003 fa80 	bl	2911c8 <_ZN9GS3DStuff22loadPerformanceProfileEPKc>
  28dcc8:	4b7e      	ldr	r3, [pc, #504]	(28dec4 <_ZN11Application16UpdateAfterMovieEv+0x29c>)
  28dcca:	58eb      	ldr	r3, [r5, r3]
  28dccc:	6a1f      	ldr	r7, [r3, #32]
  28dcce:	683b      	ldr	r3, [r7, #0]
  28dcd0:	1c38      	adds	r0, r7, #0
  28dcd2:	68db      	ldr	r3, [r3, #12]
  28dcd4:	4798      	blx	r3
  28dcd6:	4a7f      	ldr	r2, [pc, #508]	(28ded4 <_ZN11Application16UpdateAfterMovieEv+0x2ac>)
  28dcd8:	4683      	mov	fp, r0
  28dcda:	18a3      	adds	r3, r4, r2
  28dcdc:	9202      	str	r2, [sp, #8]
  28dcde:	6c9a      	ldr	r2, [r3, #72]
  28dce0:	2a00      	cmp	r2, #0
  28dce2:	d100      	bne.n	28dce6 <_ZN11Application16UpdateAfterMovieEv+0xbe>
  28dce4:	6498      	str	r0, [r3, #72]
  28dce6:	4b7c      	ldr	r3, [pc, #496]	(28ded8 <_ZN11Application16UpdateAfterMovieEv+0x2b0>)
  28dce8:	465a      	mov	r2, fp
  28dcea:	58eb      	ldr	r3, [r5, r3]
  28dcec:	691b      	ldr	r3, [r3, #16]
  28dcee:	3b04      	subs	r3, #4
  28dcf0:	681b      	ldr	r3, [r3, #0]
  28dcf2:	9304      	str	r3, [sp, #16]
  28dcf4:	4b79      	ldr	r3, [pc, #484]	(28dedc <_ZN11Application16UpdateAfterMovieEv+0x2b4>)
  28dcf6:	58eb      	ldr	r3, [r5, r3]
  28dcf8:	1ad2      	subs	r2, r2, r3
  28dcfa:	4691      	mov	r9, r2
  28dcfc:	2a64      	cmp	r2, #100
  28dcfe:	dd01      	ble.n	28dd04 <_ZN11Application16UpdateAfterMovieEv+0xdc>
  28dd00:	2364      	movs	r3, #100
  28dd02:	4699      	mov	r9, r3
  28dd04:	4b76      	ldr	r3, [pc, #472]	(28dee0 <_ZN11Application16UpdateAfterMovieEv+0x2b8>)
  28dd06:	58e3      	ldr	r3, [r4, r3]
  28dd08:	6818      	ldr	r0, [r3, #0]
  28dd0a:	469a      	mov	sl, r3
  28dd0c:	3001      	adds	r0, #1
  28dd0e:	6018      	str	r0, [r3, #0]
  28dd10:	4b74      	ldr	r3, [pc, #464]	(28dee4 <_ZN11Application16UpdateAfterMovieEv+0x2bc>)
  28dd12:	58e3      	ldr	r3, [r4, r3]
  28dd14:	4698      	mov	r8, r3
  28dd16:	681b      	ldr	r3, [r3, #0]
  28dd18:	4642      	mov	r2, r8
  28dd1a:	444b      	add	r3, r9
  28dd1c:	9301      	str	r3, [sp, #4]
  28dd1e:	6013      	str	r3, [r2, #0]
  28dd20:	9a01      	ldr	r2, [sp, #4]
  28dd22:	23fa      	movs	r3, #250
  28dd24:	009b      	lsls	r3, r3, #2
  28dd26:	429a      	cmp	r2, r3
  28dd28:	dd31      	ble.n	28dd8e <_ZN11Application16UpdateAfterMovieEv+0x166>
  28dd2a:	f7f1 e832 	blx	27ed90 <_stack+0x1fed90>
  28dd2e:	9005      	str	r0, [sp, #20]
  28dd30:	9801      	ldr	r0, [sp, #4]
  28dd32:	f7f1 e82e 	blx	27ed90 <_stack+0x1fed90>
  28dd36:	4b6c      	ldr	r3, [pc, #432]	(28dee8 <_ZN11Application16UpdateAfterMovieEv+0x2c0>)
  28dd38:	9001      	str	r0, [sp, #4]
  28dd3a:	58e3      	ldr	r3, [r4, r3]
  28dd3c:	9303      	str	r3, [sp, #12]
  28dd3e:	4b6b      	ldr	r3, [pc, #428]	(28deec <_ZN11Application16UpdateAfterMovieEv+0x2c4>)
  28dd40:	58e3      	ldr	r3, [r4, r3]
  28dd42:	6818      	ldr	r0, [r3, #0]
  28dd44:	9306      	str	r3, [sp, #24]
  28dd46:	f7f1 e824 	blx	27ed90 <_stack+0x1fed90>
  28dd4a:	9905      	ldr	r1, [sp, #20]
  28dd4c:	f7f1 e9b2 	blx	27f0b4 <_stack+0x1ff0b4>
  28dd50:	9901      	ldr	r1, [sp, #4]
  28dd52:	f7f1 e9b0 	blx	27f0b4 <_stack+0x1ff0b4>
  28dd56:	9b03      	ldr	r3, [sp, #12]
  28dd58:	6018      	str	r0, [r3, #0]
  28dd5a:	4b65      	ldr	r3, [pc, #404]	(28def0 <_ZN11Application16UpdateAfterMovieEv+0x2c8>)
  28dd5c:	58e3      	ldr	r3, [r4, r3]
  28dd5e:	9307      	str	r3, [sp, #28]
  28dd60:	4b64      	ldr	r3, [pc, #400]	(28def4 <_ZN11Application16UpdateAfterMovieEv+0x2cc>)
  28dd62:	58e3      	ldr	r3, [r4, r3]
  28dd64:	6818      	ldr	r0, [r3, #0]
  28dd66:	9303      	str	r3, [sp, #12]
  28dd68:	f7f1 e812 	blx	27ed90 <_stack+0x1fed90>
  28dd6c:	9905      	ldr	r1, [sp, #20]
  28dd6e:	f7f1 e9a2 	blx	27f0b4 <_stack+0x1ff0b4>
  28dd72:	9901      	ldr	r1, [sp, #4]
  28dd74:	f7f1 e99e 	blx	27f0b4 <_stack+0x1ff0b4>
  28dd78:	9a07      	ldr	r2, [sp, #28]
  28dd7a:	2300      	movs	r3, #0
  28dd7c:	6010      	str	r0, [r2, #0]
  28dd7e:	9a06      	ldr	r2, [sp, #24]
  28dd80:	6013      	str	r3, [r2, #0]
  28dd82:	9a03      	ldr	r2, [sp, #12]
  28dd84:	6013      	str	r3, [r2, #0]
  28dd86:	4642      	mov	r2, r8
  28dd88:	6013      	str	r3, [r2, #0]
  28dd8a:	4652      	mov	r2, sl
  28dd8c:	6013      	str	r3, [r2, #0]
  28dd8e:	4649      	mov	r1, r9
  28dd90:	1c28      	adds	r0, r5, #0
  28dd92:	f7f7 fc51 	bl	285638 <_ZN11Application7_UpdateEi>
  28dd96:	4958      	ldr	r1, [pc, #352]	(28def8 <_ZN11Application16UpdateAfterMovieEv+0x2d0>)
  28dd98:	5863      	ldr	r3, [r4, r1]
  28dd9a:	681a      	ldr	r2, [r3, #0]
  28dd9c:	2a00      	cmp	r2, #0
  28dd9e:	d005      	beq.n	28ddac <_ZN11Application16UpdateAfterMovieEv+0x184>
  28dda0:	20fa      	movs	r0, #250
  28dda2:	444a      	add	r2, r9
  28dda4:	0100      	lsls	r0, r0, #4
  28dda6:	601a      	str	r2, [r3, #0]
  28dda8:	4282      	cmp	r2, r0
  28ddaa:	dc5f      	bgt.n	28de6c <_ZN11Application16UpdateAfterMovieEv+0x244>
  28ddac:	4b4a      	ldr	r3, [pc, #296]	(28ded8 <_ZN11Application16UpdateAfterMovieEv+0x2b0>)
  28ddae:	9a04      	ldr	r2, [sp, #16]
  28ddb0:	58eb      	ldr	r3, [r5, r3]
  28ddb2:	691b      	ldr	r3, [r3, #16]
  28ddb4:	3b04      	subs	r3, #4
  28ddb6:	681b      	ldr	r3, [r3, #0]
  28ddb8:	429a      	cmp	r2, r3
  28ddba:	d065      	beq.n	28de88 <_ZN11Application16UpdateAfterMovieEv+0x260>
  28ddbc:	4b47      	ldr	r3, [pc, #284]	(28dedc <_ZN11Application16UpdateAfterMovieEv+0x2b4>)
  28ddbe:	465a      	mov	r2, fp
  28ddc0:	1c38      	adds	r0, r7, #0
  28ddc2:	50ea      	str	r2, [r5, r3]
  28ddc4:	683b      	ldr	r3, [r7, #0]
  28ddc6:	68db      	ldr	r3, [r3, #12]
  28ddc8:	4798      	blx	r3
  28ddca:	465b      	mov	r3, fp
  28ddcc:	1ac0      	subs	r0, r0, r3
  28ddce:	f7f0 ed28 	blx	27e820 <_stack+0x1fe820>
  28ddd2:	9a02      	ldr	r2, [sp, #8]
  28ddd4:	18a5      	adds	r5, r4, r2
  28ddd6:	6ce9      	ldr	r1, [r5, #76]
  28ddd8:	f7f1 e900 	blx	27efdc <_stack+0x1fefdc>
  28dddc:	6d2b      	ldr	r3, [r5, #80]
  28ddde:	64e8      	str	r0, [r5, #76]
  28dde0:	4946      	ldr	r1, [pc, #280]	(28defc <_ZN11Application16UpdateAfterMovieEv+0x2d4>)
  28dde2:	3301      	adds	r3, #1
  28dde4:	652b      	str	r3, [r5, #80]
  28dde6:	1c07      	adds	r7, r0, #0
  28dde8:	4698      	mov	r8, r3
  28ddea:	f7f0 edc8 	blx	27e97c <_stack+0x1fe97c>
  28ddee:	2800      	cmp	r0, #0
  28ddf0:	d00c      	beq.n	28de0c <_ZN11Application16UpdateAfterMovieEv+0x1e4>
  28ddf2:	4640      	mov	r0, r8
  28ddf4:	f7f0 ed14 	blx	27e820 <_stack+0x1fe820>
  28ddf8:	1c01      	adds	r1, r0, #0
  28ddfa:	1c38      	adds	r0, r7, #0
  28ddfc:	f7f1 e95a 	blx	27f0b4 <_stack+0x1ff0b4>
  28de00:	2300      	movs	r3, #0
  28de02:	652b      	str	r3, [r5, #80]
  28de04:	64ab      	str	r3, [r5, #72]
  28de06:	2300      	movs	r3, #0
  28de08:	6568      	str	r0, [r5, #84]
  28de0a:	64eb      	str	r3, [r5, #76]
  28de0c:	59a3      	ldr	r3, [r4, r6]
  28de0e:	781b      	ldrb	r3, [r3, #0]
  28de10:	2b00      	cmp	r3, #0
  28de12:	d000      	beq.n	28de16 <_ZN11Application16UpdateAfterMovieEv+0x1ee>
  28de14:	e726      	b.n	28dc64 <_ZN11Application16UpdateAfterMovieEv+0x3c>
  28de16:	f7f4 fae1 	bl	2823dc <_Z10isinGLLivev>
  28de1a:	2800      	cmp	r0, #0
  28de1c:	d000      	beq.n	28de20 <_ZN11Application16UpdateAfterMovieEv+0x1f8>
  28de1e:	e721      	b.n	28dc64 <_ZN11Application16UpdateAfterMovieEv+0x3c>
  28de20:	4b37      	ldr	r3, [pc, #220]	(28df00 <_ZN11Application16UpdateAfterMovieEv+0x2d8>)
  28de22:	58e3      	ldr	r3, [r4, r3]
  28de24:	6818      	ldr	r0, [r3, #0]
  28de26:	3803      	subs	r0, #3
  28de28:	4243      	negs	r3, r0
  28de2a:	4158      	adcs	r0, r3
  28de2c:	f7f4 fae8 	bl	282400 <_Z20setPromptOrientationb>
  28de30:	e718      	b.n	28dc64 <_ZN11Application16UpdateAfterMovieEv+0x3c>
  28de32:	f7f4 fad9 	bl	2823e8 <_Z8paintIGPv>
  28de36:	2800      	cmp	r0, #0
  28de38:	d100      	bne.n	28de3c <_ZN11Application16UpdateAfterMovieEv+0x214>
  28de3a:	e713      	b.n	28dc64 <_ZN11Application16UpdateAfterMovieEv+0x3c>
  28de3c:	2300      	movs	r3, #0
  28de3e:	703b      	strb	r3, [r7, #0]
  28de40:	f7f4 fad4 	bl	2823ec <_Z10releaseIGPv>
  28de44:	4b1b      	ldr	r3, [pc, #108]	(28deb4 <_ZN11Application16UpdateAfterMovieEv+0x28c>)
  28de46:	58e3      	ldr	r3, [r4, r3]
  28de48:	7018      	strb	r0, [r3, #0]
  28de4a:	4640      	mov	r0, r8
  28de4c:	f0e1 fc6c 	bl	36f728 <_ZN12SoundManager15resumeAllSoundsEv>
  28de50:	4640      	mov	r0, r8
  28de52:	210d      	movs	r1, #13
  28de54:	2201      	movs	r2, #1
  28de56:	f0e0 fd7d 	bl	36e954 <_ZN12SoundManager15playLowFpsMusicEib>
  28de5a:	e703      	b.n	28dc64 <_ZN11Application16UpdateAfterMovieEv+0x3c>
  28de5c:	f7f4 fac6 	bl	2823ec <_Z10releaseIGPv>
  28de60:	7038      	strb	r0, [r7, #0]
  28de62:	e6fa      	b.n	28dc5a <_ZN11Application16UpdateAfterMovieEv+0x32>
  28de64:	4b15      	ldr	r3, [pc, #84]	(28debc <_ZN11Application16UpdateAfterMovieEv+0x294>)
  28de66:	2201      	movs	r2, #1
  28de68:	54ea      	strb	r2, [r5, r3]
  28de6a:	e6fb      	b.n	28dc64 <_ZN11Application16UpdateAfterMovieEv+0x3c>
  28de6c:	2200      	movs	r2, #0
  28de6e:	601a      	str	r2, [r3, #0]
  28de70:	e79c      	b.n	28ddac <_ZN11Application16UpdateAfterMovieEv+0x184>
  28de72:	4640      	mov	r0, r8
  28de74:	f0e1 fc58 	bl	36f728 <_ZN12SoundManager15resumeAllSoundsEv>
  28de78:	4640      	mov	r0, r8
  28de7a:	210d      	movs	r1, #13
  28de7c:	2201      	movs	r2, #1
  28de7e:	f0e0 fd69 	bl	36e954 <_ZN12SoundManager15playLowFpsMusicEib>
  28de82:	4653      	mov	r3, sl
  28de84:	54ef      	strb	r7, [r5, r3]
  28de86:	e6ff      	b.n	28dc88 <_ZN11Application16UpdateAfterMovieEv+0x60>
  28de88:	5863      	ldr	r3, [r4, r1]
  28de8a:	681b      	ldr	r3, [r3, #0]
  28de8c:	2b00      	cmp	r3, #0
  28de8e:	d008      	beq.n	28dea2 <_ZN11Application16UpdateAfterMovieEv+0x27a>
  28de90:	4b1c      	ldr	r3, [pc, #112]	(28df04 <_ZN11Application16UpdateAfterMovieEv+0x2dc>)
  28de92:	58e3      	ldr	r3, [r4, r3]
  28de94:	781b      	ldrb	r3, [r3, #0]
  28de96:	2b00      	cmp	r3, #0
  28de98:	d090      	beq.n	28ddbc <_ZN11Application16UpdateAfterMovieEv+0x194>
  28de9a:	2042      	movs	r0, #66
  28de9c:	f282 fbac 	bl	5105f8 <_ZN3glf6Thread5SleepEj>
  28dea0:	e78c      	b.n	28ddbc <_ZN11Application16UpdateAfterMovieEv+0x194>
  28dea2:	1c28      	adds	r0, r5, #0
  28dea4:	f7ff fba8 	bl	28d5f8 <_ZN11Application5_DrawEv>
  28dea8:	e7f2      	b.n	28de90 <_ZN11Application16UpdateAfterMovieEv+0x268>
  28deaa:	46c0      	nop			(mov r8, r8)
  28deac:	003e5f42 	.word	0x003e5f42
  28deb0:	00001af4 	.word	0x00001af4
  28deb4:	0000088c 	.word	0x0000088c
  28deb8:	000015e0 	.word	0x000015e0
  28debc:	000179e8 	.word	0x000179e8
  28dec0:	000024a4 	.word	0x000024a4
  28dec4:	000179bc 	.word	0x000179bc
  28dec8:	00000708 	.word	0x00000708
  28decc:	00001948 	.word	0x00001948
  28ded0:	fff443d0 	.word	0xfff443d0
  28ded4:	0000d7c8 	.word	0x0000d7c8
  28ded8:	000179dc 	.word	0x000179dc
  28dedc:	000179f4 	.word	0x000179f4
  28dee0:	00002dd0 	.word	0x00002dd0
  28dee4:	00002b38 	.word	0x00002b38
  28dee8:	00001074 	.word	0x00001074
  28deec:	00002954 	.word	0x00002954
  28def0:	00000c10 	.word	0x00000c10
  28def4:	00002408 	.word	0x00002408
  28def8:	00000ef4 	.word	0x00000ef4
  28defc:	44bb8000 	.word	0x44bb8000
  28df00:	00000984 	.word	0x00000984
  28df04:	000028f8 	.word	0x000028f8
