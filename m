Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A669606A31A
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 00:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G9ZK2jCI;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aheadcomputing.com header.i=@aheadcomputing.com header.a=rsa-sha256 header.s=selector1 header.b=Epuxoc74
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=W9X2hKNhZhXW5MhF7daxmcd01gkyfXE0gmuRjLlKqBA=; b=G9ZK2jCIJkFtSajpspCaRCkH/h
	AMJeovQvQyGyPeQBbWIMxLS6UHGnusU1YjXnhPC51yV/Y7fAEoKuIVJysReU4HMOS2vCH/ZJt+OsG
	44dGp+I7ibn++U61rn+GTpFfr+Fa+LlQsSJXciU4LmB8SaSFNRGUXTkMhOIloCTl70Ni2e/C1plZt
	Q7nO3F/08gstYlgVtAoW0R8Twi03wXCkUreaWZyJcAoYpK0LUPZtYjUW/85zZ5ofcuxCwevzoBsWa
	0Mv9uOwbVN3RBJVLHZvGFN5zvLu87Se4nUNm0iXNoQv9KvlFfpzdYeBNhVz+Z05dTPyTtk8Lf63fn
	C/x5Z2Vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfoBj-00000009POe-21Bd;
	Tue, 22 Dec 2026 00:57:11 +0000
Received: from mail-southcentralusazlp170120001.outbound.protection.outlook.com ([2a01:111:f403:c10d::1] helo=SN4PR2101CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfoBg-00000009POF-3ffy
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 00:57:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ad6x02vUh4LgupcXhwHR/oGSmxokXzW3hG092xDZY+IIifjgdQIeNn4oatiWulIuETBK7faBbx9zlhesxhvAVPqjge2DD5gv8IxsmOS6sr8EarruTFtiIg3/qIISWshtqLycNWB5h96WX41hE8oNNb1oJ03LaEshJxDsQGdW10gbx4/D7NqKf4AvGnMxBCNENjYcoyhDpUsIXaApOIbHlLn9eLIKmfexYT3vygHj1eGqt1LWegPeH1AMiJKxAVmK5gkAQZfHDLj6luvSknqYAtypSr7OX5Gi2ZsnkH46Wb40dgTPPqiGMM1dbwr3oBxDXqmu9iHzjsi+1jHW1Hebnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Jp3JFCdWePd+Plf+r7GRpzQBTQr3prgmrFvMtC55lXY=;
 b=moeh6vAktF/eHCWTeFFfZXxfrN5rfKIcxYSeZ4h0i80Zm6WjxlVPbVlaLZcMLZ7dKAsBrFWut+IylB6zTwIC/lNJQxKL3h7bCNLEhQGhGi0cdATrfgE7TrNs62ToLtxJoBiVspTIJJFrWIbGFugpNNk0seCaii1E8iZKQMl2o0hIX5QK0Wldx6Mh95SNwCFeIWBIJmGm/301JUt+75tDGhQ1QUc36GD+c7mRH5TLurVNIzdcTC0VCPEpC5k+hZkxJ9PtwK6EwlmzzjQ7OnFMK7ayH4RgST92yCLLIg+jpBCd/nCKfws7twJkwM/5QMjHPFf/v+NzqzUyMdI5b2Etbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 50.45.236.54) smtp.rcpttodomain=aheadcomputing.com
 smtp.mailfrom=aheadcomputing.com; dmarc=fail (p=none sp=none pct=100)
 action=none header.from=aheadcomputing.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aheadcomputing.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Jp3JFCdWePd+Plf+r7GRpzQBTQr3prgmrFvMtC55lXY=;
 b=Epuxoc743wYPRgYoCOffjGEd4KNEYPqPZD0J5TjkPYjYLHvbvFKpGH3VOAdLW0EXErnmXQ6hfKlQkzirudOk+nWviwRtLDe7LOTBntp14SVBfHtI79Z3FRL3Rvnf6wwuCe3VtUh5eIb4s4X4iDG30XiRO2O0uBE1zzpCqTTocze0jZgJ0knILs79XiPDwZ3THo9RtwostlkOGvGrfmUJfMlSHOptRogW8jtPFh1PasXgZ/PDj2lL8FA2gu3zZuBR9Z4HKngeFVsRoTwQFbmueK82cl2JUatBUEV1nTY/h0BlN0kvIYa6JbnSpRZlCgC+m3JHxLJwLB3YILeS7VmVlA==
