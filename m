Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6DE606A31D
	for <opensbi@archiver.kernel.org>; Sun, 13 Dec 2026 06:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LE/G7lxr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=QhJVnfLZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pCVeLZk7apCgemo7aGSKVy4W7nGjdiQmyFzo488GRjo=; b=LE/G7lxr7VC7/7vdFUkv4oKJqp
	ksRi4GeXunw50CDOSn1nTBELZbJcGjuu1g2sJCz5OImPBMjdJaoLhr4wQmpLuxZWDGkZL9w8tx3sh
	3L/3hj9qmDIFMnP/NdOEeR1zwxmtSbR4Zafy9jzsMqKjgLw/263orbzL4CaFOJhUFHTPny7wPYy99
	aKyH5VwwJRi0lBUhdZeVkhc9KY0lnK3ktj7N7BwfJTygU3aSeGkogQ884PnXmffwamt5jE73nzVo1
	tyaenLl7ut4VpHZWk7bqD7wF2hk8va/BvDSoWD8Y1kzQY00hx5C/iwJOYIi17ZZzTtE7KRYe9FYdt
	BXKDjeTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcdFO-000000041R4-1eoO;
	Sun, 13 Dec 2026 06:39:50 +0000
Received: from sender6-pp-o94.zoho.com ([165.173.180.94])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcdFL-000000041QX-3sdU
	for opensbi@lists.infradead.org;
	Sun, 13 Dec 2026 06:39:49 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797143977; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=MA8SSlH3/yHOQ8aFe0MXTYNyBwUQtIS+hn4LvBVpPsBZA8CqQpxnTLn7cflaLKsTKtmb0AaxLsBbrib56ZoN0uo06aPOM8BcLoXiVExU1nRLYQK9xLi9sNo8+DwK12EvyjeFLXOvSNBSr/DozAmaQjptoMx/d05lyKDhWS0PdB0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797143977; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=JHDSretR6WffpOuw19drMldnZrpX612djQtxXZ59JEo=; 
	b=gaD4CnSm4u1LppQgksmuMjeadBBlE3JL1th3KBrjF9KVltBfYr9hFFg088AXu1m7bLbgCXTPXl0qPLUtEN1YjgzdHRUXKhwtyStyQha3aqfnusKsm7zqWJcwdrH6CT3l79mfALgox6+STPv+kTG2g/v9UsOw9QP5wrKZRjTlSHw=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=zohomail.com;
	spf=pass  smtp.mailfrom=zhuxu_ran@zohomail.com;
	dmarc=pass header.from=<zhuxu_ran@zohomail.com>
DKIM-Signature: a=rsa-sha256; b=QhJVnfLZKkDrBmhxJKyPFv2Nsfh5ROSdNUljz6EiXdd4Zm++rql67u9u08CQoVmDccuEvxAhZxt9j/cU4U8q4dRNbx6gikqzfBtIjY6Li7vJ9LgsZoVulkwV4PEiaFSM8aHWsVPXWZx7T3RP6iVR4nuSOJOe5oyDfFHMLTDYZ4Q=; c=relaxed/relaxed; s=zm2022; d=zohomail.com; v=1; bh=JHDSretR6WffpOuw19drMldnZrpX612djQtxXZ59JEo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797143974523608.3523613541792;
	Sat, 12 Dec 2026 22:39:34 -0800 (PST)
From: Zhuxu Ran <zhuxu_ran@zohomail.com>
Date: Sun, 13 Dec 2026 14:38:57 +0800
Subject: [PATCH v2 2/5] lib: utils/timer: mtimer: add Nuclei UX900
 compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261213-dr1v90-non-cacheable-wip-v2-2-76fa0bb1b4b7@zohomail.com>
References: <20261213-dr1v90-non-cacheable-wip-v2-0-76fa0bb1b4b7@zohomail.com>
In-Reply-To: <20261213-dr1v90-non-cacheable-wip-v2-0-76fa0bb1b4b7@zohomail.com>
To: opensbi@lists.infradead.org
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, 
 Zhuxu Ran <zhuxu_ran@zohomail.com>
X-Mailer: b4 0.15.2
Feedback-ID: zu08011227461be48f5d7ff69f7b32da0100001d2ee4b0d11325a7546a3b5922b6805680e5e821d88f442ac1:ZohoMail
X-Zoho-CM-AccountID: 475a6e82b6074d1cdb8624e432e1257a5f0812bb6089f487c4846d9f660201e2
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_223948_044066_F3075365 
X-CRM114-Status: UNSURE (   7.18  )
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
specification. Add the compatible string and quirks for its MTIMER part,
which only support aligned read and write access with WORD size [1].

Link: https://www.nucleisys.com/upload/files/doc/Nuclei_RISC-V_ISA_Spec.pdf [1]
Signed-off-by: Zhuxu Ran <zhuxu_ran@zohomail.com>
---
 lib/utils/timer/fdt_timer_mtimer.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/utils/timer/fdt_timer_mtimer.c b/lib/utils/timer/fdt_timer_mtimer.c
index d5520fad..759248fc 100644
--- a/lib/utils/timer/fdt_timer_mtimer.c
+++ b/lib/utils/timer/fdt_timer_mtimer.c
@@ -156,8 +156,14 @@ static const struct timer_mtimer_quirks thead_aclint_quirks = {
 	.has_64bit_mmio		= false,
 };
 
+static const struct timer_mtimer_quirks nuclei_aclint_quirks = {
+	.has_64bit_mmio		= false,
+};
+
 static const struct fdt_match timer_mtimer_match[] = {
 	{ .compatible = "mips,p8700-aclint-mtimer" },
+	{ .compatible = "nuclei,ux900-aclint-mtimer",
+	  .data = &nuclei_aclint_quirks },
 	{ .compatible = "riscv,clint0", .data = &sifive_clint_quirks },
 	{ .compatible = "sifive,clint0", .data = &sifive_clint_quirks },
 	{ .compatible = "sifive,clint2", .data = &sifive_clint_quirks },

-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
