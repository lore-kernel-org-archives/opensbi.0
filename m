Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2462A606A31A
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 06:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VFEe8X8I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ilnp6d0/ZOgox/jclAAPUaC2ovWmx471RoUGC02O3P8=; b=VFEe8X8ITHBC7XjZo+5QX9BttW
	tHBk+G7nz7Gaqc+houon7kOPPldn2JIW1a3VJqnFSzqV5TOa9XzFiPK8Bjk8b6zAeGJGO7BOkUZzk
	6eTaTImv2ufrxFlSgfH9ya1NNIOzxVTENs9SYbjTWcRNfnyInCVzTgGtV2dCvnhegBv2b4oTr2JBJ
	5b/RW9GGAVyei04qio85ky/Jw5MOoAVzKGxRmC/QQtdN6MpqvVPqc8xA2RYCjG5beD2fL8Gs/ntQs
	IPFqxTGPQEIJm2HCEi+laK5lWZFUGeL6zCv96rSPblfsqv7XqB7Ci6no2cvcXRk+VeFIAZK5qdHVD
	WsYuoemg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG9d-0000000Ce37-16xH;
	Wed, 23 Dec 2026 06:48:53 +0000
Received: from mail-bjschn02on20713.outbound.protection.partner.outlook.cn ([2406:e500:4440:2::713] helo=CHN02-BJS-obe.outbound.protection.partner.outlook.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG9T-0000000Ce10-01yH
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 06:48:49 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=e+4+efrIxBt7UVl8e0s05TUQVFBtv+VRQCzM9pyGEi+hQM55kbNFAG+3FFlyVhQWGNsrOOzf0A1baMZ/aAmIbPxTBop2ArV15LyW5zSJm/HJw70e8vwL/zzABD12zaIexzesG/eTJPzYqaA5gJaNZfa6hE0YXApF1xnZk5cBqRc3sdOUfcU8XRSH0eyXs5QZPlvUjaojPeVfys3SIqLAHiKVIjpLf7HvLZHmTUoX7f2zNxsx7x+z+vwUdC1A58GjKYdN8hz7NPbSQkOt0V65W26pj24eeij+EymZ2Gkf5UUgQN9sG/+DZDkzku2DTfFwvF5pNDadBLiWpyhAap0Qtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hDiiuOmBtxqqzrjY6CzHJBprXms8MQxD/dgfNd8DhN0=;
 b=WpQBLPBl9qYffGqDDIUuqnk7c6yUSkOGzqOHt8PTUeAle35mtYrd93r1llgAvoIVdKrCzT9a+b7KkZT3iuxSQQMaZ4sFou7/RwolDCO6jq4TrNEe/zen3FKu4/sdzPJKG3hSGbwco56o/bSYFkZqPixkTBHbwdeUkKMhczcYcFAMdcbwLoSZnutMFA7PEcXE2wvoBD1aal5f2hpRXzZHtJ7MoQEGhtNVC+6EBGSQn3pFXfE5Ii47kURb7N0rGXEXCczgxnGp6gaJ/Nox9jkf57j2BEUYUfK1jvoPlgV2pxs0qUQwMVfQK/8xobWyykX3k/suxK19GGT/Fos/vBt/Ng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0501.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:16::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.11; Wed, 23 Dec
 2026 06:48:27 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%6])
 with mapi id 15.21.0731.010; Wed, 23 Dec 2026 06:48:26 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org,
	Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 2/5] lib: sbi: Build the debug trigger code only when it is enabled
