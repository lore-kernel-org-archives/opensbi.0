Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510EA606A31A
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 06:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b4daKoqK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/imQxzM/WVklmpZcV/8P+k0XFFZXV2xY+uk4GAVU678=; b=b4daKoqKPLk4DHi1rVfYcrmNqp
	9mHcriooclMG8Db7S5eTHUqjuecy/K9nmtp5MEj6nWXXididyzezptYhW+0Nhoxdrs8nmDqE6/rHn
	K8XvRu5+9/j1vO9qqtzWl7D3UvlNBdvDW2oWKBDO6FthO7ce5rHdyz0yAIQMrV8mRO4GbQdb4PlAK
	7G0g9Kjri6+2CV+qqgiphr1lWQv97kPUnusS96r73GokNPV5+lMSCHzIflVSnsffypwFdGey/pecV
	oc/sl5l4pb9fc5oUSLX5nPl28ViY/eSsdr6kFm3X76l4C6ylX2e6JmUeP6q5vA1r/1HjxnBD77RqT
	EYZUmIRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG9h-0000000Ce6C-02pc;
	Wed, 23 Dec 2026 06:48:57 +0000
Received: from mail-bjschn02on20719.outbound.protection.partner.outlook.cn ([2406:e500:4440:2::719] helo=CHN02-BJS-obe.outbound.protection.partner.outlook.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG9c-0000000Ce2p-2aFX
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 06:48:55 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=ecqPdjyJ+e1yX5JegRbT/7OVTW/WLpN9+2yxnXPHwRR/ooiPR9V96JMy3rlTHi8BtlJjcvFegyQWkcbf/cNPV9fUlilLZ4ZJHpHWHHnrxO3uvWJhECsouznkJwMGVkGM3bPf2IhRY4Lml/nTiOBEs/yT47g7Q5BkOqSIknItMLgKstjnbrZWL4Y4CDS/EK1jRUfmlp1ZCfNshuNGY3zq0omauiHSZaWiqp4lpnNDeYuQGWBAr2ehQl2xasOohBW6QGmh9hntwc9+2StP2l8Wabx4KRR8D0B2fmc/qxSBMMwtPSQn/xv4f445wKWmJMG7i6ltJk3q16PhZtZwIzH84g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iyqnw9BSXs10VR/PvOQFQkOTMvW14GUjPv3le9556Y0=;
 b=YIpBGt21eoBtqqzVjfGkeucyWm225PqXwLEjNAVBCK8sFiBvTzWQGCfxolc7DjYWluqDnSsH+v07y8sCTG1fT4YIxp8Tnapc2TB60WFAzWoV/cd5dsKBjHR9Yty6FdyzhJWE297f2fi05UhuOXH9iO4og1522o2hYMOe4fcuUkokns03gjmQ+Vx4XfXvh+R24KVUPFwEpJk/kuFrTAatk7PkTlXXTPbk8XnjodnLYsJZ1EnuBD1MH5a2Tq9+vez6XrAN4MBwE+601I3IQRgcWY//CDsgJMo6wcKq52jNKt0jXswaCoj9FmY/EoNd4psgUmj85rIkNQSkdgBChYHAaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0501.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:16::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.11; Wed, 23 Dec
 2026 06:48:25 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%6])
 with mapi id 15.21.0731.010; Wed, 23 Dec 2026 06:48:25 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org,
	Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 1/5] lib: sbi: Build the SSE code only when it is enabled
