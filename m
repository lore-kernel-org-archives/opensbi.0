Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC34606A31A
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 06:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xvcKRRAM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DWLNsKJJTMWjkdVfGwg4z4RoY9PrsZscMaicBcm0qcE=; b=xvcKRRAMGtY3sPzv1mTh6GlL/N
	I7MkLNRDXZGfD6WtvWeeFu8+8f1Uum/Q4to2ErzekDGWQ+LwLEMY+4sVPXlSeSgiFUYj17hzdw5UL
	zkORuLrXJrsU8tmdBNpU9pzSKYGA2dHfUEpcjs+absxWlvO5JY9+598Xnspo6Iifqxd2dngCetjvb
	HCPGRrS+SaOsTJ5DvNAT/6ot8oKPStU7WKwKeye/NtlcEYpXFlEWFyhiIYrmTTtSDuU/C76AUnmOg
	wh/nU1LpQw/tB1RkB4fnoc1ZBPj9RY7jnri42rHPmNqybSTCTe8BU5Rt10sukJv83F3Z5ICTqudBR
	S0KUshSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG9f-0000000Ce5F-3rsY;
	Wed, 23 Dec 2026 06:48:55 +0000
Received: from mail-bjschn02on20713.outbound.protection.partner.outlook.cn ([2406:e500:4440:2::713] helo=CHN02-BJS-obe.outbound.protection.partner.outlook.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG9c-0000000Ce10-1h1B
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 06:48:54 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=SRi9Hve0R3xh72Idwve86L5lnFONY1zuKXtJ0a/F/vWjJoIwEe8sZQoN+eQTYXPzd1tPL5RHgU0LPCdUSZirceVS14iZt6pwlG6tDcvuV1evf7WbzwxQdaFgWrIjikHsw142DYhl8Atyk24EBPX24fF07LCVEkOyxPkceO7jJ1mURLWhGRP3794fWxPD3c6Qzb/KB8eFC5+o0gM0vmPr7q52Cn8KGeo65X1Pw7xjZ5MqEOoHL9x4d4iboRUVehCSOdca4pkfGZFIalp3NikNVSGh2PBGB3uYxofqkMOkoW+5n/qDkqUl9ITGMvUT0IT1VCCBTy8zNBxGt/h9En5S7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R9O874hSXxzalwVVOGZSzeYIui3iTm6yMRHIkUqEkiY=;
 b=N+Q1TGnMF/XKUokc5RXO0jdnuxYYrKUj4BgSFdoLKF5cJ6n1O7mZJYnRJ9e+Vs2PYSwuKlEf1hmpoG3gXy8qzqkWHfeyzzlXypPlVEKE8IiUmserSjlZ+8IyUvrcO2MLg5F7aqTusBDihk848RHym07Q5Vw2h/YWg5cTWO/R5jyTF3sgjU61p9vr5UsdXjEo5Bxxi9ZwGlwgBukAXyrj1c0yYd1vt5xUwLabQ9rfqfUgz8giY1Yr28443UAIjn5ZsYbQf1jqfYvZ3pkTb2JtzeFXOBGfAhQQElMoGjx8kf76Fod5jlX1HKDzHK6Rbur1Mj56SdzmCIbp/DiKVVQ2og==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0501.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:16::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.11; Wed, 23 Dec
 2026 06:48:28 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%6])
 with mapi id 15.21.0731.010; Wed, 23 Dec 2026 06:48:27 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org,
	Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 3/5] lib: sbi: Build the firmware features code only when it is enabled
