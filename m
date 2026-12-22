Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D63C8606A31A
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 18:02:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sqETwx0J;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aheadcomputing.com header.i=@aheadcomputing.com header.a=rsa-sha256 header.s=selector1 header.b=LdgIUOh8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hO5G8OVnJOeVldcMGw0BofFjSLT0UebThSI7i5RE+EQ=; b=sqETwx0JIqXYqwt5V405Gj4ucu
	Jh4NpTz7i7PvyBKPmLiAexUoIbTB0RZg+nyPMfLqbKU6tayV8LP9w0AWu8eMeNcUvl/xUtZDuM10v
	2cDdDy5CyVQKMbt3zV67E8rbwcLLb3sVAo922Htyc6/EOD/54dJan+zIIeehvtbAQ/FpP6pk7Cwaw
	BzkhHSRzXyKRLwL1csVPlp3wjOym0XvgXcD6zzB4feMuh6Kqp3aZW2zDkjSRHC+Nqm1Qi6ro4r95A
	GYhyOj1UQf0685v6HVJGBFIRAkub/oOok8zeXqkh+SIGIWhMBNtMv2NILp0I/yJKgrM0zG3oapfeG
	WvTEVxXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg4BW-0000000BHKz-2NgM;
	Tue, 22 Dec 2026 18:02:02 +0000
Received: from mail-southcentralusazlp170120001.outbound.protection.outlook.com ([2a01:111:f403:c10d::1] helo=SN4PR2101CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg4BU-0000000BHKA-11Sl
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 18:02:01 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vd/RMBxXjRJHVcibJl0qM2MShqYfcr5PcopHn260htTdlxEc1uuqGqfJuR+mSGZN0njz1xmTUAVQySKURfTjeQ96e7gd4vSqquk64jShvzp1aua3Pk/1WiITOGO0i/78ABA/ivrrVg0kY6F/4oHPIkvZYdcWigvSx0OjORgWc2GiEr3bCSHDgLi41kpb2xIpdBSUWD1QjPOgWE9IoDfmxySu8BfywSTIbU7i2WOIuE+0C/z/oIhLvG6JO+cHrzvjFwr6vE4bpPZ+LqjRrMyTwyBsdArSQVHfmHFna55skNFXNWPTZ0X4Wbycyq5rzfP6goSuOvHddBtZF1NCjxjmbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k2JrbvR1u2k+bNjHqSOJxqZMJOWu2kLgwCsCHdntzbM=;
 b=KR0EK3lPbTV0SYqZ3q6OuHkcit1J9U6PqJnfFiI+Mc8/09XB7wwHwjIx6fDigc6yGf+D3DrEt2tiBhEINGZxdjYQ3E5DH7Yc5i+0+sQXCBlFFI8Qoj/3GTW+b2FngB79h9NrwZUYQbnPDjRemH6zg9gkMuWjqmPgJ51QEAu7VOb/86vpeBHKE73I5+xiz+bWpan3JQVN9vjEtQ3bAJIOl6GSLrDfP6I9If3pr6h1E5+MHlguni17OpykxZFFqnylZD6pBmz4Pt1xmHfgunUAgp1ndq/rl5KzAnXoaaEQAA3HxvDobcKjnq9oQkume+CGmLDOlIdpHKpPrS2B+WXsjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 50.45.236.54) smtp.rcpttodomain=aheadcomputing.com
 smtp.mailfrom=aheadcomputing.com; dmarc=fail (p=none sp=none pct=100)
 action=none header.from=aheadcomputing.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aheadcomputing.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k2JrbvR1u2k+bNjHqSOJxqZMJOWu2kLgwCsCHdntzbM=;
 b=LdgIUOh8j8E1eI7wP885ywjKwwv1I8oYIf0b5yUkNF4QGV1zfmbSrOESFKnYdye5qLo1iMISeBaviv5t2K+j/V11SjrCFBibmMe0ObSm8hTm2b6Jkx95I/9R8TEOfyK1Toozlr1zT71cqzWv1/Sz0BueWe0NvyghhGj3X0NtIHlcMAZPgfh1xpTGE6TRQUk/RI5W9NYE4iYM+n+QRkWae06LFqBwM+biORBTLE3Jq4Xnz8/Og3ycR5ay37+mB7L03Fi0V9urUGk4qde4QdQ80reQDKZjcmMKvTTuKC1ho1xQ8Z/PCRVt6DFc+VRkjgj7mx+cCxP01C4z41L0FjvSEA==
