Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1853E606A32C
	for <opensbi@archiver.kernel.org>; Fri,  4 Dec 2026 23:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F7+diRiu;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aheadcomputing.com header.i=@aheadcomputing.com header.a=rsa-sha256 header.s=selector1 header.b=R/9oFQCz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4qq2DmxjB52n9myVMeacYO2JjVZkRyNeLjZ7jmG5nA0=; b=F7+diRiue4xbJqOFyJcV6ey+lv
	NVd/JXDcFlxK98gF26IfkTzr6VrPYiJySXAL07IjTnStvwwll9GiBWVnjOhk9yyenp5/v6QgxBq1J
	4aIB0cQRJNKaliK/Rxy8g77oMacbX+ImaCEmJS4xUeFCGOnraK6TweN9Tc3aqqt3DXS2iUmuOpOWA
	zBC8h01u/k3fgNaBli0Nri2Mt2SDK8TZy/R92G9GMtU5v/5elXlCqExK0xmT0HvpfF+u/oX59Bz+J
	4gjtb6nDQhdz1vapp5D+X0qmlVHhIEL5KssS1A2SYtOPkEy+YVtzea4eZBWY1hJ2aetHTigaFPtEz
	dK7DU+wA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcfI-00000001kTX-2JZx;
	Fri, 04 Dec 2026 23:26:08 +0000
Received: from mail-eastus2azlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c110::3] helo=BN8PR05CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcfD-00000001kSa-3qlZ
	for opensbi@lists.infradead.org;
	Fri, 04 Dec 2026 23:26:07 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AOP2CrH0MZMDLdIfd17B4TpLz4igLzcTqnw0PBP1ilmdFslN1KIXWvv6ztqw9FSfiIEZClNs136mC8C6g1QF1IsKZ01ppo3nev3eIYNRtNHUcIuz/pGhEhht6WTtl1M6s4LrW5nakjZRHNVpudjoSWwsBEHSYVOOvuOx8vmxECiwhpT8QZMp2mmvfONLwd/UJ0fezy9EJu/GgkuMCwXYhDle5WM63e4ZvR4Y+9/wj0LmVbCZ9F8oC4SUIvso2PWn0Jj7MjkEGE16aieEHACJouz1o9/rbwfYVIeozH3Vs7ouCYxvZXiZLIGdyoNRQdPhhz+DvJOCLAwTACQilD+OVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CS281Cso9WFgmA4t8rBjFQOqUbAEpspO/28pVZHTVvY=;
 b=Lh/XdRUWP0kyfIp/tSCner0BCMSsaMhflYwICN+QLPeTk5LCuiaEd7N7B1iHTljcFMz6i5/pQ7d+Wq82vlsXYioaPM95uoVawT1Wf2lDOjPDBewp1qp1sUoAu0s2nI52L0MEwUj/i0fcvFxIxKAqW4dq0iF6B5168M5RdKVq7dK7/iNYFXnjzsxPbjFl72j7ofPdSfSQMoX3gdy6RiNAXyPiLCCFdpo4WfwvRfBUFk2eJXFWmaacE90h3zaDeTx5zuHd3VW9tTxe8sd5FPcM2utF7MxmQp3rIstf75fHQ3C9RAaiqEnI2YAb3iKXIY+g5i83Hr/QpSmHZxcWoHlEjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 50.45.236.54) smtp.rcpttodomain=aheadcomputing.com
 smtp.mailfrom=aheadcomputing.com; dmarc=fail (p=none sp=none pct=100)
 action=none header.from=aheadcomputing.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aheadcomputing.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CS281Cso9WFgmA4t8rBjFQOqUbAEpspO/28pVZHTVvY=;
 b=R/9oFQCzydlmBM0dBp/y/K6WeldspyQ/hHtjmXAsKQh/Rq1xpTnV8r2PuDBi4nr//Fczz0P2U1jLElC31UnJpCKvVikaUD10w6RKFytVgoIV+28Bmj754nyqsvDlSlHY7pZOOsuWalHdaaQXWDYqId7eT1Wokq7VgYd6nSr6wGlGvt2bdOf9i5dZh4zkqKL/7zotoSIaPGO6aC2YdGkOtNAdtrPvUxrl0Yiut+3zYVbocGUjG/HXULIf4SkJgZL+YfaNBafschU1fpeRIf/aT5cZOcXzom+w6kuRJWXmUvdRBBtR2lRuSJVJwgknP1f1x2Iqe5+Z8bEfL/mSXSjRGQ==
Received: from BN9PR03CA0292.namprd03.prod.outlook.com (2603:10b6:408:f5::27)
 by PH3PPF1FBAA73E0.namprd22.prod.outlook.com (2603:10b6:518:1::68e) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 23:25:53 +0000
