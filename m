Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5BD3606A31A
	for <opensbi@archiver.kernel.org>; Wed,  2 Dec 2026 14:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TbSvKx3u;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=TI5yedyd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=TrsRRZIIGUOO5Po8q1zTTivp8NIdsY3V6+9UcRvCXzk=; b=TbSvKx3uZbETL++B0RhlXC0D+/
	4MwqyuZihlLbbmxLoe9j3AbBkrXDCtL3tqBM0ILkZM1XBTPLJDYfLS0CKg2MfVkaSpPM7f+r2I4OB
	keiNrpa0xcOI9otKT1WuCFh3rBlwsBnqDWZQ2coB7Y0e5cfOrCvzOyVacwUGJh4QJcv4pa0zWLT7J
	9SpoWEkcZRdwFUfMmfnP3sTfQyBUBk7XjcwKULOru4koLbm1kr+gscrfm/xwmKSeC5l9H91uxpdZL
	yDuDpOdds1nPYMnjzgCcZQIK1GKPkXh27lPfBnOKSwiKeRp6mSthlGDqUr6VKvyPt4GUFdL6orAIF
	aBWqkS3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlNz-0000000BlJK-414l;
	Wed, 02 Dec 2026 14:32:43 +0000
Received: from sender5-pp-o96.zoho.com ([165.173.182.96])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlNx-0000000BlJ0-2pt9
	for opensbi@lists.infradead.org;
	Wed, 02 Dec 2026 14:32:43 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796221957; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=M02PbncNQSYEQAiN9h1NfcHzSrMrpenScS01bKup92uRQ7kBxXth+2QDXLf/82d59JS6ouwS+K5JhRUEU/sNANO/vmUvV3LaWckifV5z/j30Gec+n5uVEtH/yLGIwEvH/Nec78vJltvpyCYaFyR3no6kZVdWUyo+4W3Xi+5MEtg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796221957; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=/eJyMo/WYPB+FJIvpshtVYu5hARf8eKso6OcRr1mZu4=; 
	b=RXoEwIZyTCCPFBg8IuABcyyPdhqeJubFheydTmTQsuuQ5JaSXUtWdlxmLnDXe/gZUo9e6WMDojCkDxTViJMkV5+nH7S9yzS/t7Ng9Qc6+9kNNRojhhLOkEklkXFUn8sDX24IebWqx2Txkv1KL3XSinkawN+ZODwmnDTneWE2PdE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=zohomail.com;
	spf=pass  smtp.mailfrom=zhuxu_ran@zohomail.com;
	dmarc=pass header.from=<zhuxu_ran@zohomail.com>
DKIM-Signature: a=rsa-sha256; b=TI5yedyd0Ld0HEk4DUPK8yHCg0S/C40FF9iF2b7zuDm7Fvx7Sno2M4uVUGanXlEzHKpAMTM+KqYm5npp2ZEVsP5tbswgPR19UiaV3QCENMmMy39HweRX6J3WA4qv5s6NuwOHdOlN7/Ndtxxr09OLAfKP8GmJw8u8ODKGpoR/WQc=; c=relaxed/relaxed; s=zm2022; d=zohomail.com; v=1; bh=/eJyMo/WYPB+FJIvpshtVYu5hARf8eKso6OcRr1mZu4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796221953125209.52623613909077;
	Wed, 2 Dec 2026 06:32:33 -0800 (PST)
From: Zhuxu Ran <zhuxu_ran@zohomail.com>
Subject: [PATCH 0/4] platform: generic: anlogic: add DR1V90 support
Date: Wed, 02 Dec 2026 22:30:32 +0800
Message-Id: <20261202-dr1v90-non-cacheable-wip-v1-0-f0b131e4a207@zohomail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqDMBSE4VeRs+6BxIqkvop0kcSxnlKiJF4K4
 rsb283At5h/p4QoSNQUO0WskmQMGfpWkB9seIGly6ZSlbXOw13U60NxGAN76wdY9wFvMrEx6E1
 VK+XuFeX7FNHL95dun3+nxb3h56tHx3ECqxH5oXwAAAA=
X-Change-ID: 20261202-dr1v90-non-cacheable-wip-88ef84600b34
To: opensbi@lists.infradead.org
Cc: Zhuxu Ran <zhuxu_ran@zohomail.com>
X-Mailer: b4 0.15.2
Feedback-ID: zu08011227a562dfe6a9730e094751065f00004cc54592f1246d0c8993575fd30d0f9920b9318af8baed33e5:ZohoMail
X-Zoho-CM-AccountID: 475a6e82b6074d1cdb8624e432e1257a5f0812bb6089f487c4846d9f660201e2
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_063241_794974_7249EF99 
X-CRM114-Status: UNSURE (   5.08  )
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

This series adds initial support for the Anlogic DR1V90 SoC (based on
the Nuclei UX900 64-bit RISC-V core):

- Nuclei UX900 ACLINT compatible strings, cache and PMA CSR definitions
- Clock source, L1 cache, and S/U-mode CCM initialization
- Non-cacheable DMA PMA setup from device tree reserved-memory nodes
- Anlogic DR1V90 platform support and M-mode PMP region merging

Tested on the Milianke MLKPAI-FS01 board in both fw_jump and fw_dynamic
modes with U-Boot and Linux, including coherent non-cacheable DMA and
streaming DMA tests.

Signed-off-by: Zhuxu Ran <zhuxu_ran@zohomail.com>
---
Zhuxu Ran (4):
      lib: utils/ipi: mswi: add Nuclei UX900 compatible
      lib: utils/timer: mtimer: add Nuclei UX900 compatible
      platform: generic: nuclei: Add cache and PMA CSRs definitions
      platform: generic: anlogic: Add DR1V90

 lib/utils/ipi/fdt_ipi_mswi.c             |   1 +
 lib/utils/timer/fdt_timer_mtimer.c       |   6 +
 platform/generic/Kconfig                 |   4 +
 platform/generic/anlogic/dr1v90.c        | 402 +++++++++++++++++++++++++++++++
 platform/generic/anlogic/objects.mk      |   8 +
 platform/generic/configs/defconfig       |   1 +
 platform/generic/include/nuclei/nuclei.h |  65 +++++
 7 files changed, 487 insertions(+)
---
base-commit: d0139edf3168bb63df9b2a499e9031a1a8edd65e
change-id: 20261202-dr1v90-non-cacheable-wip-88ef84600b34

Best regards,
--  
Zhuxu Ran <zhuxu_ran@zohomail.com>


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
