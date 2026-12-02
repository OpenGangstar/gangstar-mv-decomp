/* _ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff
 * PhysicAttributes::GetRandomDestination(unsigned short, unsigned short&, glitch::core::vector3d<float> const&, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69494
 * Address: 0x002af845  Size: 0x2e0
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69494
 * Status: analysis listing
 */

002af844 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff>:
  2af844:	b5f0      	push	{r4, r5, r6, r7, lr}
  2af846:	465f      	mov	r7, fp
  2af848:	4656      	mov	r6, sl
  2af84a:	464d      	mov	r5, r9
  2af84c:	4644      	mov	r4, r8
  2af84e:	b4f0      	push	{r4, r5, r6, r7}
  2af850:	4cb0      	ldr	r4, [pc, #704]	(2afb14 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x2d0>)
  2af852:	b097      	sub	sp, #92
  2af854:	9d20      	ldr	r5, [sp, #128]
  2af856:	447c      	add	r4, pc
  2af858:	9406      	str	r4, [sp, #24]
  2af85a:	9e21      	ldr	r6, [sp, #132]
  2af85c:	9108      	str	r1, [sp, #32]
  2af85e:	920e      	str	r2, [sp, #56]
  2af860:	4698      	mov	r8, r3
  2af862:	900f      	str	r0, [sp, #60]
  2af864:	f7cf ecb0 	blx	27f1c8 <_stack+0x1ff1c8>
  2af868:	4aab      	ldr	r2, [pc, #684]	(2afb18 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x2d4>)
  2af86a:	9908      	ldr	r1, [sp, #32]
  2af86c:	58a3      	ldr	r3, [r4, r2]
  2af86e:	0049      	lsls	r1, r1, #1
  2af870:	920a      	str	r2, [sp, #40]
  2af872:	681b      	ldr	r3, [r3, #0]
  2af874:	9109      	str	r1, [sp, #36]
  2af876:	5a5b      	ldrh	r3, [r3, r1]
  2af878:	1c19      	adds	r1, r3, #0
  2af87a:	469b      	mov	fp, r3
  2af87c:	f7cf ea58 	blx	27ed30 <_stack+0x1fed30>
  2af880:	1c08      	adds	r0, r1, #0
  2af882:	2103      	movs	r1, #3
  2af884:	f7ce efba 	blx	27e7fc <_stack+0x1fe7fc>
  2af888:	1c29      	adds	r1, r5, #0
  2af88a:	1c04      	adds	r4, r0, #0
  2af88c:	1c28      	adds	r0, r5, #0
  2af88e:	f7cf ec7e 	blx	27f18c <_stack+0x1ff18c>
  2af892:	1c31      	adds	r1, r6, #0
  2af894:	9007      	str	r0, [sp, #28]
  2af896:	1c30      	adds	r0, r6, #0
  2af898:	f7cf ec78 	blx	27f18c <_stack+0x1ff18c>
  2af89c:	900d      	str	r0, [sp, #52]
  2af89e:	990d      	ldr	r1, [sp, #52]
  2af8a0:	9807      	ldr	r0, [sp, #28]
  2af8a2:	f7cf eb9c 	blx	27efdc <_stack+0x1fefdc>
  2af8a6:	21fc      	movs	r1, #252
  2af8a8:	0589      	lsls	r1, r1, #22
  2af8aa:	f7cf ec70 	blx	27f18c <_stack+0x1ff18c>
  2af8ae:	900b      	str	r0, [sp, #44]
  2af8b0:	2c01      	cmp	r4, #1
  2af8b2:	dc00      	bgt.n	2af8b6 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x72>
  2af8b4:	e095      	b.n	2af9e2 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x19e>
  2af8b6:	4b99      	ldr	r3, [pc, #612]	(2afb1c <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x2d8>)
  2af8b8:	2200      	movs	r2, #0
  2af8ba:	1e61      	subs	r1, r4, #1
  2af8bc:	910c      	str	r1, [sp, #48]
  2af8be:	9203      	str	r2, [sp, #12]
  2af8c0:	9204      	str	r2, [sp, #16]
  2af8c2:	9205      	str	r2, [sp, #20]
  2af8c4:	a913      	add	r1, sp, #76
  2af8c6:	4642      	mov	r2, r8
  2af8c8:	9302      	str	r3, [sp, #8]
  2af8ca:	4658      	mov	r0, fp
  2af8cc:	9200      	str	r2, [sp, #0]
  2af8ce:	1c0d      	adds	r5, r1, #0
  2af8d0:	e064      	b.n	2af99c <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x158>
  2af8d2:	2100      	movs	r1, #0
  2af8d4:	9101      	str	r1, [sp, #4]
  2af8d6:	2400      	movs	r4, #0
  2af8d8:	1c28      	adds	r0, r5, #0
  2af8da:	9908      	ldr	r1, [sp, #32]
  2af8dc:	9a01      	ldr	r2, [sp, #4]
  2af8de:	f7ff fb49 	bl	2aef74 <_ZN16PhysicAttributes12GetTriCenterEtt>
  2af8e2:	682a      	ldr	r2, [r5, #0]
  2af8e4:	9b00      	ldr	r3, [sp, #0]
  2af8e6:	686e      	ldr	r6, [r5, #4]
  2af8e8:	1c10      	adds	r0, r2, #0
  2af8ea:	6819      	ldr	r1, [r3, #0]
  2af8ec:	4690      	mov	r8, r2
  2af8ee:	f7ce efda 	blx	27e8a4 <_stack+0x1fe8a4>
  2af8f2:	9a00      	ldr	r2, [sp, #0]
  2af8f4:	4682      	mov	sl, r0
  2af8f6:	1c30      	adds	r0, r6, #0
  2af8f8:	6851      	ldr	r1, [r2, #4]
  2af8fa:	f7ce efd4 	blx	27e8a4 <_stack+0x1fe8a4>
  2af8fe:	68af      	ldr	r7, [r5, #8]
  2af900:	9b00      	ldr	r3, [sp, #0]
  2af902:	4681      	mov	r9, r0
  2af904:	1c38      	adds	r0, r7, #0
  2af906:	6899      	ldr	r1, [r3, #8]
  2af908:	f7ce efcc 	blx	27e8a4 <_stack+0x1fe8a4>
  2af90c:	4651      	mov	r1, sl
  2af90e:	4683      	mov	fp, r0
  2af910:	4650      	mov	r0, sl
  2af912:	f7cf ec3c 	blx	27f18c <_stack+0x1ff18c>
  2af916:	4649      	mov	r1, r9
  2af918:	4682      	mov	sl, r0
  2af91a:	4648      	mov	r0, r9
  2af91c:	f7cf ec36 	blx	27f18c <_stack+0x1ff18c>
  2af920:	1c01      	adds	r1, r0, #0
  2af922:	4650      	mov	r0, sl
  2af924:	f7cf eb5a 	blx	27efdc <_stack+0x1fefdc>
  2af928:	4659      	mov	r1, fp
  2af92a:	4682      	mov	sl, r0
  2af92c:	4658      	mov	r0, fp
  2af92e:	f7cf ec2e 	blx	27f18c <_stack+0x1ff18c>
  2af932:	1c01      	adds	r1, r0, #0
  2af934:	4650      	mov	r0, sl
  2af936:	f7cf eb52 	blx	27efdc <_stack+0x1fefdc>
  2af93a:	4682      	mov	sl, r0
  2af93c:	4651      	mov	r1, sl
  2af93e:	9807      	ldr	r0, [sp, #28]
  2af940:	f7cf ea44 	blx	27edcc <_stack+0x1fedcc>
  2af944:	2800      	cmp	r0, #0
  2af946:	d006      	beq.n	2af956 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x112>
  2af948:	980d      	ldr	r0, [sp, #52]
  2af94a:	4651      	mov	r1, sl
  2af94c:	f7cf e816 	blx	27e97c <_stack+0x1fe97c>
  2af950:	2800      	cmp	r0, #0
  2af952:	d000      	beq.n	2af956 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x112>
  2af954:	e0c4      	b.n	2afae0 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x29c>
  2af956:	4650      	mov	r0, sl
  2af958:	990b      	ldr	r1, [sp, #44]
  2af95a:	f7ce efa4 	blx	27e8a4 <_stack+0x1fe8a4>
  2af95e:	4b70      	ldr	r3, [pc, #448]	(2afb20 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x2dc>)
  2af960:	4003      	ands	r3, r0
  2af962:	1c19      	adds	r1, r3, #0
  2af964:	9802      	ldr	r0, [sp, #8]
  2af966:	469a      	mov	sl, r3
  2af968:	f7ce ef66 	blx	27e838 <_stack+0x1fe838>
  2af96c:	2800      	cmp	r0, #0
  2af96e:	d122      	bne.n	2af9b6 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x172>
  2af970:	9a02      	ldr	r2, [sp, #8]
  2af972:	9903      	ldr	r1, [sp, #12]
  2af974:	3401      	adds	r4, #1
  2af976:	4692      	mov	sl, r2
  2af978:	9a0c      	ldr	r2, [sp, #48]
  2af97a:	4688      	mov	r8, r1
  2af97c:	9e04      	ldr	r6, [sp, #16]
  2af97e:	9f05      	ldr	r7, [sp, #20]
  2af980:	4294      	cmp	r4, r2
  2af982:	d021      	beq.n	2af9c8 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x184>
  2af984:	9906      	ldr	r1, [sp, #24]
  2af986:	9a0a      	ldr	r2, [sp, #40]
  2af988:	588b      	ldr	r3, [r1, r2]
  2af98a:	9909      	ldr	r1, [sp, #36]
  2af98c:	4652      	mov	r2, sl
  2af98e:	681b      	ldr	r3, [r3, #0]
  2af990:	5a58      	ldrh	r0, [r3, r1]
  2af992:	4643      	mov	r3, r8
  2af994:	9303      	str	r3, [sp, #12]
  2af996:	9604      	str	r6, [sp, #16]
  2af998:	9705      	str	r7, [sp, #20]
  2af99a:	9202      	str	r2, [sp, #8]
  2af99c:	2103      	movs	r1, #3
  2af99e:	f7cf eb60 	blx	27f060 <_stack+0x1ff060>
  2af9a2:	0400      	lsls	r0, r0, #16
  2af9a4:	0c00      	lsrs	r0, r0, #16
  2af9a6:	42a0      	cmp	r0, r4
  2af9a8:	dd93      	ble.n	2af8d2 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x8e>
  2af9aa:	0063      	lsls	r3, r4, #1
  2af9ac:	191b      	adds	r3, r3, r4
  2af9ae:	041b      	lsls	r3, r3, #16
  2af9b0:	0c1b      	lsrs	r3, r3, #16
  2af9b2:	9301      	str	r3, [sp, #4]
  2af9b4:	e790      	b.n	2af8d8 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x94>
  2af9b6:	466b      	mov	r3, sp
  2af9b8:	1d19      	adds	r1, r3, #4
  2af9ba:	8809      	ldrh	r1, [r1, #0]
  2af9bc:	9b0e      	ldr	r3, [sp, #56]
  2af9be:	3401      	adds	r4, #1
  2af9c0:	8019      	strh	r1, [r3, #0]
  2af9c2:	9a0c      	ldr	r2, [sp, #48]
  2af9c4:	4294      	cmp	r4, r2
  2af9c6:	d1dd      	bne.n	2af984 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x140>
  2af9c8:	4645      	mov	r5, r8
  2af9ca:	9b0f      	ldr	r3, [sp, #60]
  2af9cc:	601d      	str	r5, [r3, #0]
  2af9ce:	605e      	str	r6, [r3, #4]
  2af9d0:	609f      	str	r7, [r3, #8]
  2af9d2:	980f      	ldr	r0, [sp, #60]
  2af9d4:	b017      	add	sp, #92
  2af9d6:	bc3c      	pop	{r2, r3, r4, r5}
  2af9d8:	4690      	mov	r8, r2
  2af9da:	4699      	mov	r9, r3
  2af9dc:	46a2      	mov	sl, r4
  2af9de:	46ab      	mov	fp, r5
  2af9e0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2af9e2:	465b      	mov	r3, fp
  2af9e4:	2b02      	cmp	r3, #2
  2af9e6:	d800      	bhi.n	2af9ea <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x1a6>
  2af9e8:	e08f      	b.n	2afb0a <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x2c6>
  2af9ea:	494c      	ldr	r1, [pc, #304]	(2afb1c <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x2d8>)
  2af9ec:	2400      	movs	r4, #0
  2af9ee:	2300      	movs	r3, #0
  2af9f0:	4642      	mov	r2, r8
  2af9f2:	9403      	str	r4, [sp, #12]
  2af9f4:	9404      	str	r4, [sp, #16]
  2af9f6:	9405      	str	r4, [sp, #20]
  2af9f8:	9301      	str	r3, [sp, #4]
  2af9fa:	9102      	str	r1, [sp, #8]
  2af9fc:	ac10      	add	r4, sp, #64
  2af9fe:	1c1d      	adds	r5, r3, #0
  2afa00:	9200      	str	r2, [sp, #0]
  2afa02:	e01f      	b.n	2afa44 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x200>
  2afa04:	9b03      	ldr	r3, [sp, #12]
  2afa06:	9902      	ldr	r1, [sp, #8]
  2afa08:	9e04      	ldr	r6, [sp, #16]
  2afa0a:	9f05      	ldr	r7, [sp, #20]
  2afa0c:	4698      	mov	r8, r3
  2afa0e:	468a      	mov	sl, r1
  2afa10:	9b01      	ldr	r3, [sp, #4]
  2afa12:	9a0a      	ldr	r2, [sp, #40]
  2afa14:	9906      	ldr	r1, [sp, #24]
  2afa16:	3301      	adds	r3, #1
  2afa18:	9301      	str	r3, [sp, #4]
  2afa1a:	588b      	ldr	r3, [r1, r2]
  2afa1c:	9909      	ldr	r1, [sp, #36]
  2afa1e:	3503      	adds	r5, #3
  2afa20:	681b      	ldr	r3, [r3, #0]
  2afa22:	042d      	lsls	r5, r5, #16
  2afa24:	0c2d      	lsrs	r5, r5, #16
  2afa26:	5a58      	ldrh	r0, [r3, r1]
  2afa28:	2103      	movs	r1, #3
  2afa2a:	f7cf eb1a 	blx	27f060 <_stack+0x1ff060>
  2afa2e:	9a01      	ldr	r2, [sp, #4]
  2afa30:	0400      	lsls	r0, r0, #16
  2afa32:	0c00      	lsrs	r0, r0, #16
  2afa34:	4290      	cmp	r0, r2
  2afa36:	ddc7      	ble.n	2af9c8 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x184>
  2afa38:	4643      	mov	r3, r8
  2afa3a:	4652      	mov	r2, sl
  2afa3c:	9303      	str	r3, [sp, #12]
  2afa3e:	9604      	str	r6, [sp, #16]
  2afa40:	9705      	str	r7, [sp, #20]
  2afa42:	9202      	str	r2, [sp, #8]
  2afa44:	1c20      	adds	r0, r4, #0
  2afa46:	9908      	ldr	r1, [sp, #32]
  2afa48:	1c2a      	adds	r2, r5, #0
  2afa4a:	f7ff fa93 	bl	2aef74 <_ZN16PhysicAttributes12GetTriCenterEtt>
  2afa4e:	9a00      	ldr	r2, [sp, #0]
  2afa50:	6821      	ldr	r1, [r4, #0]
  2afa52:	6866      	ldr	r6, [r4, #4]
  2afa54:	68a7      	ldr	r7, [r4, #8]
  2afa56:	1c08      	adds	r0, r1, #0
  2afa58:	4688      	mov	r8, r1
  2afa5a:	6811      	ldr	r1, [r2, #0]
  2afa5c:	f7ce ef22 	blx	27e8a4 <_stack+0x1fe8a4>
  2afa60:	9b00      	ldr	r3, [sp, #0]
  2afa62:	4682      	mov	sl, r0
  2afa64:	1c30      	adds	r0, r6, #0
  2afa66:	6859      	ldr	r1, [r3, #4]
  2afa68:	f7ce ef1c 	blx	27e8a4 <_stack+0x1fe8a4>
  2afa6c:	9a00      	ldr	r2, [sp, #0]
  2afa6e:	4681      	mov	r9, r0
  2afa70:	1c38      	adds	r0, r7, #0
  2afa72:	6891      	ldr	r1, [r2, #8]
  2afa74:	f7ce ef16 	blx	27e8a4 <_stack+0x1fe8a4>
  2afa78:	4651      	mov	r1, sl
  2afa7a:	4683      	mov	fp, r0
  2afa7c:	4650      	mov	r0, sl
  2afa7e:	f7cf eb86 	blx	27f18c <_stack+0x1ff18c>
  2afa82:	4649      	mov	r1, r9
  2afa84:	4682      	mov	sl, r0
  2afa86:	4648      	mov	r0, r9
  2afa88:	f7cf eb80 	blx	27f18c <_stack+0x1ff18c>
  2afa8c:	1c01      	adds	r1, r0, #0
  2afa8e:	4650      	mov	r0, sl
  2afa90:	f7cf eaa4 	blx	27efdc <_stack+0x1fefdc>
  2afa94:	4659      	mov	r1, fp
  2afa96:	4682      	mov	sl, r0
  2afa98:	4658      	mov	r0, fp
  2afa9a:	f7cf eb78 	blx	27f18c <_stack+0x1ff18c>
  2afa9e:	1c01      	adds	r1, r0, #0
  2afaa0:	4650      	mov	r0, sl
  2afaa2:	f7cf ea9c 	blx	27efdc <_stack+0x1fefdc>
  2afaa6:	4682      	mov	sl, r0
  2afaa8:	4651      	mov	r1, sl
  2afaaa:	9807      	ldr	r0, [sp, #28]
  2afaac:	f7cf e98e 	blx	27edcc <_stack+0x1fedcc>
  2afab0:	2800      	cmp	r0, #0
  2afab2:	d005      	beq.n	2afac0 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x27c>
  2afab4:	980d      	ldr	r0, [sp, #52]
  2afab6:	4651      	mov	r1, sl
  2afab8:	f7ce ef60 	blx	27e97c <_stack+0x1fe97c>
  2afabc:	2800      	cmp	r0, #0
  2afabe:	d11a      	bne.n	2afaf6 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x2b2>
  2afac0:	4650      	mov	r0, sl
  2afac2:	990b      	ldr	r1, [sp, #44]
  2afac4:	f7ce eeee 	blx	27e8a4 <_stack+0x1fe8a4>
  2afac8:	4a15      	ldr	r2, [pc, #84]	(2afb20 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x2dc>)
  2afaca:	4002      	ands	r2, r0
  2afacc:	1c11      	adds	r1, r2, #0
  2aface:	9802      	ldr	r0, [sp, #8]
  2afad0:	4692      	mov	sl, r2
  2afad2:	f7ce eeb2 	blx	27e838 <_stack+0x1fe838>
  2afad6:	2800      	cmp	r0, #0
  2afad8:	d094      	beq.n	2afa04 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x1c0>
  2afada:	9a0e      	ldr	r2, [sp, #56]
  2afadc:	8015      	strh	r5, [r2, #0]
  2afade:	e797      	b.n	2afa10 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x1cc>
  2afae0:	466c      	mov	r4, sp
  2afae2:	1d21      	adds	r1, r4, #4
  2afae4:	8809      	ldrh	r1, [r1, #0]
  2afae6:	9c0e      	ldr	r4, [sp, #56]
  2afae8:	4645      	mov	r5, r8
  2afaea:	8021      	strh	r1, [r4, #0]
  2afaec:	9a0f      	ldr	r2, [sp, #60]
  2afaee:	6015      	str	r5, [r2, #0]
  2afaf0:	6056      	str	r6, [r2, #4]
  2afaf2:	6097      	str	r7, [r2, #8]
  2afaf4:	e76d      	b.n	2af9d2 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x18e>
  2afaf6:	9b0e      	ldr	r3, [sp, #56]
  2afaf8:	46a9      	mov	r9, r5
  2afafa:	464c      	mov	r4, r9
  2afafc:	801c      	strh	r4, [r3, #0]
  2afafe:	990f      	ldr	r1, [sp, #60]
  2afb00:	4645      	mov	r5, r8
  2afb02:	600d      	str	r5, [r1, #0]
  2afb04:	604e      	str	r6, [r1, #4]
  2afb06:	608f      	str	r7, [r1, #8]
  2afb08:	e763      	b.n	2af9d2 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x18e>
  2afb0a:	2500      	movs	r5, #0
  2afb0c:	1c2e      	adds	r6, r5, #0
  2afb0e:	1c2f      	adds	r7, r5, #0
  2afb10:	e75b      	b.n	2af9ca <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff+0x186>
  2afb12:	46c0      	nop			(mov r8, r8)
  2afb14:	003c432e 	.word	0x003c432e
  2afb18:	00001d8c 	.word	0x00001d8c
  2afb1c:	4e6e6b28 	.word	0x4e6e6b28
  2afb20:	7fffffff 	.word	0x7fffffff
