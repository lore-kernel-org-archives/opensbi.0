Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9E46606A31A
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 18:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v/LjB8pk;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aheadcomputing.com header.i=@aheadcomputing.com header.a=rsa-sha256 header.s=selector1 header.b=pBKr3xQf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DmyGeNNK8qQq64/1aJ+H/TXGgy03AYN6bRnSMbMnVcQ=; b=v/LjB8pkacHrXfUU3kM3ob2x2p
	UWwUQNDYHt8cdrMUGC8fwRtdwzGsGyL5z9nJ8ZDBwiTYgMcIcYGoOoR/ajkEspJ3CpptLJ1OdfL4F
	EKRxWpp2KO26HG7OsOjuXbvWfJmG2f/EGVuqQQJN+XnR6quObtj/FURWcJ17y067CzPOzbJeAOxXo
	iH1OGPUSwHOgyd2pKzhZBCSdsRxBptutW3RdLAlnVYh1DJaaGHIF9yMT4sKHYr0Ngc3AlEY+yDSWw
	4Dni9Ck160c2oZwQrc3gNNuUJib93rc8Q2JaTWRYBoTs+q2KUn9uE2R4MpiNFJ+VzEwllBeMdTAoF
	0NBs1YUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg4jJ-0000000BIsb-2WY8;
	Tue, 22 Dec 2026 18:36:57 +0000
Received: from mail-westus3azlp170100009.outbound.protection.outlook.com ([2a01:111:f403:c107::9] helo=PH7PR06CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg4jH-0000000BIsE-2a09
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 18:36:56 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hqnih3oyZN9vMS7lq1zqfafWXyD3T52rv5NOb2tSswhAp7rMHaRJ/4si+2bqEka5iJ5UmrTjxJoAa+AXC3tQ3PbLiL7ybQtqdw6NPr6JooWCyut7chiC8W6PqDYN7rEWovQmy1FEak1lLXtPGd8uvSukqG+RrbBkKSAh3lKXMBrWF/AphZoicuKdfvfC80sBM28ZmpJSyA6rpg5vVhOEjmhJOL2Ygh8u0Geshu9DRajfB1nQxDJEOAhtNJF8j3eFKt2ppAY8BIecPY0TY6MNZwFwAzihNJqn8LFgh1LAUzaTqvXnLn7QR5KHWZhLu3pICKWKv4OT5twqpwTH3gGxEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=879S1BzMUQ9gsyEsYDnWD0BefEkXqLDjCwAc04IN9ac=;
 b=qgdWLtSQY/K4DuvjQaKyMEr0fkLh/UX0hrUlN5EYV4B8fyVk1MXiIxMevHq6FxqcAic/qYnFi/WwGgh7YiK2aPpeejhTGhmqFxFYb5FubUvNvfUbwRu/w4jPp7wFFJA7PNxjKe2EtyK0HbHJtvZOR7zEdb+bZdpupOiQt3CiaVNkrLk+4h2WYhu+gcsO/3aWyTdWMxejxNM5/RR73l7YIFJNS7e5ZMnDRmXZLAqVVwRs4EgOjaHg2b0nmIXtAKk19K6VRO+4g5LcKkXTnyilqddKPgpUF4pBRedjMyrXMWTpdbO4YTXlKvF/lobYPTkodIXv4YlPYehHtIU4UbAQcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 50.45.236.54) smtp.rcpttodomain=aheadcomputing.com
 smtp.mailfrom=aheadcomputing.com; dmarc=fail (p=none sp=none pct=100)
 action=none header.from=aheadcomputing.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aheadcomputing.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=879S1BzMUQ9gsyEsYDnWD0BefEkXqLDjCwAc04IN9ac=;
 b=pBKr3xQfS/RG5Pgr6unbvwnfpPmLsvSlSN9XuDLZA+s2zkOdTSg8jJw1Ten6CxpYuSN4d+nwSVRHiz8TgEImx/f2xdrctIT0WZ4jX1gijc4J3JFA/dSLJHrWdzcKKkPwq610D4in3ZZdqugcdZI18tPOfJKdX8HW/VUc/fXD4mKn7wH4h6o+NqflV/p5zq+TqfL8HyqF44/5hSGbVtJ4MHXmyii92nbIWOgvzWB5S6kxCB7spgCievANbVoi/1kqvHhmDZy0uZICutJJ8Gi4S2uuTp4K0ic6uM4+/F2/LW6xd0kny6/AhVunmnSBxlhVqHoydiee+DvKhzqu3PfKQA==