Received: from BN3PEPF00022BD5.namprd03.prod.outlook.com
 (2603:10b6:408:f5:cafe::a0) by BN9PR03CA0292.outlook.office365.com
 (2603:10b6:408:f5::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 23:25:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 50.45.236.54) smtp.mailfrom=aheadcomputing.com; dkim=none (message not
 signed) header.d=none;dmarc=fail action=none header.from=aheadcomputing.com;
Received-SPF: Fail (protection.outlook.com: domain of aheadcomputing.com does
 not designate 50.45.236.54 as permitted sender)
 receiver=protection.outlook.com; client-ip=50.45.236.54;
 helo=mail.aheadcomputing.com;
Received: from mail.aheadcomputing.com (50.45.236.54) by
 BN3PEPF00022BD5.mail.protection.outlook.com (10.167.248.100) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 23:25:52 +0000
Received: from davidAhead.localdomain (unknown [10.8.0.44])
	by mail.aheadcomputing.com (Postfix) with ESMTP id E5CF28002A;
	Fri,  4 Dec 2026 15:25:50 -0800 (PST)
From: "David E. Garcia Porras" <david.garcia@aheadcomputing.com>
To: opensbi@lists.infradead.org
Cc: Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>,
	"David E. Garcia Porras" <david.garcia@aheadcomputing.com>