Date: Wed, 23 Dec 2026 14:48:02 +0800
Message-ID: <20261223064806.2959081-2-joshua.yeong@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: 4b98fdff-37c7-4fde-ce3f-08df60c0be43
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|52116014|23010399003|1800799024|376014|56012099006|6133799003|18002099003|22082099003|38350700014|261021123027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 9JkET19RzroDaRaGegQsZ2RpLLBCx+nA/uPuWasmkINBS3uVt4fgGEtDMqYf+fF9sMmvxvUdXDsRbz1SH5MprQSj7FAD9jPgP4KtHGvKFES0TWP4kFw+JyHIPigdbPFE6W2z9/wERmT0u5eB097SSY+gwtRddczHiD2gy/+DPDmLzfVELCukR8eu143tp3UKJm0HFGrlrs3ldBxW2iLnHmCfx4B5m48USUDsJ2qAoyXDtJGigK77QlUeHNMql6JLSkIn1hknIs+te0VIJLfnUhr/JaZyeG5IS6VxEYFTLJNb2z4xk6TtQn+LVMPjeN8AyKZjJREmCa+2RQSr/Sfimi3+Pss1DpKFnnS97JLfTWtD/RKhAMDJVZJjeQ1MDY4VvpR/hoUm/3Hwmqj4qf0Es8obB+mjNyYhZ1blUjEpYXUXTUqdlBYNxJSWyKXnOrAxl7y1rIUXiKSH6gwkOQCL9yhIme73KcJJl0vDd2hESG2mCoKkl2F7tU0XVc5SVwGyhprhrsSOHngYP8A7ZfFyVi3izTPIicxljmIj/FWW8la8sc5qDijl8sQex/GYY8nJ
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(366016)(52116014)(23010399003)(1800799024)(376014)(56012099006)(6133799003)(18002099003)(22082099003)(38350700014)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?6gSkWTrmVxb8u7vCSGMIJ8Vj8LaVKSEwcBu8ZsMNiRvFGP/Shg+xUeLCzTft?=
 =?us-ascii?Q?g4zqnaBNyNYP/shs+yXB3SzMaB4PMdEYqkbaY34JT3oahZAIwQAhr+2ApWri?=
 =?us-ascii?Q?78giPWA2tG4b7IDSLtFwhITpt9/LArM9Zpzs2+XLH5YDdwbJBWCZlSbpymqM?=
 =?us-ascii?Q?osP423DmvK0uVRRBlk4hHVx4eQx7K8WpOCKAcCYVwvC4I8JwUUbFwka/SP0K?=
 =?us-ascii?Q?fOL8943M6Pd1Cxf6mAxYTZKAXJzM4uFIIOMPXT3aJglLUwYzqBMeUCihvgIz?=
 =?us-ascii?Q?n+47TehzMODBzTxzSSRVBKb+Je1LFDyWT7337H1d0TUdJm4nz5UmC1a4MxmX?=
 =?us-ascii?Q?eHglzAt7wlGSDR2ub0/CsIfIhNcC3tLSGGxu7eIjviNCH5bVyuO1sd9Sxdlb?=
 =?us-ascii?Q?M3xsikcuOT5znTYiRR1CY9nrWEYPFLidtJjbzvWJY0O8NzNL6nNyvq0aHSKL?=
 =?us-ascii?Q?IcfdKLsDl0A4oDpzAQgHUsQTFHVsdyVnnN00TcZZR1/9i0ounu6CSP3yovJp?=
 =?us-ascii?Q?43o+DYbSa3Ffd4gEIx3DlchgIMuWATVgIUnztQh2YgyFCsNAJEwSrE0g1j/a?=
 =?us-ascii?Q?FRXzbFvks9wnFCuxqxbxWE9bkDiTuWqBBLOMm4Pv+B1rR9czG7WQfbUKE7ys?=
 =?us-ascii?Q?gcV+MrjlYvwyzrnMI1xXXT18T8ovfoPFqcisjsfQQlzkhHjBmEOOvPOZgxTK?=
 =?us-ascii?Q?PbLDjDdwkB9KjcPnbCr2VE0uMrcEIJIB6eNUk2dbiqkmk0PaWeg26XDf+WvS?=
 =?us-ascii?Q?v+2A4mfiQxWRT4dhwV58v8lVJTREodVEHdo7GA4YuzmP2tYVorUE4FnYa3w8?=
 =?us-ascii?Q?HqhGl4o+Q0d7YptWR5FoqjOw1S8cctMCq699D79ht4FeV0RBQN++z1V3b4k/?=
 =?us-ascii?Q?pkSXTaBgjflfGTJ/Xad9VdcueY6LMgDXFjiiHRutVGmMqWuPJAlbS1i0VL6i?=
 =?us-ascii?Q?dC/FqAH1Svl7YamXL0ieyk26EKBul61IERMZCTH+l9FrIhczazZA6lDw1j4s?=
 =?us-ascii?Q?3AfYIDUE8CACt5g9C9NgvWdeVQPKhyx/dqIUlX6N7cLPAdTfFHSjzJ31qNFh?=
 =?us-ascii?Q?DATeDJ+D0K5aVqID1EX9p/ZcIsuhk0wsnAofoBdIJXwSq98DhrQri0TzFRtf?=
 =?us-ascii?Q?MdoyXdawzvTq8YmuVkT6j9uVswyyb9PMIwccpnMcL4r286RvC1fjvLQrtcjV?=
 =?us-ascii?Q?UuIdum31H/GffNbaKr7c7zMxVQh9b9Bnum7Q5MpOfJ8Xi4ZOgLI88MJj1z1F?=
 =?us-ascii?Q?oAZyNAry1frgO38bn9r0GXC327rxXFfRTWh9v/ijP49WlO8nAKL7ek9g8iGC?=
 =?us-ascii?Q?yYT5mtVW5TF5+PGhHIg9x7DQuxs2IXvx3j9+itbEeF0xiTgTtRjq7vsGnwFF?=
 =?us-ascii?Q?fAFYHScXfBCKM51GYHqBOAHc9q94xA/n46J/9zAiPwTDxte6dcZfzat+qHPg?=
 =?us-ascii?Q?lHWWzeenFyimXwlwgzO3pqumlQF5WxsZHkGeYVLRPPg7LmWMa7eJ6YPDRAku?=
 =?us-ascii?Q?YWliE4PxxWsPTTAG1DcaH5Xz9kkZdgf+bQAMAlJ4E8mdoqSCG6B3GVKnc83P?=
 =?us-ascii?Q?8jTOmBFGqXw0FIgfV2uegsTMjdDsFoEOI5dQi6F5tX9swroc8COxjyeTK1OR?=
 =?us-ascii?Q?Ug2murFFxNw+RkbXnZKVZbPSKMzM6upLxQ3VZ/iQQnREQb5N3HZ4AMNngrxI?=
 =?us-ascii?Q?C5B5nmhGw2fprtpYpudNYN6vlbOLzm3hZ72frC9IsGC43zEkVagnpI8kgw+c?=
 =?us-ascii?Q?irWOwu4I6cYH5ogFanWRptCFOZi9mYg=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b98fdff-37c7-4fde-ce3f-08df60c0be43
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 06:48:25.4246
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yuSmPTIR5mia60pRcl8tklvoBP8Nuf1hDeDcQ+1l8JaZ4KluaoZd+tBzYQQVQEsUnSlXsZhCt10kAyK7uHW38nnQ78jdLLfdzGXcFXhojiE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0501
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_224853_235012_4F32695A 
X-CRM114-Status: GOOD (  11.36  )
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

