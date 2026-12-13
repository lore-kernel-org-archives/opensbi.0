Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1CF606A31D
	for <opensbi@archiver.kernel.org>; Sun, 13 Dec 2026 06:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IQ4kp68v;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=Njc+lv6R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ea8ulMlVgllOHDjqEnwTf/vwhIrGf2f3KeSR583V5Tc=; b=IQ4kp68vI8Z5IL4J5GL2wAIukX
	D5l4SFSJU86JIEZY9taHtOrLRiEZ5yZqUX+4IpciAlzI0Q1dOQU8mPjg4enO3B42xiGo/53KpHmT3
	vKCBR66F4AH+ZyT1X5MzKLKkOsa+aZTyGLSkLfdG8MoXl0iKQFm0Kvu1yjs1z3UGroeAT9RPwqaJe
	9P1lsYWQ2I3MBmxkhPz19oYQ6dYoAOH7N9GACmsqjNWTmlhzyOdwPMv68fZtaYsNO8fTUbeldtARN
	eZv9TDH/Ta5tOZwtUL20PW3JBj6mtYBmhaA6ZD3KdZr46OnoUJmpsbXWiHtph96BseVjWt1rZQxKI
	qjGZ9IRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcdFK-000000041Pt-1FvC;
	Sun, 13 Dec 2026 06:39:46 +0000
Received: from sender6-pp-o94.zoho.com ([165.173.180.94])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcdFI-000000041PS-0jNA
	for opensbi@lists.infradead.org;
	Sun, 13 Dec 2026 06:39:45 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797143975; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=egdokJnIWS1KzSWZk2adH1S1ZKIwYD17NVd8rd4+LFQhPV23Iw/71ZIWcGLlgeOSquTFMPCsxJlkZkTRZA/gK4CLtOt2uG9yqT13LTOmgs+4z2/wmvxVSbP8q1y1iEphm/gENMK1V9lG3CfIEUiW27lDvMTJreO7fJPCPFJWwEo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797143975; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Jc7IAe66onaMltDRKcWoICMA1OstWbLGax1BDwwl3Ck=; 
	b=RFtvuKl3wQaqr9GR3cFTCy/baaK+2dfvOE5C5IOXUtn4xmlbJ/DdHZgkGnRtAjP776kpp3jvmBVY+PxKN6JZ7Xy3kN4Yv+1K2sWrkBGxjNg1bXZC9lr0sh9eAfPxdY6jPTCI88eAekSS5nKEA6YUFsojJvc7fdwzmtcXQP1CrYE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=zohomail.com;
	spf=pass  smtp.mailfrom=zhuxu_ran@zohomail.com;
	dmarc=pass header.from=<zhuxu_ran@zohomail.com>
DKIM-Signature: a=rsa-sha256; b=Njc+lv6RZYu+V79z988ftYOflvCwJHY4jUBOsXptnYSymWf7k2byZNnm4mj7xg3KPXmes/trP2Q246AzL3bLxzSOJZk87DM+MZZoxPI4cjrWRN3aGeE+yNJT3QoPyEgQvINFh6EpInjq8lW7JqfMafsffOBBuONGQ6bEwP9a39M=; c=relaxed/relaxed; s=zm2022; d=zohomail.com; v=1; bh=Jc7IAe66onaMltDRKcWoICMA1OstWbLGax1BDwwl3Ck=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797143972771137.8906248497276;
	Sat, 12 Dec 2026 22:39:32 -0800 (PST)
From: Zhuxu Ran <zhuxu_ran@zohomail.com>
Date: Sun, 13 Dec 2026 14:38:56 +0800
Subject: [PATCH v2 1/5] lib: utils/ipi: mswi: add Nuclei UX900 compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261213-dr1v90-non-cacheable-wip-v2-1-76fa0bb1b4b7@zohomail.com>
References: <20261213-dr1v90-non-cacheable-wip-v2-0-76fa0bb1b4b7@zohomail.com>
In-Reply-To: <20261213-dr1v90-non-cacheable-wip-v2-0-76fa0bb1b4b7@zohomail.com>
To: opensbi@lists.infradead.org
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, 
 Zhuxu Ran <zhuxu_ran@zohomail.com>
X-Mailer: b4 0.15.2
Feedback-ID: zu080112270392162fb95f95be7e36cbe5000021f453f5e9a456008e01f6dd21ff46f814dd0850ac8f3eea28:ZohoMail
X-Zoho-CM-AccountID: 475a6e82b6074d1cdb8624e432e1257a5f0812bb6089f487c4846d9f660201e2
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_223944_327978_B1ACDEDD 
X-CRM114-Status: UNSURE (   6.94  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
