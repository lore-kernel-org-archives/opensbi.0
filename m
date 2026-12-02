Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B70606A33A
	for <opensbi@archiver.kernel.org>; Wed,  2 Dec 2026 14:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b4zhxeI5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=Br/veTEJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ea8ulMlVgllOHDjqEnwTf/vwhIrGf2f3KeSR583V5Tc=; b=b4zhxeI5b5dK8jKsqBHKoXXV5b
	pvRyCPrf0W7K2vemnaetgH5xDvXpbr6y4yXnUKruAxrYlRb2z312acSCmtEe7S2l1H5jb7hWDJVTl
	//g0VNKsPbBkFPROfcRooOQvqarJvCQNxQXL1ADwlYTSI7nPS+PY/j9gtCFbWtvO5AAoysF5HeOWC
	PS//NC/71ASEwYlb1z1TSJLptEcEarWdOTsQhLgZDhijcw3B8dQxr4Gt6QQF1bYxM9LcQCBRKvems
	uvAOXUgkQgOXPh+dtI/sqNRhZKneAUIyKfD5jT4cVE/9MfHR5LvmbzFufm9eK6uRGgrGxSRH283t5
	O5a9CAPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlO3-0000000BlKO-07k7;
	Wed, 02 Dec 2026 14:32:47 +0000
Received: from sender5-pp-o97.zoho.com ([165.173.182.97])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlO0-0000000BlJW-3SX2
	for opensbi@lists.infradead.org;
	Wed, 02 Dec 2026 14:32:46 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796221960; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=H+OTrtFa4bTph6m9c6JIx9Gzz65xN3/c3QJwmaqFCRUydROmM345QySry1fBqexpUQPsPcMKQEgY3nsjjUzaVZF3pvK0+4dqCuVhTFiFo6hux+r7iD68Fa7IdJUy0UaKFEwWOfkLuNv1acASvttDZDqYfRold9BLAD6R4mkUM+o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796221960; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Jc7IAe66onaMltDRKcWoICMA1OstWbLGax1BDwwl3Ck=; 
	b=W96JpqiQChALS+2AkgObppFoz5z5UuvuSkU8Hni8doC9UEjlJZqcYYI/I9CMTE591G/4wXTlHEHkLxkCIjuwINv1LLXqXhw2O35ju0HRWC7t0uX6FmQyN7qCi0n27PcMTSSukcguqHum1p0e80fWNKIm6QiLhD+NKKVb04MtK14=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=zohomail.com;
	spf=pass  smtp.mailfrom=zhuxu_ran@zohomail.com;
	dmarc=pass header.from=<zhuxu_ran@zohomail.com>
DKIM-Signature: a=rsa-sha256; b=Br/veTEJbzz+vLze0o+O4w04DXeOyowfovaEjPQCYyvQwAokimyjKTylVoRhvPKMp65IqJ+qt3fq9n3Hc194xmLyB8XVqMyijbhqGy+UgZTWN15jf/7kwyfF1KlkHUMZnK5Fa9lKgTNeAzbe2g5x7zlOKVqvGzEwHs/tu+xZAAM=; c=relaxed/relaxed; s=zm2022; d=zohomail.com; v=1; bh=Jc7IAe66onaMltDRKcWoICMA1OstWbLGax1BDwwl3Ck=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796221955239950.6696795776422;
	Wed, 2 Dec 2026 06:32:35 -0800 (PST)
From: Zhuxu Ran <zhuxu_ran@zohomail.com>
Date: Wed, 02 Dec 2026 22:30:33 +0800
Subject: [PATCH 1/4] lib: utils/ipi: mswi: add Nuclei UX900 compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-dr1v90-non-cacheable-wip-v1-1-f0b131e4a207@zohomail.com>
References: <20261202-dr1v90-non-cacheable-wip-v1-0-f0b131e4a207@zohomail.com>
In-Reply-To: <20261202-dr1v90-non-cacheable-wip-v1-0-f0b131e4a207@zohomail.com>
To: opensbi@lists.infradead.org
Cc: Zhuxu Ran <zhuxu_ran@zohomail.com>
X-Mailer: b4 0.15.2
Feedback-ID: zu080112278067c10501798ca22dbf155d0000733877c0e9cf677d91c1a867002f655d59ea24248ab4dbcb71:ZohoMail
X-Zoho-CM-AccountID: 475a6e82b6074d1cdb8624e432e1257a5f0812bb6089f487c4846d9f660201e2
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_063245_027695_E2F99C36 
X-CRM114-Status: UNSURE (   7.52  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The timer unit in the Nuclei UX900 is compliant with the ACLINT
specification. Add the compatible string for its MSWI part.

Signed-off-by: Zhuxu Ran <zhuxu_ran@zohomail.com>
---
 lib/utils/ipi/fdt_ipi_mswi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/utils/ipi/fdt_ipi_mswi.c b/lib/utils/ipi/fdt_ipi_mswi.c
index 6d8f6bf3..f0ce04af 100644
--- a/lib/utils/ipi/fdt_ipi_mswi.c
+++ b/lib/utils/ipi/fdt_ipi_mswi.c
@@ -58,6 +58,7 @@ static const struct fdt_match ipi_mswi_match[] = {
 	{ .compatible = "thead,c900-clint", .data = &clint_offset },
 	{ .compatible = "thead,c900-aclint-mswi" },
 	{ .compatible = "mips,p8700-aclint-mswi" },
+	{ .compatible = "nuclei,ux900-aclint-mswi" },
 	{ .compatible = "riscv,aclint-mswi" },
 	{ },
 };

-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
