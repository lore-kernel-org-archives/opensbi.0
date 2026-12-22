Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA0B606A31A
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 18:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OSAEUlIb;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aheadcomputing.com header.i=@aheadcomputing.com header.a=rsa-sha256 header.s=selector1 header.b=o0InuVID
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lSzcHiHZIoUxhMIRCLWYR0HvjoLxXoZkQa9LeUWk3uw=; b=OSAEUlIbO6oRoHLRZ0bvuuOjFa
	JxciIUQEL8i0aaMaPG6qxCxwxfhbu1VJNwwLTraAzeu6qgO2aK3jxkRkyBPxdROxgiDHQU9EE6iQg
	aq+jyKseqsFe/MH4msabjttpD5Imw7pZ9ljRENbWYz/CTT2uzTUVljxZZLEXUVumQZ9F6KO595/oU
	/KJoACd9VVsY77hS3P0Q61C6AvHwJFCzqcmoLkA3H7yB8Tzc+0pGsHSBX6AWt/lFE6HgIJMkWiTIK
	rGqWOHZGHWM2IcjF7ARTTU6zNiFwlOw36IOR56kuOXi9T3Wm8o0aVvmNdYQSZhT50ZRRvCA+5Hc9V
	8AWJUU4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg4lG-0000000BJ8k-3k54;
	Tue, 22 Dec 2026 18:38:58 +0000
Received: from mail-northcentralusazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c105::7] helo=CH4PR04CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg4lE-0000000BJ8F-2ENK
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 18:38:57 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EycJzUIHk5eZ0ufbQh7dH4S3lg2y7ufL3cwKww/s4SyMmXt9OqjAvwZIUhxUXw/RTWACsRqsGKky3Kbj4bGgwn92J7YjXHTE9OOCxQERqwJ6F7EYgYtE3/0YG4Bs3bZIolxOnUvyU1uXIuydIsLjqaKaQ2iv9aFNRE/L+0HUIp4N1EToftPMAXP3Yjj9WAj5z6CCEbYbvqmLok97lTlPpJNEC+fb3KF6BInWFqzuJ5w73VhQhuLrURRBE0I1UAU+RZic7/P/1fqOpmsML41aDqa/OY7yax+0eo7wyYIQWBnt5FIso5AbC0wb6KyqJKf/In/gCgDFph0Z7S2eJc+ENA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wraCoMrOEULJeRiopXgTJNQwkOlHqk4UDFuAh8hVwpU=;
 b=cPdGl8JkLrj6d5d8kQT/+hB4bfQP1jTXfz9OJtXSvW2rBTldJR+WKwgIzBNJgo3b7BUtx8Zo5fXmn+/m415iPue8TtBo2kFAnhjtrFETe/WVTjggg4kDsXhBuHSmXid+KR4MOAn8FwkF7b86ERSQ8qNEh3+wf3xYw0iP5V/SAX45YWYSjgYBMRnQqGwImU35V9Gc3BF7wo+1i6dplW+7O3RFDtEqP8hfCKnEpS5FKWfTgXfDQR8P7gX9qWRBUNNC7Z7s4fyr7WkHhooM8kJYA7Gn/JCy4s2iBFF2wvJMLXjVFNhQTspe4iVRip4I7E8E6RYjMCCIEkPWolQRvCc6oQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 50.45.236.54) smtp.rcpttodomain=aheadcomputing.com
 smtp.mailfrom=aheadcomputing.com; dmarc=fail (p=none sp=none pct=100)
 action=none header.from=aheadcomputing.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aheadcomputing.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wraCoMrOEULJeRiopXgTJNQwkOlHqk4UDFuAh8hVwpU=;
 b=o0InuVIDEOLqSlbylBPlvWFRpstHyu72XhhIvCO3Y1A2vOwQBc1fbiQgoghBlBvLoQMO2wzBecQDPhF+6YPyFFIKgtLscbZTXheAvGbq4uIxrcvT5T+E9Bb60a+wjQU2q4nlTYtJimxrmsZz8zY9JOhcWcAr49VP0HNG4ID/MavqdIVgQqyLnaDBUxYGd3UJRFJQE9rIH1MDyuUL+CZ+c2KG2CIS8wpC3BbPIeT48wLRbSvP5eFvZ9BGBhL8ptV9jPe/A1TMjn9ZqHzpBuL/9IQdX9LnUkt/k42UAqJV0QbnVXJgasJdxO42mXo6AeBWmLfamV+lC6cfAxiNIqfNzQ==