Date: Wed, 23 Dec 2026 14:48:03 +0800
Message-ID: <20261223064806.2959081-3-joshua.yeong@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: 71bd6212-e14e-462f-3115-08df60c0bf15
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|52116014|23010399003|1800799024|376014|56012099006|6133799003|18002099003|22082099003|38350700014|261021123027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 47I0qNk1L2Tayy2t7VMBPvUwHLUyIVt+si9zn7jIdB87i4TBuMTxu7UAD79RQugKIqjAXA5Xc25RYpQ3osW0a1hfvTyBj1XJ6erRZMGTCg2Js3Q92OQYJVhQek6AOxrjXTdVlWFrRgIvQMCRS/UpFAps5wggeRfyCC6O8NFkKkyN5zEgm+Rkh2UEehKLiXTi9czXvZDbS87vze6J/5rmKzALz+1deQewvlTbDuPuqJT8PwqUMnxg/9kOuM8rv30j530aM3Qstfzfqu9g7Qw+F0mN8kd3SiHYuKxkvOkD/dydQy0+y8K7aUlGE6zLzCUgWRSBpFw9ErRTqEmrPNAmn2kSINff+nhDPjUwHDwQLWrh0y7iK6cVi1Jjr+c6yuGBq5i16hdMs36pmvVlljUK4i1O9MxoX33g7nmmTbWK8mIIVK6mstw43K80JDLVBR7dTI8tbO5roxQnT2v0htEdWfjAlHLfpRANOc4I3/YilbmNKvXnvLAApp3MkWxpXCktlwCcpv5jqx93+VZO04sRpmYPGshgf4CimdW8dxDL03+YmltpgO+oc7Fnwl+zhD6g
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(366016)(52116014)(23010399003)(1800799024)(376014)(56012099006)(6133799003)(18002099003)(22082099003)(38350700014)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?75dRpuL00u+W3yro8J2XJ19K4gkpiB9dNign+is0Pcc622nMiKi9Wy0P9djc?=
 =?us-ascii?Q?K2TzAcgP5Ah+oRkY04z90LhCr+ImnetinnzsPjCU1SBTLsfAzjZQ6sLm/lVT?=
 =?us-ascii?Q?9k36Mf5ZjtQLgMtag0Qx5JTfyu9LpqrngQu6YRfOlaUNpabbl7amBmczJ2AW?=
 =?us-ascii?Q?Z/jv5cbqMH6CXnUplKoinZpj0RcklEBkW1E3HuCbOaXMBw+wSoPfRtjbBxZk?=
 =?us-ascii?Q?SfTSNGoy14PYUNv3QWOsOdqdpHRjptLY0V2VFWIn6hPuvCxMoteXfKHyvHHp?=
 =?us-ascii?Q?unTMxnsnVZmO4Q1c572El7HSbt2igcM9LIjc40PH0wRiTR8MUhcARL2NBDds?=
 =?us-ascii?Q?8gSrxo8rbApruF76Zc/+AJ0GpOVWfguyC77UTaFLnzbN531T2ls1uv+o0wfd?=
 =?us-ascii?Q?MLsyS6F4f+/0vCdl4Q/1m6hB0pLt+P8oQj7SH0RNynNhqLmR2vURdmTnfBUB?=
 =?us-ascii?Q?ClZZc0NPnvi3KOTbrUsIi1RBJS1tnov61D/Y+hKhn6bWWvKkAgBqCKA8dTKc?=
 =?us-ascii?Q?6HNAh/Qdxdeyy/R5AO2R5MJ2Cqkf9F6St/n1Z5iC79Z0fw7olMZN1i6+z7tV?=
 =?us-ascii?Q?l8yoMBcvmTa6opzt22IN0LX3AN+0xyGVPhcHiyEOxrnbsmtJz/Bhu/ZcWYmG?=
 =?us-ascii?Q?ijUAFo9IAH4Y7tNzrdBuuCuNAdExjNnAth1fTDhbCYt0QjaWE3wBTSMUzK/X?=
 =?us-ascii?Q?7q+xSl/uQM7rTJRYW3Q1oGsNFrFNvcwH3ReQK86Ab6b/YIzgnOVITdoJXicG?=
 =?us-ascii?Q?siAmthlW55JwG5UGWFjZYuc6ReQ35oKYWpRK59TyitQmYIBfSXKqJRz/dj3g?=
 =?us-ascii?Q?diThO23JpGu0/Xe4VWGQ74Fkt/brnl4Captk+qUyNqXbC6t5vF7cv8PI6fQ7?=
 =?us-ascii?Q?B6TeFqJiMtHwqeR1yPELsR9XH1Ms68SsVinQLE3RvwdNBSns988wO6v25MZJ?=
 =?us-ascii?Q?1Gr87p7aB8JMFECwPnfFJHR9g7o4UudrGfTlmlGFrDs3ZiS9FocnRHhG8Ebi?=
 =?us-ascii?Q?hKqGWLuu3+RRhv6VfriBFfmyRpye6rQunHPFn8VEnm/KZl7LuATzXBvoyq1S?=
 =?us-ascii?Q?/X25JXNBEoPwr8Il7damId6USMJ8Apog5rC3vJq62iJCvZITd1FbDBaXcKoa?=
 =?us-ascii?Q?kW9bSyA3X+hdWxmDxokCeQuMeZiIHu6ou4q5GmdhEb/UKe8YWaaaclGWnXog?=
 =?us-ascii?Q?1XmVNahhsqykGf4QAVndNhMTyLu+3fK5otaORr+05z6C4lqPRY6B9F4wOuPn?=
 =?us-ascii?Q?AB97SjIU2f8h1BmIOsGXBJML3ePJe9TmlnBbmWG6jRPeOQ58i404zQunkmww?=
 =?us-ascii?Q?kbJwzxxNAtBKnML5qSgh2uoBBN/+bNYID7VQnDaYm03RKsEt19bSrWfm+h/P?=
 =?us-ascii?Q?ITyxZksYGz49XOp157gsr7Uns6/TIGvn+08pvdGC9sn2861tVF3VoqnbW6qQ?=
 =?us-ascii?Q?MKXFaNWwLOyMPoX0u8N1pOqOnT4/kAPACwOFz22U2C4+K91N4MdneT3P7bhz?=
 =?us-ascii?Q?FP4XfASzT7qs/+zoin7gKQuiVJ420+h34dt+LDR1mDWEWYB6VlA4b+lVHeog?=
 =?us-ascii?Q?HOrjEPuOMbal8lmML5HOR0Ca6eExw0Y4xk75xix3nLxL8ckXOATdfS7sP2or?=
 =?us-ascii?Q?uZJuSzWsDjEZfzLToiKpkH2xZohX1K6eNaKsNiY0uNC7McmfJiklqJyw0sGr?=
 =?us-ascii?Q?27uaeb6Src39Uay2MRkSGc4FKBIaQEmHDhrbPsACiWzTXRyu6vqe8ZKmkklR?=
 =?us-ascii?Q?lnlFbm7I+zdUMo1VfMi9GcMYiSjj4Sw=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 71bd6212-e14e-462f-3115-08df60c0bf15
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 06:48:26.7582
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M8aCBPC7Cnnej5w/8NFcvrAtRaReq4seXwpeqypnBqu20b1onOe6Ct1Loe7twK9x/6r89M5MY5/6n3v4uZGYSAnm0O8jB0zts6DOGutn6UE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0501
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_224843_058595_EE2905AD 
X-CRM114-Status: UNSURE (   8.39  )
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