Date: Wed, 23 Dec 2026 14:48:04 +0800
Message-ID: <20261223064806.2959081-4-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223064806.2959081-1-joshua.yeong@starfivetech.com>
References: <20261223064806.2959081-1-joshua.yeong@starfivetech.com>
X-ClientProxiedBy: NT0PR01CA0035.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:c::12) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0501:EE_
X-MS-Office365-Filtering-Correlation-Id: 13722734-e4dd-4748-d2c5-08df60c0bfaf
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|52116014|23010399003|1800799024|376014|56012099006|18002099003|22082099003|38350700014|261022105027099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: oM4I4BUOpKZeZjPIhPBiT5WqMBUYf6sflTR6+LNI3+iMIFTAQ82+mpv0By4dC8cijhDzhchSyisY531CKJ8AT8HLvms36CdPMTU3NKmKMUemYP5L9g+cZvoasW7AyQkqVLHPy6JKa7jFILWlrYj8r4g8Of49HJHlAiti1fjbEtNzw/UBfHXXIqKqzDTa+jx8HyZgxfK4xZiKM1WxFncXDSe0OJjtxkDP/3FG1kw1qYLdXcfaPD9ZPgC4MCUBvHXj9XHuQc6dYH4nIxumgm7YwStrwdP9qf5qjAazaZVFA23xoMf+Hrf9AAmUBt3Z1ROMglEd469+HlzjTYmd3eoWuu8ClMvDCVEqoK1dBpvAEen4siItEQU/Az3QZ4pWSzRKcQ24CHeWWD5JJ8F8QbmAnZGm+w6RbpsgFb8IqwiDQe41Azi7DVJyEUe3d8z8lRcq9nc9+OjN1GYW8SeDx2KNu/izPzUq2ptpNGE570FC3mlxUVt62hynq6XPnWc/6EXyOecPMAdIezAz3qpCQtJP4dQicD8sG3A+GS2pYCVjVbY/K5vtzdM70eBm4UDh6RCe
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(366016)(52116014)(23010399003)(1800799024)(376014)(56012099006)(18002099003)(22082099003)(38350700014)(261022105027099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?HuXUzc1xc7j7YYSaVSge8blhd7gybqSTaortGvQnjMvAsKTC/yorZLyPOITp?=
 =?us-ascii?Q?0T/hKnurwDiWE0jNOgyohcHgzb+SUt7+p/gn70Mpbp6YAIlxRWHg/FaVVV/h?=
 =?us-ascii?Q?E02FDCvAjaFaFHj2e80iViPD/IlajlR23MGsZxNpJkFGNThRPcbckrhtifwK?=
 =?us-ascii?Q?5E9xYfQEGZzkATi6KdPuJw67J7FhikuAInTgJ/LBkVmLOH4d5NIM4jBUBIe1?=
 =?us-ascii?Q?n4rsaDFwyFE0CYrZ3c/4sxucRQ9/0SEI/w3dohe/K3iA9qWvKjUggmusJsds?=
 =?us-ascii?Q?teZDJkPyAGpguFnGoITAO9xKfya17jI6gFaHSV4Tp1qnE/Bo2lZp1Tqe6Hqz?=
 =?us-ascii?Q?AaroD2ljvvSEQgUQ7ppfLlMwXUjU3RG30jZybilVLxEk178FndyqC4IzuBw/?=
 =?us-ascii?Q?sjZPkhTOY1zvazcYxDJveXfC/ZWXpRy4PVxMVZ/aJE8spHnqiMvR4hE+CiOK?=
 =?us-ascii?Q?fVE9au3pfa4K4vyGq21Q3+NrFaUbP8/Iq5hS6mbNfvUseqoK3o2TFkqkKxdW?=
 =?us-ascii?Q?fmkuilk1XtBpu8rWg6t0edpIZtwMoATcSGpcQtlKFibhyZxWEu1vRqRcHsPG?=
 =?us-ascii?Q?pLzuDPNvJFDWNRVpTTdbWNQjsfcM/qR4zXMePc7zESF5cwfDBB7jGOJKUf1a?=
 =?us-ascii?Q?kyIrlycQdaphZPiNKuAe/vKvf4CsmdBFkI46KavAMpyv+oivP3VundpW9Jwc?=
 =?us-ascii?Q?ulFups6e6mKgjozlOAmoViyXAY/oDRQJw9ZuU0p1H71PQ9ba0gY9rXYcwCcf?=
 =?us-ascii?Q?iKt59xnjTMQ3VSM19kaJmdBBJlXoFKDMvu2lOgpNukHM008INdk/yQcuKF+S?=
 =?us-ascii?Q?DevBTGZOAAbS5B7VMWtAg5j2bM18OxNZ2YsxBQVLT+iOfziZbJZzaX2/fCTS?=
 =?us-ascii?Q?AqWELkSyQ8GxcB2a55rOrZ4BgeXff+54f51vmsUnvg+tHbynBRDhQEdXru7c?=
 =?us-ascii?Q?5ssYSs4Or6FU6+GkGirExWklSgXF6Zr5ZtCCFjo7m+jqR8llR8Rmgt8gv2GL?=
 =?us-ascii?Q?qGDiPuBxKTrrFh63Jdop4ub8zjGWLPN5VneEx3r3tHkXNVh/0+XQOnpRF8C+?=
 =?us-ascii?Q?eDmaU9VuBoq3thYQgIW2L+SnWNCDPnrMP+TR1gTIe5GeVnH7wnywNB+gY/Ju?=
 =?us-ascii?Q?vjsY9uOPh4qlwVwHxlxBXGp7r/pdKaQ4Mn9yvF9mhMimAcNd+Lbi8NOdqkTS?=
 =?us-ascii?Q?4gz5bX10FemJjYGGnNKAwXK9ygFMi4/Anz/gTTQ033tZT6qo7RM7xVJ5YxhL?=
 =?us-ascii?Q?TsplhaxE9Itnn9hx50cJs164v1msDVRIlvp5oTeENJPd5dwfnuHp+WF5xe2S?=
 =?us-ascii?Q?LULuYeIK8nm4mBFlq8Gs+dwCShbBSH9pkOI+KnM1mkAqjGIUOtbZ2fNT27FJ?=
 =?us-ascii?Q?G/CFvMADONxh1MjEoYgebyJT1o7SACqIN4Fo6hWa+SebaPM8CRN2MJgMrUdv?=
 =?us-ascii?Q?qcbe6xU5ZNQyBPhdfLJUfZbRyGX7CXS23+96UzCh4cTdIv0C7g4wy687V1ah?=
 =?us-ascii?Q?m4xdNmQoleiFCtt58l2kFKoGaHDAxegmrcxqddMqIm7mzYdrU7xr7Z/ovYTD?=
 =?us-ascii?Q?RRqxw14EnXz8+8hUilArLGA4b1m9bGPyPstfZU1DNHWfoK+FanFaSaQq125r?=
 =?us-ascii?Q?xzwRS5vZ5gNqcJ/BaOD41GIdwZRVtaa/LZ4OrcRUQDIcS40Kvckeb+k7flHd?=
 =?us-ascii?Q?eaII/+eX97wEDZDs7Th4PfEMrNm06dXFmB06PMrG46ldZJWOuwy2SFcgLBmk?=
 =?us-ascii?Q?vB91YZqu06srKEPu+EJUHpd9o0N9030=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 13722734-e4dd-4748-d2c5-08df60c0bfaf
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 06:48:27.7803
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RHPyNn8awGmbH84PjxBjENTYz9LAySH9IDiRuXZzslU5kqgDOfnhmftFxOIX2GzFLoiXBZlMgkFBEWCezBJ90rOlOsSq7CSVcCIT120o9P4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0501
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_224853_251486_E0176C1C 
X-CRM114-Status: UNSURE (   9.90  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-BeenThere: opensbi@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <opensbi.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/opensbi/>
List-Post: <mailto:opensbi@lists.infradead.org>
List-Help: <mailto:opensbi-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/opensbi>,
 <mailto:opensbi-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "opensbi" <opensbi-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Without SBI_ECALL_FWFT no supervisor can read or set a feature, but the
firmware features code is still built in and allocates its state for
every HART. Build it only with the option, and give the boot code an
empty sbi_fwft_init() otherwise.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 include/sbi/sbi_fwft.h | 11 +++++++++++
 lib/sbi/objects.mk     |  2 +-
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/include/sbi/sbi_fwft.h b/include/sbi/sbi_fwft.h
index 2148820e..556472e3 100644
--- a/include/sbi/sbi_fwft.h
+++ b/include/sbi/sbi_fwft.h
@@ -14,10 +14,21 @@
 
 struct sbi_scratch;
 
+#ifdef CONFIG_SBI_ECALL_FWFT
+
 int sbi_fwft_set(enum sbi_fwft_feature_t feature, unsigned long value,
 		 unsigned long flags);
 int sbi_fwft_get(enum sbi_fwft_feature_t feature, unsigned long *out_val);
 
 int sbi_fwft_init(struct sbi_scratch *scratch, bool cold_boot);
 
+#else
+
+static inline int sbi_fwft_init(struct sbi_scratch *scratch, bool cold_boot)
+{
+	return 0;
+}
+
+#endif
+
 #endif
diff --git a/lib/sbi/objects.mk b/lib/sbi/objects.mk
index 0f2376de..de33ab33 100644
--- a/lib/sbi/objects.mk
+++ b/lib/sbi/objects.mk
@@ -73,7 +73,7 @@ libsbi-objs-y += sbi_domain.o
 libsbi-objs-y += sbi_double_trap.o
 libsbi-objs-y += sbi_emulate_csr.o
 libsbi-objs-y += sbi_fifo.o
-libsbi-objs-y += sbi_fwft.o
+libsbi-objs-$(CONFIG_SBI_ECALL_FWFT) += sbi_fwft.o
 libsbi-objs-y += sbi_hart.o
 libsbi-objs-y += sbi_hart_pmp.o
 libsbi-objs-y += sbi_hart_protection.o
-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