Received: from SJ0PR13CA0223.namprd13.prod.outlook.com (2603:10b6:a03:2c1::18)
 by CH4PR22MB5815.namprd22.prod.outlook.com (2603:10b6:610:22d::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 18:36:47 +0000
Received: from MW1PEPF00018891.namprd03.prod.outlook.com
 (2603:10b6:a03:2c1:cafe::7c) by SJ0PR13CA0223.outlook.office365.com
 (2603:10b6:a03:2c1::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Tue, 22
 Dec 2026 18:36:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 50.45.236.54) smtp.mailfrom=aheadcomputing.com; dkim=none (message not
 signed) header.d=none;dmarc=fail action=none header.from=aheadcomputing.com;
Received-SPF: Fail (protection.outlook.com: domain of aheadcomputing.com does
 not designate 50.45.236.54 as permitted sender)
 receiver=protection.outlook.com; client-ip=50.45.236.54;
 helo=mail.aheadcomputing.com;
Received: from mail.aheadcomputing.com (50.45.236.54) by
 MW1PEPF00018891.mail.protection.outlook.com (10.167.249.168) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13
 via Frontend Transport; Tue, 22 Dec 2026 18:36:46 +0000
Received: from aheadcomputing.com (unknown [10.8.0.35])
	by mail.aheadcomputing.com (Postfix) with ESMTP id BF57E800C2;
	Tue, 22 Dec 2026 10:36:44 -0800 (PST)
From: "David E. Garcia Porras" <david.garcia@aheadcomputing.com>
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org,
	himanshu.chauhan@oss.qualcomm.com,
	ramiro.rubio@aheadcomputing.com,
	"David E . Garcia Porras" <david.garcia@aheadcomputing.com>
Subject: [PATCH v2 1/2] lib: sbi_ipi: Clear the interrupt before ipi_type in sbi_ipi_init()
Date: Tue, 22 Dec 2026 11:36:41 -0700
Message-ID: <20261222183642.2006248-1-david.garcia@aheadcomputing.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW1PEPF00018891:EE_|CH4PR22MB5815:EE_
X-MS-Office365-Filtering-Correlation-Id: 874aa8fe-8f77-494a-6b6d-08df605a88b2
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|18002099003|56012099006|11063799006|55112099003|10067099003|261022105027099003|261026121527099003|261022075727099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: 0dAkXx1WINwpfsyl9KdJbdo2EvdkN8no9F9bZJDtYdi67ExFQMkS7vMmGCMbKxOygU5oeiy7azd7nKPobRHWdWYUgOC3zAln54q4Wpq6XxezwS7rTYjW5WbBnZ/268RlJqlbOKrZiVGyOOLP9tpM5HPi2Z5KZqQYwag+Gud2XEqw8HFh4aShDj0QRk0Vl9fydULNmj1XSW7ecrwVKQkIdXZ7uexvdlESWUIdf7Yiw/jZ5KcbvhZ0C0KNGipABFCm5ARpYgimMWwAQHeEUMt+kfIDIWPYn8qRemVR+QjspIprJqpsG9AI/7dHVLSsnZzjOXL6KyoorOyRF0xxVoSZLI7m5simbT8njXY76MWfkdGiHLmrkeBQKyzaNf38NonTdlEm0kFokuvXHTgGxzva8ypV7NhPF24v/bMcRdpMIQGbzEuDpzJjd8l33c5GD3atINVv+9MmxBCOsst6zWEawWQNLL2MJdL1ErXOzMcoOlfllET9qdAq7R6kcE4New4o00+/VNKl4oqQ99viFD78cQFlhQskPuw1yE9gtk5302qUQPeiOjWnjV0TjmeZJVicEHHLpq5JLOI70MeMWgbHJ9aQm2jUFQSlgsKs4zavyQ+Tuzhb47YXU2mfPeUaAPhmcscTfUBhexarnApfsazSOOXosOIBFQcqr469GbMfjfJjUBexzzySc8/q8tMlJwzSMG/VrUi0ij14ODTxC/Hnww==
X-Forefront-Antispam-Report: CIP:50.45.236.54;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.aheadcomputing.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(18002099003)(56012099006)(11063799006)(55112099003)(10067099003)(261022105027099003)(261026121527099003)(261022075727099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261026140227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ZjSZ9LDwahACnxrMwno5hDdKTdk4TLu+0piQ57p3gZIx9JG5KpJXEtHoUOg27R0V2E/VQ91+71qkLnZOMCIk6LyObpg1l1/qtairRwHd6Nwslc6vja+3zL1cjTNUzW7M0+8XBR3rU3PbgVwAYHkDS7RBcHVbhsjW+KQXkxcvWM/Ke0lsLy2RJoPxwpv9rvpkGU2C1cwk0bwe0usLaNzKgZkrc+9ALdI2QZC3LLrLkaus8dQNpsiew+Yrv1zTeRAmh9BW9mY/4T9Q2MVPloqgMVrgUu/VY2ebSOKinijLOdDSaZajvaPpw8WYo8abv2P3ozU6bYg9fkBxJqfEedpzxLd4JQfe7khKfiH5N5H2IUNIeEl7P3JIL5sWuru9d0BCKtSom9V+2qDM0945BK8xMFjN4juKdBddy+ozMV1RLT2uO80JMHtdlFyYw5kpDWP7
X-OriginatorOrg: aheadcomputing.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 18:36:46.6443
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 874aa8fe-8f77-494a-6b6d-08df605a88b2
X-MS-Exchange-CrossTenant-Id: 53cf747c-7b8f-4d06-8b1e-b22383a3fabf
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53cf747c-7b8f-4d06-8b1e-b22383a3fabf;Ip=[50.45.236.54];Helo=[mail.aheadcomputing.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-MW1PEPF00018891.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR22MB5815
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_103856_573212_4A069890 
X-CRM114-Status: UNSURE (   9.54  )
X-CRM114-Notice: Please train this message.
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

sbi_ipi_init() clears ipi_type first and the pending interrupt second. If
another hart sets a bit in ipi_type and raises the IPI in between, the
interrupt is lost but the bit stays set.

sbi_ipi_send() raises an IPI only when ipi_type was zero, so later
senders never raise a new one. A remote fence sender then spins in
tlb_sync() until the target hart is stopped again.

Clear the interrupt first and then ipi_type, the same order that
sbi_ipi_process() uses. An IPI sent after the exchange keeps its
interrupt pending.

Tested on QEMU virt with 4 harts and debug delays to widen error window

Fixes: 07419ec84bc3 ("lib: sbi: Prevent redundant sbi_ipi_process")
Reported-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Signed-off-by: David E. Garcia Porras <david.garcia@aheadcomputing.com>
---
Changes in v2:
 - New patch.

 lib/sbi/sbi_ipi.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/lib/sbi/sbi_ipi.c b/lib/sbi/sbi_ipi.c
index b04a587..48b2630 100644
--- a/lib/sbi/sbi_ipi.c
+++ b/lib/sbi/sbi_ipi.c
@@ -383,10 +383,14 @@ int sbi_ipi_init(struct sbi_scratch *scratch, bool cold_boot)
 	}
 
 	ipi_data = sbi_scratch_offset_ptr(scratch, ipi_data_off);
-	ipi_data->ipi_type = 0x00;
 
-	/* Clear any pending IPIs for the current hart */
+	/*
+	 * Clear any pending IPIs for the current hart. Clear the interrupt
+	 * before ipi_type: an IPI sent in between must not leave ipi_type
+	 * set without a pending interrupt.
+	 */
 	sbi_ipi_raw_clear(true);
+	atomic_raw_xchg_ulong(&ipi_data->ipi_type, 0);
 
 	/* Enable software interrupts */
 	csr_set(CSR_MIE, MIP_MSIP);
-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