Received: from MW4PR04CA0124.namprd04.prod.outlook.com (2603:10b6:303:84::9)
 by LV4PPF9316A3D72.namprd22.prod.outlook.com (2603:10b6:40f:fc02::877) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 18:36:49 +0000
Received: from MWH0EPF000D8950.namprd05.prod.outlook.com
 (2603:10b6:303:84:cafe::36) by MW4PR04CA0124.outlook.office365.com
 (2603:10b6:303:84::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 18:36:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 50.45.236.54) smtp.mailfrom=aheadcomputing.com; dkim=none (message not
 signed) header.d=none;dmarc=fail action=none header.from=aheadcomputing.com;
Received-SPF: Fail (protection.outlook.com: domain of aheadcomputing.com does
 not designate 50.45.236.54 as permitted sender)
 receiver=protection.outlook.com; client-ip=50.45.236.54;
 helo=mail.aheadcomputing.com;
Received: from mail.aheadcomputing.com (50.45.236.54) by
 MWH0EPF000D8950.mail.protection.outlook.com (10.167.249.216) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13
 via Frontend Transport; Tue, 22 Dec 2026 18:36:49 +0000
Received: from aheadcomputing.com (unknown [10.8.0.35])
	by mail.aheadcomputing.com (Postfix) with ESMTP id 36FCD800C3;
	Tue, 22 Dec 2026 10:36:47 -0800 (PST)
From: "David E. Garcia Porras" <david.garcia@aheadcomputing.com>
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org,
	himanshu.chauhan@oss.qualcomm.com,
	ramiro.rubio@aheadcomputing.com,
	"David E . Garcia Porras" <david.garcia@aheadcomputing.com>
