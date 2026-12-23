Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 919D8606A31A
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 06:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ePUde6CF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Y14IUnqfjSZjK/0EhfvDdBWadfn9Ls0cfAGqgLNFMBw=; b=ePUde6CF97PUUCehs0TnOmmSSp
	cy82L29gDlnNI9d3MV5Z7iudwbAGiF3jY+eQiddgv92ej5ZylAFXx7A55gj2vxMSzi4wwNZT2s2kZ
	wTnHH5YJPfk9dXSunei+OEdkFtdlO/0r0aXOYDPQnIioD/ApmP1fRHtwTCCmSnozGI3ucXo94jxYb
	8nBmzSoeIl4sxLsglP2Vd5LTJlpZXto+b480M0hZc6RPHOf3XnWo//h+gbI5ik7GO74GYi/O8UmkD
	GjM2uUGmPY0e0OoD5K4AjZnrXiRynigV6Bs05h4gLixfeBVv37R+6eKWZFB4o+gvQ3m9OldvbKUmq
	j2L+sf5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG9i-0000000Ce8B-1XxO;
	Wed, 23 Dec 2026 06:48:58 +0000
Received: from mail-bjschn02on20719.outbound.protection.partner.outlook.cn ([2406:e500:4440:2::719] helo=CHN02-BJS-obe.outbound.protection.partner.outlook.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG9g-0000000Ce2p-0EcD
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 06:48:57 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=OIf14eP384+W1QVlSTRrpHeObLBaf4Qmz6xcMskfBTVnj5iSUXJxP6VFENU+CEUXs4A4s5nCwgnARObMPX2W4yBM+dTvH5cE3kcPSwQH6tgUnb9MTdy/+Xw0LEdzT0I/2MaFiHN76w0pPgBpPzoMvkBv9ZzKYnBltbaIcOEGcOuG8LLbN+VFgBIXgn0fjiT7Zs7+/xUYo4QkkSOo4h8M3iZV5oV15VkEMyJDLTMUX6MHDRcbTgHnHz6SAkByXKmdidxXwlnT1CXhwTiVHBg6xUE/W1GIMLp/4bC4nKmEEXspDn8800HnmsX6PWgpLh7UWXZmL0DC26L9PplUrB8wLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fl0D8rujBof4UYJopNn7qqNbC45s0es1iGT0P7geiM4=;
 b=bMsy5lnYvm6WT3jhyxbY9hxowBkDZ9vg6s68Il9T8CzNhXKk8XoKy/Nx30SaRi6YI1tIxK8EgW/KsBg2mD2yI++bB2fhCg+9B2J7Et5+YHmczQf48WwhwPO1Kq2v7lrXOGCWLrObLuZywsvkca5+u6+wv0M3yCPnHGFvWHAsWW7aFLKCIQwZ/pvh+xSzFqtycGDPeQZkjuqTiVgoRL0EI7wcZObpG4ZpIHaRmGuX2PVz5ZB8nlVX4FLnwlaotBdKIeeHfM1DL9QVx6FISuimdPQQzgoJ2o+0Iyp9eNPRcvaVNtv3JB3rU19PHLSNZmkxF4VaX1u1fXAFUP6keGVx1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0501.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:16::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.11; Wed, 23 Dec
 2026 06:48:30 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%6])
 with mapi id 15.21.0731.010; Wed, 23 Dec 2026 06:48:30 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org,
	Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 5/5] lib: sbi: Make the misaligned vector emulation optional
