Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F7A606A31A
	for <opensbi@archiver.kernel.org>; Wed,  2 Dec 2026 14:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HBA6C5nr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=Zm8MIbXa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8riTX8CMJTqShpynPCWb4/h+9bXrOTwn3NJ8gIWTV34=; b=HBA6C5nrtMp4e3tufy0TtdZyac
	Ogdtqk5Fkbc5JHNPCJdBW+6Sd2itxakr5pDxEbossreYvOd+T7ssDUjLVbbEZZZYSCDlajXkMiENV
	4GDR3HGpQJQBz0k0x9cLCW2lXQqJA1v2CmWdVdgEKNR9iVeJ9c+zNHuks4cTi0TfhDkFp7h6TOR6A
	+WGAa+A4JyE+DMJu4tazrGbKmx8LpGZ1Xm0dQ478F+HccnLTRY+BKEfoee360xDlGRYL6Oaoay1Z7
	8hH3haEG/AwQzz80G/vM0hwsbsnQtvEIuzB+IZWi1L5T+SVBZBOmqqDCpdToUVqTt9W1mijgbuOs+
	df1g+i3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlO8-0000000BlN0-0r2s;
	Wed, 02 Dec 2026 14:32:52 +0000
Received: from sender5-pp-o97.zoho.com ([165.173.182.97])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlO6-0000000BlLo-04Ig
	for opensbi@lists.infradead.org;
	Wed, 02 Dec 2026 14:32:51 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796221964; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=SUFTNIkaGdxRuzRAxYWuuVZqqTNUR5aqh5vp+G7OhI22UuAerR9kiMdiMHO4pMP+9wC3isu9T5ROmUTZs6a2ZiL067Lai5y2r+Fcyv+C26LS57aCYG4dIZqNsKd5P8t2p7ESxJlmvL7nsztoAEfAeyYtOCqwmd+IO3OlHQH1sx0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796221964; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=KMu3ju7CBN3hfDVEV8xCId79h95Y4V0p6QsXI7Eltw0=; 
	b=i/dc0/yEb3PhlbSBmM9xjizEeCkL4quAQG4NYpGK3eeDibhVrc2FiFJHCU266a3+Qf9x2mkVoS6ziV21oZIHI8ksQsJ6tBvkbvzRnK0pNHqt2DHLz8G6IIXG3iX/vmAB3XGp5MfW/ixFclmLU1HXtGiqS+pMqZB8HmUMQWhPx/s=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=zohomail.com;
	spf=pass  smtp.mailfrom=zhuxu_ran@zohomail.com;
	dmarc=pass header.from=<zhuxu_ran@zohomail.com>
DKIM-Signature: a=rsa-sha256; b=Zm8MIbXaueB2IA7I55kNqkk63yBRKjScn+9TWS5xenK0BG4ue5KBeWDO4+0RjGTC0RD2dZ86HDQ/t7AAuDRMz7BIckxUISM4DNuD6WTv/QE6KrhKGJS4mQnsFvLJSn1JPglf2P3B8TOMdKxLGW8bWl65ZqaTukmIZbEhm4IyC0s=; c=relaxed/relaxed; s=zm2022; d=zohomail.com; v=1; bh=KMu3ju7CBN3hfDVEV8xCId79h95Y4V0p6QsXI7Eltw0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796221956866795.4054797274695;
	Wed, 2 Dec 2026 06:32:36 -0800 (PST)
From: Zhuxu Ran <zhuxu_ran@zohomail.com>
Date: Wed, 02 Dec 2026 22:30:34 +0800
Subject: [PATCH 2/4] lib: utils/timer: mtimer: add Nuclei UX900 compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-dr1v90-non-cacheable-wip-v1-2-f0b131e4a207@zohomail.com>
References: <20261202-dr1v90-non-cacheable-wip-v1-0-f0b131e4a207@zohomail.com>
In-Reply-To: <20261202-dr1v90-non-cacheable-wip-v1-0-f0b131e4a207@zohomail.com>
To: opensbi@lists.infradead.org
Cc: Zhuxu Ran <zhuxu_ran@zohomail.com>
X-Mailer: b4 0.15.2
Feedback-ID: zu080112274eacf4d51c4cbb7a1239d36d00007ee934daa5850bf497ae2e83cd93916657a4538019e0a85404:ZohoMail
X-Zoho-CM-AccountID: 475a6e82b6074d1cdb8624e432e1257a5f0812bb6089f487c4846d9f660201e2
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_063250_137402_41756771 
X-CRM114-Status: UNSURE (   7.73  )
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
specification. Add the compatible string and quirks for its MTIMER part,
which only support aligned read and write access with WORD size [1].

Link: https://www.nucleisys.com/upload/files/doc/Nuclei_RISC-V_ISA_Spec.pdf [1]

Signed-off-by: Zhuxu Ran <zhuxu_ran@zohomail.com>
---
 lib/utils/timer/fdt_timer_mtimer.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/utils/timer/fdt_timer_mtimer.c b/lib/utils/timer/fdt_timer_mtimer.c
index d5520fad..12cb872f 100644
--- a/lib/utils/timer/fdt_timer_mtimer.c
+++ b/lib/utils/timer/fdt_timer_mtimer.c
@@ -156,6 +156,10 @@ static const struct timer_mtimer_quirks thead_aclint_quirks = {
 	.has_64bit_mmio		= false,
 };
 
+static const struct timer_mtimer_quirks nuclei_aclint_quirks = {
+	.has_64bit_mmio		= false,
+};
+
 static const struct fdt_match timer_mtimer_match[] = {
 	{ .compatible = "mips,p8700-aclint-mtimer" },
 	{ .compatible = "riscv,clint0", .data = &sifive_clint_quirks },
@@ -164,6 +168,8 @@ static const struct fdt_match timer_mtimer_match[] = {
 	{ .compatible = "thead,c900-clint", .data = &thead_clint_quirks },
 	{ .compatible = "thead,c900-aclint-mtimer",
 	  .data = &thead_aclint_quirks },
+	{ .compatible = "nuclei,ux900-aclint-mtimer",
+	  .data = &nuclei_aclint_quirks },
 	{ .compatible = "riscv,aclint-mtimer" },
 	{ },
 };

-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