Subject: [PATCH v2 2/2] lib: sbi_tlb: Process pending requests on hart warm start
Date: Tue, 22 Dec 2026 11:36:42 -0700
Message-ID: <20261222183642.2006248-2-david.garcia@aheadcomputing.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222183642.2006248-1-david.garcia@aheadcomputing.com>
References: <20261222183642.2006248-1-david.garcia@aheadcomputing.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000D8950:EE_|LV4PPF9316A3D72:EE_
X-MS-Office365-Filtering-Correlation-Id: 77eee92d-18ba-48c9-4de1-08df605a8a34
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|23010399003|36860700016|376014|1800799024|11063799006|56012099006|22082099003|55112099003|18002099003|10067099003|261021121427099003|261022105027099003|261021123027099003|261026140227099003|261028144727099003|261026121527099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: E5SK07FqnwoR6Had0pjp7EN+Y3Oiwhs4lU+4G7cJ3MTscojOJyROsTSP0m1iezfJEqWv02dGCKB4+5OL47wtsrSv+Ftmxvu6gLn5camkpH9mpBeodI3jtaIizOB7t729He73kPnY+yFXCsjWEptGt/sPBeT4/pyNCOFNYnETdXd74yt9sFrDaB4TT7v2Q821eYEAF4hK95LVZa0zUAQZeEUsmvdPXCy0lT7WmLJiRNC6XJz9KrYdHsSyc17KzwySxasax63uYiARPPX5n4gcHFwIDgM3SmKiQAPbxrysoGdk736uzJWGbWLn/bXOn09YZtoYUgj9TvLOlsKE1dmlITsqag2qIx6p5V0Vh9UvWletN5csnXOa6K7x8/caWyP1UzRWcP5Gp+//ZoOpMKcijYCGGh9kFezMGVRlz297fhJ+LUScXc1PiFwyYVEZBkrPcpdoAjJVKnjtvG2QlOT/WpjssW9UjV45ruryzk3qftjz5parKI1ZEBPyfOE6ehDw2wOH8DxF/mVvpbjlcNyD9UDO1oSqAzwWOJ5tsKFq8Hx45TXtTO9tvRNROdpBPs8i6pZYD2/ETtP7uNMTZIedmqKvh5vbHVZJiOrY6yYV2Mq5cRGa/LkXbiPMYdUQ9l49iDEXOTmsUzu1GyfKhlow/0s2RxuFV/jaFz6nMxzi3w/8TaZABJr8XhNjR3JIeMnl
X-Forefront-Antispam-Report: CIP:50.45.236.54;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.aheadcomputing.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(11063799006)(56012099006)(22082099003)(55112099003)(18002099003)(10067099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 8AO0pxZ/UGMxkokhpk9fgGWYOq46seMBfez7+FkUR4sPTGdK9lpAZU6kSzSilRuylOSl3yT+WbVlV8zis93I91o2Ic3dPN1ng7OZ6gYZ0gOuJARJ076aQ8/Ujg29jjBXXiSDWfJuqUrN2SgAMcA2PWdChNsu6tdknxX3RupzG1PaVDSLJAGJbWI/vRdkjwQTBPDzl992Qbad0CTfph4rkvhZzxdXyYVJSmRdk0lMFgNkjIrHvdF0+hCbbnJBfkb1EUKayMnuFJuEEJRMUkbcdWky5+ENUjChd71V6LIuBJdNHPam3AxgC2CtTk9IGH+Y0gUjZaULg+X1qWMumUzukGVGumT35oD4tKE8YeJGxd/fuF14riu///II7KSuUwexjWr6QiS8NHkTShQQZZQaxvwLyirELMBYOZ/L2v8CnlxT/fS16zF69NEEke0H7cvO
X-OriginatorOrg: aheadcomputing.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 18:36:49.1721
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 77eee92d-18ba-48c9-4de1-08df605a8a34
X-MS-Exchange-CrossTenant-Id: 53cf747c-7b8f-4d06-8b1e-b22383a3fabf
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53cf747c-7b8f-4d06-8b1e-b22383a3fabf;Ip=[50.45.236.54];Helo=[mail.aheadcomputing.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-MWH0EPF000D8950.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV4PPF9316A3D72
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_103655_656223_81DE57D0 
X-CRM114-Status: GOOD (  13.24  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ramiro Rubio <ramiro.rubio@aheadcomputing.com>

sbi_ipi_send_many() reads the state of the target harts only once. If a
target hart does HART_STOP after that read, the sender can queue its TLB
request after the target ran its pending IPIs for the last time in
sbi_ipi_exit().

On the next HART_START, sbi_tlb_init() re-initializes the FIFO of the
target hart and drops the request. The tlb_sync counter of the sender is
never decremented, so the sender spins in tlb_sync() forever. The
re-init can also reset the FIFO lock while a late sender holds it.

Fix this by keeping the FIFO on a warm start and processing the queued
requests. A sender still waits until the target hart is started again if
the platform does not process IPIs while the hart is stopped.

Tested on QEMU virt with 4 harts: two harts send remote_fence_i in a
loop while a third hart is repeatedly stopped and restarted.

Fixes: b677a9b8d641 ("lib: Implement hart hotplug")
Signed-off-by: Ramiro Rubio <ramiro.rubio@aheadcomputing.com>
Signed-off-by: David E. Garcia Porras <david.garcia@aheadcomputing.com>
---
Changes in v2:
 - No code change, bundled with associated patch.

 lib/sbi/sbi_tlb.c |   19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/lib/sbi/sbi_tlb.c b/lib/sbi/sbi_tlb.c
index ab1e3a9..9890bf5 100644
--- a/lib/sbi/sbi_tlb.c
+++ b/lib/sbi/sbi_tlb.c
@@ -488,14 +488,21 @@ int sbi_tlb_init(struct sbi_scratch *scratch, bool cold_boot)
 	tlb_sync = sbi_scratch_offset_ptr(scratch, tlb_sync_off);
 	tlb_q = sbi_scratch_offset_ptr(scratch, tlb_fifo_off);
 	tlb_mem = sbi_scratch_read_type(scratch, void *, tlb_fifo_mem_off);
-	if (!tlb_mem) {
-		tlb_mem = sbi_malloc(
-				sbi_platform_tlb_fifo_num_entries(plat) * SBI_TLB_INFO_SIZE);
-		if (!tlb_mem)
-			return SBI_ENOMEM;
-		sbi_scratch_write_type(scratch, void *, tlb_fifo_mem_off, tlb_mem);
+	if (tlb_mem) {
+		/*
+		 * Warm start: run the requests queued after the last IPI
+		 * drain of the stop path, their senders wait in tlb_sync().
+		 */
+		tlb_process(scratch);
+		return 0;
 	}
 
+	tlb_mem = sbi_malloc(
+			sbi_platform_tlb_fifo_num_entries(plat) * SBI_TLB_INFO_SIZE);
+	if (!tlb_mem)
+		return SBI_ENOMEM;
+	sbi_scratch_write_type(scratch, void *, tlb_fifo_mem_off, tlb_mem);
+
 	ATOMIC_INIT(tlb_sync, 0);
 
 	sbi_fifo_init(tlb_q, tlb_mem,
-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