Date: Wed, 23 Dec 2026 14:48:06 +0800
Message-ID: <20261223064806.2959081-6-joshua.yeong@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: 89a40522-810e-4b48-8a19-08df60c0c0f9
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|52116014|23010399003|1800799024|376014|56012099006|18002099003|22082099003|38350700014|261022105027099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 1u0mgV+A7zMWyyv8mwnJzdURuclHQdVQw1/uSDXppmFx19GOf+Qttle37QrtEADeuK36tJbhBK5GidapUWQ2xecrOCaW3Kjc7yIndvN7iCvxmqNa6PLupcVcg0/EXD6/sqAWedP0YsSnS+v/hkSZGO6yvvEcVKyBdxOAqdj87OE+lKS1swFpxQ18I3v9/0cLt565vWiF1+m5RecIEUf5fgnezfsSadhJJ7ePoMUNu+nNQgtC+78KNWl72plSZb84qKBWrtKYSH5/z09TFUYqjsjG8NcI0t4J02EVOL9Z7xwmEyhI8viyTmNIrjxKuH4VKMZ6ZJo9da3pgFofr7rXzRM5ak6TzuQQo4/YS7TekrAYjkKJ0gJGQrG3zaxk1y3OTbxbefoIg7FcvDOy/xnGNbu3QZb6aY80Bd47+hajb8dqclzydFRa8dc1eNn3sNwBOf/1UmNsIabxnpAReFuc3a6L4WuvibED1L9wzP0PqyUOwS0eYIeOSZQ/7u+2aIgDHeXc9sogPtgeg4YQqwtkoUqSRvunU8xQ9Y1sruL8TtbAqsQ6faSoI5cPPAnE2CTC
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(366016)(52116014)(23010399003)(1800799024)(376014)(56012099006)(18002099003)(22082099003)(38350700014)(261022105027099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9Ib8zhRxDoe/I4G+HgSPv1UVeMEY0VQcNh2pKlxQ8/g5Hi/ZMV3PBN/4LelX?=
 =?us-ascii?Q?cXOv78wLKLbqBGvqHHEW10yuA+7uIQZjV9qLSIIIxksVlr8aa5z02bec5SBo?=
 =?us-ascii?Q?oi5LOUAZNa6zxIUJArivZOXOPxiKERMB422v5/kQp90gsgnqibLeWLjeRPId?=
 =?us-ascii?Q?/L+Z6h7lnwZXwFvGMhzU88LaQ9LRBqjjSV2gViEuwOPRpttLeNZS3yjUXjL0?=
 =?us-ascii?Q?dBeDWj3TyfbWttBQFI0YGyqcr+uBp5GWyU8kNrug4Tioihkwj1OVdWlRex5X?=
 =?us-ascii?Q?Utp0LcNAYbqgpokWjsiDVTaMygV7vOkBxrt9tMBRd8ZDAF5JsyfY6yu7kbtx?=
 =?us-ascii?Q?sylNvVZf9rVecIrMUTpl3PgAx6ruYK0BR5yqcZEXrzjDMtuYDb7Vx+C7PXUa?=
 =?us-ascii?Q?CfiQF0J3Q0CRlKoFFy7KtWORkazlSIfQnTP9VyT/LCXzSvRf1kxiYEO7FYYF?=
 =?us-ascii?Q?yG3XyWsxEsiIhVawa8p4SlSXo8C41pG46NkRcRQAfEMsFVUZxSSG0bcD1BHh?=
 =?us-ascii?Q?8HVNiOdSXRDnEqDCmYLA/g5uLbeo3BHHN/NS0CdhXxamqhx8ysnxzvZV0IR1?=
 =?us-ascii?Q?+wzin/UThyZh0IFJs8PcgkPgwBCfw4yZTrMoOEFFb9E0Igh5iOIzMlbPW831?=
 =?us-ascii?Q?kdgVeA/40ssyIUbQpZazCV42U/GWB2t+nPY/iI42M1eFlHnNf76kdNgOCZf+?=
 =?us-ascii?Q?/RzOGmG7I1VYRrZD6Q9S050Rw/ivAYVJ86722wCKPBy2/0mF/FCWhWuX22z/?=
 =?us-ascii?Q?/F1Hj1frnVi/F9m7di4KXPnhoj8Fwfpy3CpfolccII/LGM1ShmFnE1wokksc?=
 =?us-ascii?Q?M/a3G23MhD0mpNiSPQAuPx4BpNZ0D8854Br5+R3qlDoQgwrWH8nPGnAQCgJa?=
 =?us-ascii?Q?x3CMzuU4mN8q6Pr3VFiRxK0GCI4ziQawt60QqcwMRjOXrujNlCzlyla5iQKP?=
 =?us-ascii?Q?C86p3giHrsEbFuQBMiaxUV/PRBTKZddd3iTYe92os+9xaKq51gtyoddTb81s?=
 =?us-ascii?Q?bjFrQEwDaJxa/v6wcFyqqcHKALJ3GbLB+0/ShmrUFko9Jzh0WHXrINCrNeEO?=
 =?us-ascii?Q?fClP5BdfAHISakheBMKPJ0ZWnEiWGG9KnpWnq3uMc4wVM1YA75eEeVs8qwx3?=
 =?us-ascii?Q?V+dHMUzj7wne8eQ7JIC9A3bKQckA4B1hQn2BqB+/jHhi+Qevm+FPlIzYRbRM?=
 =?us-ascii?Q?dQcDh0FvWhqCpV+IgFaScYPI5ji7Hda8Jllha82tnIHmGv2zRyRha5LUkTDH?=
 =?us-ascii?Q?pS64yH8sBrewNOoxzSmv3lwEdvEAHZ9SJTTKVsSU+IC6Kp69a3E0gRum1CNZ?=
 =?us-ascii?Q?9zLNE3Y2QXbNbGM4CKayth/QZ4T/dAtnO+eEC+TBp4+//kvL44pqRvMJjqKX?=
 =?us-ascii?Q?tq6dd5kkSSeVq/BrxUjRvOyMduEw1y5DOFvHH+FfUjbAemeDdV3UEkBs27WK?=
 =?us-ascii?Q?CupZ0uturTkzN7WcSlyrBiRdkQDJioRMuZV7/K8GwrsLXNZRjDniTt4pinKf?=
 =?us-ascii?Q?MbHPmparGQWd9RqGJ4LkvmWxx8ZdMy13W9fiTeId/TS+9ufu9YluFsqt4qMH?=
 =?us-ascii?Q?1upVaTGlCeNhb/IpohnEhqmo7RU57ot/8UGkQavd+VCxI6aQkcwtjCDGnpP4?=
 =?us-ascii?Q?5BRBa4cKfc7ss0Tyxq0Ir0jKFkx19ns60EPGuxS29Bi4HHF8VqlGoaQ6rdSm?=
 =?us-ascii?Q?LwpGIwHE/BcdiIdF8UO58BWmOmVyhwG7cYYyyJTbuz2v8AV5OdCAkk31u3Zl?=
 =?us-ascii?Q?EdMMoqNteEB5YWNSXbbck+Ae+keeEOM=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 89a40522-810e-4b48-8a19-08df60c0c0f9
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 06:48:30.0242
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: u4LiTNZcmvGT/k0Gu//RmO+Ol57LZLmnoNoXkt8/ueLftvDtum/jB3VQwYsxwMDHz2Gc+3zaU6DhAQvQ3uVY1ZPcL1X9ih43XfXOukKxh0I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0501
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_224856_096386_F0F89155 
X-CRM114-Status: UNSURE (   9.64  )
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

The emulation of misaligned vector loads and stores is built in whenever
the compiler supports the V extension, also for platforms where no HART
has it. Add MISALIGNED_VECTOR_EMULATION, enabled by default. Without it
such a trap goes back to the mode it came from, as it already does when
the compiler has no vector support.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 lib/sbi/Kconfig           | 8 ++++++++
 lib/sbi/sbi_trap_v_ldst.c | 5 +++--
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/lib/sbi/Kconfig b/lib/sbi/Kconfig
index 24132eaa..003450fc 100644
--- a/lib/sbi/Kconfig
+++ b/lib/sbi/Kconfig
@@ -32,6 +32,14 @@ config ZKR_POLL_BUDGET
 	  This also limits the wait time on systems with an event-driven
 	  entropy source. A successful read doesn't consume a try.
 
+config MISALIGNED_VECTOR_EMULATION
+	bool "Emulation of misaligned vector loads and stores"
+	default y
+	help
+	  Emulate misaligned vector loads and stores of the lower privilege
+	  modes. Disable this to save space when no HART has the V extension;
+	  the trap then goes to the mode it came from.
+
 config SBI_ECALL_TIME
 	bool "Timer extension"
 	default y
diff --git a/lib/sbi/sbi_trap_v_ldst.c b/lib/sbi/sbi_trap_v_ldst.c
index c0e72803..1d4805ae 100644
--- a/lib/sbi/sbi_trap_v_ldst.c
+++ b/lib/sbi/sbi_trap_v_ldst.c
@@ -18,7 +18,8 @@
 #include <sbi/sbi_unpriv.h>
 #include <sbi/sbi_vector.h>
 
-#ifdef OPENSBI_CC_SUPPORT_VECTOR
+#if defined(OPENSBI_CC_SUPPORT_VECTOR) && \
+	defined(CONFIG_MISALIGNED_VECTOR_EMULATION)
 
 #define MASK_BUFFLEN 1024
 
@@ -394,4 +395,4 @@ int sbi_misaligned_v_st_emulator(ulong insn, struct sbi_trap_context *tcntx)
 	/* Unable to emulate, send trap to previous mode. */
 	return sbi_trap_redirect(&tcntx->regs, &tcntx->trap);
 }
-#endif /* OPENSBI_CC_SUPPORT_VECTOR */
+#endif /* OPENSBI_CC_SUPPORT_VECTOR && CONFIG_MISALIGNED_VECTOR_EMULATION */
-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