Subject: [PATCH] lib: sbi: dbtr: release all triggers on hart warm start
Date: Fri,  4 Dec 2026 16:25:38 -0700
Message-ID: <20261204232538.736152-1-david.garcia@aheadcomputing.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD5:EE_|PH3PPF1FBAA73E0:EE_
X-MS-Office365-Filtering-Correlation-Id: 9318ae50-f87f-40e5-8b53-08df525df040
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|55112099003|18002099003|10067099003|56012099006|261022075727099003|261021123027099003|261028144727099003|261021121427099003|261026140227099003|261102123227099003|261102124527099003|261022105027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: pmu0VAwQ43z7R3jIarep7mgm9dRIMF+DqiJ0yCrg/OtxN2DUPPUavGOCmYrttij6BG3fccZ65LOqISQdLw8+DSBZ6BvoMJCVnnvOTC8aHIKo3WSYPivnOAPH9FIMOQ0abZ/MEAPNooH55mIS32grE3XfXkgZOWZmGhVtp5SwakeKMuZ23mzvqq117PfDqeCYGffTLbdPDijctPoQrE5NfeFIuWTBdZNno77ydHXwtcRDBIMzRvAaASvNIEITRUQu4KToAJEqvn1TsD02zR19aQXtEuq3SEVNx0/qvSwqhorH0Of1bLkaSq/PC1HqprKt+1Y2FkwkeUp0ljkIYx/1oPaR+2JJ9155RmzXp2b8VRRJ+IoFCkvWjAED0CO7J3BBc//gmuTXMyuWKnkB8YNgJoare0Y0XweM5l9DlKLo/SchxV/u13TJST/+jw+syCL2ryv95yFMs8WyYxLnZeQ+EWXkv2lxeSy83485DljDI2eEuEZlnOtQHyoiNMrETFwGuyw8pY18HxXd5UpWyZCvykdnKl0VuYnmj/1+GRMECy+jR/UkaXgcp6Rh19ZdanAATCp2AsYvojhbhA8YGYpFqKB6BPiMOEZ783xvzG4Uid0+fm/i/zMXw7P0aQl0rK0ZkK1SBipUFGK4aCYVNjl7fqVglgZ0cwDtV6zEjmTxYkjMvJW9PrDlNzr9heah4Gk4ZQ7HYuI1+wS4BvzqhK/ahg==
X-Forefront-Antispam-Report: CIP:50.45.236.54;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.aheadcomputing.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(55112099003)(18002099003)(10067099003)(56012099006)(261022075727099003)(261021123027099003)(261028144727099003)(261021121427099003)(261026140227099003)(261102123227099003)(261102124527099003)(261022105027099003)(261026121527099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 7SE8Q6XtFxdU2vDRdzawwFMVO6WTDaLmEP13/d06eXSJzxWs0vuOa5GVDXzQTrYCPUbqNkUycmHFc6hFRS4QhSiFhXeJcYuF3X5kiCSewjaIu7xFYwA90NYrKYmJ41t7qVo/+lSpungO6SyNlWaTAn3FO5I0pG9O3hpC/cKWryc50uE90LhRvREIf00LlNxX6C5FHV8nVwVB+0Jewc1IsQsVm4Hxye+cKyHa7Dnfbz89e7pD3a4KeL9r3sUr5zfTxePkgpOdtDGY4LJiC7Bm7HolrwCRLt4z/cTWU8czKOirb//sdeiSvvF8NqGzrUUxzT2lSpKe9+IIm6BzsVZkFJIK1TV4w1UwV5myliSQ7p/kB0n2lX994mDhVjBbqYGPo2UabObc7Zxc+Bq89lqA4jw1m7Eb+enb0kLzbaLWTUlMZ30CrUI9HxeQbMdET7Yy
X-OriginatorOrg: aheadcomputing.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 23:25:52.4612
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9318ae50-f87f-40e5-8b53-08df525df040
X-MS-Exchange-CrossTenant-Id: 53cf747c-7b8f-4d06-8b1e-b22383a3fabf
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53cf747c-7b8f-4d06-8b1e-b22383a3fabf;Ip=[50.45.236.54];Helo=[mail.aheadcomputing.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BN3PEPF00022BD5.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF1FBAA73E0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_152603_989577_A972403B 
X-CRM114-Status: GOOD (  14.11  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a hart warm start (HSM HART_STOP followed by HART_START),
sbi_dbtr_init() skips the trigger probe. It disables the shared
memory and sets available_trigs back to total_trigs, but it keeps
every trigger of the previous supervisor instance MAPPED in the
trigger state and armed in tdata1/tdata2/tdata3.

The new supervisor instance did not install these triggers and does
not know about them, but they still fire. Also, available_trigs no
longer matches the MAPPED triggers:
- TRIGGER_INSTALL of total_trigs triggers passes the count check
  and then fails with SBI_ERR_FAILED.
- TRIGGER_UNINSTALL of a stale trigger raises available_trigs above
  total_trigs.

Release all triggers of the hart on a warm start: clear the hardware
trigger with dbtr_trigger_clear() and reset the software state with
sbi_trigger_init(), keeping the probed type mask and index. This
matches other per-hart extensions (for example PMU), which also drop
their configuration on a warm start.

Move dbtr_trigger_clear() above sbi_dbtr_init() so that the new
helper can use it.

Fixes: 97f234f15c96 ("lib: sbi: Introduce the SBI debug triggers extension support")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: David E. Garcia Porras <david.garcia@aheadcomputing.com>
---
 lib/sbi/sbi_dbtr.c | 43 +++++++++++++++++++++++++++++++------------
 1 file changed, 31 insertions(+), 12 deletions(-)

diff --git a/lib/sbi/sbi_dbtr.c b/lib/sbi/sbi_dbtr.c
index c97e625f..63721bb1 100644
--- a/lib/sbi/sbi_dbtr.c
+++ b/lib/sbi/sbi_dbtr.c
@@ -229,6 +229,33 @@ static inline void sbi_free_trigger(struct sbi_dbtr_trigger *trig)
 	hart_state->available_trigs++;
 }
 
+static void dbtr_trigger_clear(struct sbi_dbtr_trigger *trig)
+{
+	if (!trig || !(trig->state & RV_DBTR_BIT_MASK(TS, MAPPED)))
+		return;
+
+	csr_write(CSR_TSELECT, trig->index);
+	csr_write(CSR_TDATA1, 0x0);
+	tdata_write_safe(CSR_TDATA2, 0x0);
+	tdata_write_safe(CSR_TDATA3, 0x0);
+}
+
+/*
+ * Release all triggers of the hart, in software and in hardware. Used on
+ * a warm start, where the new supervisor instance did not install them.
+ */
+static void dbtr_hart_triggers_reset(struct sbi_dbtr_hart_triggers_state *hs)
+{
+	struct sbi_dbtr_trigger *trig;
+	u32 i;
+
+	for (i = 0; i < hs->total_trigs; i++) {
+		trig = &hs->triggers[i];
+		dbtr_trigger_clear(trig);
+		sbi_trigger_init(trig, trig->type_mask, trig->index);
+	}
+}
+
 int sbi_dbtr_init(struct sbi_scratch *scratch, bool coldboot)
 {
 	struct sbi_trap_info trap = {0};
@@ -259,8 +286,11 @@ int sbi_dbtr_init(struct sbi_scratch *scratch, bool coldboot)
 	sbi_dbtr_disable_shmem(hart_state);
 
 	/* Skip probing triggers if already probed */
-	if (hart_state->probed)
+	if (hart_state->probed) {
+		/* Warm start: do not keep triggers of the previous instance */
+		dbtr_hart_triggers_reset(hart_state);
 		goto _probed;
+	}
 
 	for (i = 0; i < RV_MAX_TRIGGERS; i++) {
 		csr_write_allowed(CSR_TSELECT, &trap, i);
@@ -552,17 +582,6 @@ static void dbtr_trigger_disable(struct sbi_dbtr_trigger *trig)
 	csr_write(CSR_TDATA1, trig->tdata1);
 }
 
-static void dbtr_trigger_clear(struct sbi_dbtr_trigger *trig)
-{
-	if (!trig || !(trig->state & RV_DBTR_BIT_MASK(TS, MAPPED)))
-		return;
-
-	csr_write(CSR_TSELECT, trig->index);
-	csr_write(CSR_TDATA1, 0x0);
-	tdata_write_safe(CSR_TDATA2, 0x0);
-	tdata_write_safe(CSR_TDATA3, 0x0);
-}
-
 static int dbtr_trigger_supported(unsigned long type)
 {
 	switch (type) {
--
2.43.0

-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