Without SBI_ECALL_DBTR no supervisor can install a trigger, but the debug
trigger code is still built in and probes the triggers of every HART.
Build it only with the option, and give its callers in the library empty
versions of the functions otherwise.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 include/sbi/sbi_dbtr.h | 16 ++++++++++++++++
 lib/sbi/objects.mk     |  2 +-
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/include/sbi/sbi_dbtr.h b/include/sbi/sbi_dbtr.h
index ab2038f2..019c6007 100644
--- a/include/sbi/sbi_dbtr.h
+++ b/include/sbi/sbi_dbtr.h
@@ -107,6 +107,8 @@ union sbi_dbtr_shmem_entry {
 
 #define SBI_DBTR_SHMEM_ALIGN_MASK	((__riscv_xlen / 8) - 1)
 
+#ifdef CONFIG_SBI_ECALL_DBTR
+
 /** Initialize debug triggers */
 int sbi_dbtr_init(struct sbi_scratch *scratch, bool coldboot);
 
@@ -132,4 +134,18 @@ int sbi_dbtr_disable_trig(unsigned long trig_idx_base,
 
 int sbi_dbtr_get_total_triggers(void);
 
+#else
+
+static inline int sbi_dbtr_init(struct sbi_scratch *scratch, bool coldboot)
+{
+	return 0;
+}
+
+static inline int sbi_dbtr_get_total_triggers(void)
+{
+	return 0;
+}
+
+#endif
+
 #endif
diff --git a/lib/sbi/objects.mk b/lib/sbi/objects.mk
index fcb03701..0f2376de 100644
--- a/lib/sbi/objects.mk
+++ b/lib/sbi/objects.mk
@@ -90,7 +90,7 @@ libsbi-objs-y += sbi_irqchip.o
 libsbi-objs-y += sbi_platform.o
 libsbi-objs-y += sbi_pmp.o
 libsbi-objs-y += sbi_pmu.o
-libsbi-objs-y += sbi_dbtr.o
+libsbi-objs-$(CONFIG_SBI_ECALL_DBTR) += sbi_dbtr.o
 libsbi-objs-y += sbi_mpxy.o
 libsbi-objs-y += sbi_scratch.o
 libsbi-objs-$(CONFIG_SBI_ECALL_SSE) += sbi_sse.o
-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