Without SBI_ECALL_SSE nobody can register an event, but the SSE code is
still built in and initialized. Build it only with the option, and give
its callers in the library empty versions of the functions otherwise.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 include/sbi/sbi_sse.h | 27 +++++++++++++++++++++++++++
 lib/sbi/objects.mk    |  2 +-
 2 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/include/sbi/sbi_sse.h b/include/sbi/sbi_sse.h
index fb796545..ef77a083 100644
--- a/include/sbi/sbi_sse.h
+++ b/include/sbi/sbi_sse.h
@@ -8,6 +8,7 @@
 #define __SBI_SSE_H__
 
 #include <sbi/sbi_types.h>
+#include <sbi/sbi_error.h>
 #include <sbi/sbi_list.h>
 #include <sbi/riscv_locks.h>
 
@@ -54,6 +55,8 @@ struct sbi_sse_cb_ops {
 	void (*disable_cb)(uint32_t event_id);
 };
 
+#ifdef CONFIG_SBI_ECALL_SSE
+
 /* Add a supported event with associated callback operations
  * @param event_id Event identifier (SBI_SSE_EVENT_* or a custom platform one)
  * @param cb_ops Callback operations (Can be NULL if any)
@@ -92,4 +95,28 @@ int sbi_sse_write_attrs(uint32_t event_id, uint32_t base_attr_id,
 			uint32_t attr_count, unsigned long input_phys_lo,
 			unsigned long input_phys_hi);
 
+#else
+
+static inline int sbi_sse_add_event(uint32_t event_id,
+				    const struct sbi_sse_cb_ops *cb_ops)
+{
+	return SBI_ENOTSUPP;
+}
+
+static inline int sbi_sse_inject_event(uint32_t event_id)
+{
+	return SBI_ENOTSUPP;
+}
+
+static inline void sbi_sse_process_pending_events(struct sbi_trap_regs *regs) { }
+
+static inline int sbi_sse_init(struct sbi_scratch *scratch, bool cold_boot)
+{
+	return 0;
+}
+
+static inline void sbi_sse_exit(struct sbi_scratch *scratch) { }
+
+#endif
+
 #endif
diff --git a/lib/sbi/objects.mk b/lib/sbi/objects.mk
index 355ae6e9..fcb03701 100644
--- a/lib/sbi/objects.mk
+++ b/lib/sbi/objects.mk
@@ -93,7 +93,7 @@ libsbi-objs-y += sbi_pmu.o
 libsbi-objs-y += sbi_dbtr.o
 libsbi-objs-y += sbi_mpxy.o
 libsbi-objs-y += sbi_scratch.o
-libsbi-objs-y += sbi_sse.o
+libsbi-objs-$(CONFIG_SBI_ECALL_SSE) += sbi_sse.o
 libsbi-objs-y += sbi_string.o
 libsbi-objs-y += sbi_system.o
 libsbi-objs-y += sbi_timer.o
-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