Received: from PH7PR02CA0023.namprd02.prod.outlook.com (2603:10b6:510:33d::30)
 by LV8PR22MB4456.namprd22.prod.outlook.com (2603:10b6:408:18e::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 18:01:54 +0000
Received: from PH1PEPF00062F24.namprd02.prod.outlook.com
 (2603:10b6:510:33d:cafe::73) by PH7PR02CA0023.outlook.office365.com
 (2603:10b6:510:33d::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 18:01:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 50.45.236.54) smtp.mailfrom=aheadcomputing.com; dkim=none (message not
 signed) header.d=none;dmarc=fail action=none header.from=aheadcomputing.com;
Received-SPF: Fail (protection.outlook.com: domain of aheadcomputing.com does
 not designate 50.45.236.54 as permitted sender)
 receiver=protection.outlook.com; client-ip=50.45.236.54;
 helo=mail.aheadcomputing.com;
Received: from mail.aheadcomputing.com (50.45.236.54) by
 PH1PEPF00062F24.mail.protection.outlook.com (10.167.243.53) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13
 via Frontend Transport; Tue, 22 Dec 2026 18:01:53 +0000
Received: from aheadcomputing.com (unknown [10.8.0.35])
	by mail.aheadcomputing.com (Postfix) with ESMTP id 2F105800C2;
	Tue, 22 Dec 2026 10:01:51 -0800 (PST)
From: "David E. Garcia Porras" <david.garcia@aheadcomputing.com>
To: himanshu.chauhan@oss.qualcomm.com
Cc: opensbi@lists.infradead.org,
	anup@brainfault.org,
	ramiro.rubio@aheadcomputing.com,
	"David E . Garcia Porras" <david.garcia@aheadcomputing.com>
Subject: Re: [PATCH] lib: sbi_tlb: Process pending requests on hart warm start
Date: Tue, 22 Dec 2026 11:01:49 -0700
Message-ID: <20261222180149.1920800-1-david.garcia@aheadcomputing.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayoPa-WdcMpAFIp5@hu-himchau-blr.qualcomm.com>
References: <ayoPa-WdcMpAFIp5@hu-himchau-blr.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F24:EE_|LV8PR22MB4456:EE_
X-MS-Office365-Filtering-Correlation-Id: 12ce6058-f0dc-4a99-b7d9-08df6055a927
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|56012099006|11063799006|55112099003|18002099003|22082099003|261026140227099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 01tnQ3QEXD31h0swtXuwaUnRNCW2B3fkd9t2XuUoddWNIkFg6gE2VOrHfBQ/eEm7FeCq6cDL6wZrsdbFsj10s45omYFnEeeCPB/93SqXiyeEWwelW8UeDGKf1gPLtRxPw95BdaRdU59+yj+hCrAEk9Lf95L+pXKqhjS9XpQ4hfu4DOMa/YokqkqYUn+2LM3CQZ/1wJpsQ1x1UZALvX+WLpcR/hICjbewf3nRYGBBGz5ypZdbXvmWWpRFkO9284LvV66ukeauxs8hd1QwMc+g3ULZL/nMjA1nO4eSdv8T/4iHtNudGCdQH7MSmvT7GDGsmT8uZrenD8PdLOLy0DteBnnorDvWXh+OqfTeh1+hvbm1O3FzBnUeXRY/L1MrPASVo88bDnBhFitBDOcyhthaOOMaPpIxRZMu7EunAtT49rLLAXC412dYhoPNlGdE/2io9wAtXlTh7rLS8lTpEyl4jZt6KfMzvDkFMY4d1HYIyJa04VxmiDaFv4VWJlSNayvt9IOhkvO9Q6A+xlQCxSebeXFutrrY+1Qhjq4GawFRfPbuT2zrAObArfSyna9QLCVgMvivOXiVaCi789BuTyVFInhn0ctwTXwVjLrydvwnZ4S+IT2h6CPkZhO4P3KMxNT4Zxh+fjJ4lpkCf1eDMqiiikxkjIVj5yz/BVJsIXUddHRSGDVsQxEsUP0fhFs8nbLLxheHQnCVJLUdyhpLfsw14A==
X-Forefront-Antispam-Report: CIP:50.45.236.54;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.aheadcomputing.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(56012099006)(11063799006)(55112099003)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ss0l5EjnJlV1N7lznxOmdXaihaPGdd7kJrgef4slYX4FlbBxrn+hTUsAujR3DHXJQhJ2zL13fMZLDuHzC1iBjh0Nc4lXELmNg+bDoSD6lLz3/ptn9O68RkR6LoD8atQ5z2AoTztdocHK5YA26MWQ1aIsZ9rYfCnIDzlIiluqoG97baqstDDhpk+lOfnkSrpDiytnu1cKnU0fB1RiP1DRLj/ASWWf0r39XfXlyb5Fk+Z7dInnNyOa4MLvM21QjSJRtbYQacFB+NMcNrdtDy8SW2mBBHSqqU+nEipCDCGWgwKapBUxb+kFK6lX4plQGydcPG8qehpcilA+q8O+aDRSQYrXLz5aa+ouGthIY7VCaZHpxpKrNueC4l1ky4b4mJIon24zcN9ZZBGaG16ORmgIchxt6DFJ9R4cCzwZG1RHI9MYrZ8Bk9AdBAVnnFctHPof
X-OriginatorOrg: aheadcomputing.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 18:01:53.5741
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 12ce6058-f0dc-4a99-b7d9-08df6055a927
X-MS-Exchange-CrossTenant-Id: 53cf747c-7b8f-4d06-8b1e-b22383a3fabf
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53cf747c-7b8f-4d06-8b1e-b22383a3fabf;Ip=[50.45.236.54];Helo=[mail.aheadcomputing.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-PH1PEPF00062F24.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR22MB4456
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_100200_318990_61BAC79C 
X-CRM114-Status: GOOD (  10.91  )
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Himanshu,

> This call drains the request but leaves the TLB event bit set. This
> bit is used by senders to see if IPI needs to be sent. If this bit is
> not clear CPU may never send IPI assuming it was sent before and wait
> for it forever.
>
> You should clear the TLB event bit also along with drainging the queue.
> regards
> Himanshu

Thanks for the review. sbi_ipi_init() runs before sbi_tlb_init() and
already sets ipi_type to 0, so the TLB bit is normally clear before the
drain.

However, you are right that it can be left set. sbi_ipi_init() clears
ipi_type before it calls sbi_ipi_raw_clear(). If a sender sets the bit
and raises the IPI between the two, the IPI is lost but the bit stays
set, so later senders never raise a new one.

I think the best place to fix this is sbi_ipi_init(): call
sbi_ipi_raw_clear() first and then clear ipi_type with an atomic
exchange, the same order sbi_ipi_process() uses. This covers all IPI
events, not only TLB. The TLB drain runs after that, so no queued
request is missed.

I will send a v2 patch set for both changes.

Regards,
David

-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