Received: from CH5PR05CA0002.namprd05.prod.outlook.com (2603:10b6:610:1f0::8)
 by DM4PR22MB3742.namprd22.prod.outlook.com (2603:10b6:8:41::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.11; Tue, 22 Dec
 2026 00:57:00 +0000
Received: from CH2PEPF000166BE.namprd04.prod.outlook.com
 (2603:10b6:610:1f0:cafe::86) by CH5PR05CA0002.outlook.office365.com
 (2603:10b6:610:1f0::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.5 via Frontend Transport; Tue, 22
 Dec 2026 00:57:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 50.45.236.54) smtp.mailfrom=aheadcomputing.com; dkim=none (message not
 signed) header.d=none;dmarc=fail action=none header.from=aheadcomputing.com;
Received-SPF: Fail (protection.outlook.com: domain of aheadcomputing.com does
 not designate 50.45.236.54 as permitted sender)
 receiver=protection.outlook.com; client-ip=50.45.236.54;
 helo=mail.aheadcomputing.com;
Received: from mail.aheadcomputing.com (50.45.236.54) by
 CH2PEPF000166BE.mail.protection.outlook.com (10.167.252.8) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 22 Dec 2026 00:57:00 +0000
Received: from davidAhead.lan (unknown [10.8.0.35])
	by mail.aheadcomputing.com (Postfix) with ESMTP id DAA188002B;
	Mon, 21 Dec 2026 16:56:58 -0800 (PST)
From: "David E. Garcia Porras" <david.garcia@aheadcomputing.com>
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org,
	ramiro.rubio@aheadcomputing.com,
	"David E . Garcia Porras" <david.garcia@aheadcomputing.com>
Subject: [PATCH] lib: sbi_tlb: Process pending requests on hart warm start
Date: Mon, 21 Dec 2026 17:56:55 -0700
Message-ID: <20261222005655.1710093-1-david.garcia@aheadcomputing.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BE:EE_|DM4PR22MB3742:EE_
X-MS-Office365-Filtering-Correlation-Id: 650e6d18-3815-4d15-68f0-08df5fc67c62
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|36860700016|82310400026|376014|18002099003|55112099003|10067099003|261009223027099003|261022105027099003|261102123227099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: NzHYx0qlWrLSseWWe41+n36imv/zpVmKAn2wTQW5u4PFzwbwqB5cUWUIWoXtp5qU772hx+cMbg2XLvyF92zqgGuOgyQpBBOGkpD386fOUPEqIghIbSEcu+OepV6dqfcZJWuXM93eDMe6SudbolFu1tDFUlkxAOLADcbLh0s80vhYBYqJLiKaVSeLOjw5NFBSxZYwmub0yG7AYWywAxnBrCdVB924MCVOmYbYQbzf0F0ouSyF/Bq+qxpvSsSa9aJ5Uv88a84fu7G0GJoJeceryB2gvYDdDZkGFzfX0KGL1YwR/e/UMnuhXvLurbwqLWnO3wNBcq9l1X7wmjuBBsmOJ0aDJkGUpTADNTnKfzVTBCSGXSWBKrrt9vtlrxgkcr/uLB/diZ8lMFDj4FIT2cSYQKzIJpWKi8TfDOl+lFymNDmyCXfWqO2dIVG1dVnUjYNIDbadEkqG4iHIhs7hoz4ocTL3pbxJrJcHqjueM3TqrNW4ZwenTStfDhQ5A8F5INsseKEMrH6PbOfgTQO+sVMx7hCAll3DcP9PvK2cE6lePungw4bTmMjgbOB9TLMt8lWtfvPzkBvkbQrzdLjYhiN2nObmZNBqspu9wIXqrkzAqZmJAe9w3heg4YnTEpFHtJ+fmQgMLZ7uM4Wv+fzlV1W/ZicYTn4L0lf1VUuExPqOCNOVuCPrN3CuXZVMe1f4SF2iKjflZDjPeDRz1EwxHMIO3g==
X-Forefront-Antispam-Report: CIP:50.45.236.54;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.aheadcomputing.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(36860700016)(82310400026)(376014)(18002099003)(55112099003)(10067099003)(261009223027099003)(261022105027099003)(261102123227099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: d1pyHSg5DG+iiCfyP8BqtK++ZG8kJWXPNWF5ALyK5mWvjBFMwoo0sIPPz1syGal9t5McPWSHjBUBIphyRb5EgqX8VZhIZZm80Crm+HxP1PovYss/430nt0xcawImRFLmFcGyBf25m7XjK11EwuASyo52gKJHx6oLkRo+PSFrMZYkxR8P/oR8b1PRZKhddVH+TKsJqlXIOjt+kMPvqmd9CzOeqLzABbQ7o1Kf3cMrtQgu/LN1O6iPJUzWKiCFDV8eEv4OEQxehl0efLelS+IocOrXqkzzZvkEt/L/O23WMPQ5JevFAgPlzubTaSrMCSfLBr+WUw6Xgyiu+6VZKGho3i3z9mNKQ3LObqbx3EqsavUtfyhX9rtgF5hdapMDZCrQ7Fp67//pcGIFxyhlzOudXCTOY+mgWKWA9RZ0dDy1pZJpVCVPbGbn0yGsqxPhkCnr
X-OriginatorOrg: aheadcomputing.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 00:57:00.3841
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 650e6d18-3815-4d15-68f0-08df5fc67c62
X-MS-Exchange-CrossTenant-Id: 53cf747c-7b8f-4d06-8b1e-b22383a3fabf
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53cf747c-7b8f-4d06-8b1e-b22383a3fabf;Ip=[50.45.236.54];Helo=[mail.aheadcomputing.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-CH2PEPF000166BE.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR22MB3742
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_165708_977359_42664E10 
X-CRM114-Status: GOOD (  12.13  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
