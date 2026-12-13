Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA5E606A327
	for <opensbi@archiver.kernel.org>; Sun, 13 Dec 2026 06:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cv3ReIBE;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=fwjCV54D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=O1st2jtp3byyxRlrsTk9lOTVL6ZFc/UVQe02tAHe5Wo=; b=cv3ReIBEr3a9OV1G9riHBJ5jUS
	jZeXBlHVSWzIAUkb6VSa6zbF141YADd/b0u9XoiZIjKJBMNOAUwcr3JbgKebWBStsUE6BWIK9Y3ho
	SV6StYej7ZtpbyxOHPvCoPPhlqilqYweLIE5yk7Eu4Pspo+5TSrWUOCygDdtpv1Z1plhANCVT09jE
	9d8xcUmcmlMn1CoiAj7nwiANIibJfbwl2oRMdcj5b2cVpo/AxDx4G+V0GVoznW5UHO+rkZ5E/OP2m
	tj0NRhQnES0lADCPA9wx3yaaamD+YEUkBtTnhP4mZiiFqiXt2oisqgLNyV/wxfQkUqNFcZPwPTQvY
	tKxV5nNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcdFI-000000041PT-0hwx;
	Sun, 13 Dec 2026 06:39:44 +0000
Received: from sender5-pp-o94.zoho.com ([165.173.182.94])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcdFE-000000041P6-2inv
	for opensbi@lists.infradead.org;
	Sun, 13 Dec 2026 06:39:42 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797143972; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=cPqFzBIGDMA05ktPDJ41abctOOQHYY3IRNunNElJiaUSbhwRhiESgwE01mLjjT3XLjju0sMnsrPjbuuReC6/De7CcbM8TWb7ymwseKvOg8uAChQWVoU4E1kg26+NQe+BVDOSkGmmc9R15rtmuAaEHIJxR1Cft5rMaaze4vxA3H8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797143972; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=QPOVsHiOVFxQe04kblJvEohmh9Qz/5lDRo/oVecO1Jw=; 
	b=fDR081SLDAjASErq41A+GXJ4xfLMjM4hnl5xCt5Kxyg3XAggYxJY/YpTpRVdVAdZl2t0CxTWt+jxU7XOYqGshxCpQwU7II0Sg5OamxWSM1Qq8hnJQZmri/gIUCk2y3F8HeFaK7k7bAE4Fm0ta0cTw4cfeeJbEjKJehiBWE5pcBo=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=zohomail.com;
	spf=pass  smtp.mailfrom=zhuxu_ran@zohomail.com;
	dmarc=pass header.from=<zhuxu_ran@zohomail.com>
DKIM-Signature: a=rsa-sha256; b=fwjCV54DaOiW7PQqpLShXdNrtmtgAy7YCwoNF4RKsA7l9IQN4V271sO++Nnteybl/XZr77XaJ4YJ/w0O1u5mMBj+nmkc0k5d+k4i5uKxSvO6SS8LxyE67q038Rcg64TL0yhnUYtftIm+kegDp4ZmsTS7RpSIgYu6D0ZKsla74Co=; c=relaxed/relaxed; s=zm2022; d=zohomail.com; v=1; bh=QPOVsHiOVFxQe04kblJvEohmh9Qz/5lDRo/oVecO1Jw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797143970777260.6103604522442;
	Sat, 12 Dec 2026 22:39:30 -0800 (PST)
From: Zhuxu Ran <zhuxu_ran@zohomail.com>
Subject: [PATCH v2 0/5] platform: generic: anlogic: Add DR1V90 support
Date: Sun, 13 Dec 2026 14:38:55 +0800
Message-Id: <20261213-dr1v90-non-cacheable-wip-v2-0-76fa0bb1b4b7@zohomail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NTQ6CMBSEr0K69pm2EERX3sOwaMvDPoMtabH+E
 O5uwQu4meRLZuabWcRAGNmpmFnARJG8yyB3BTNWuSsCdZmZ5LIWOaALIh05OO/AKGNR6QHhSSM
 0DfZNVXOuy4rl+Riwp9d2fWl/HB/6hmZa/9aGpTj58N7cSay9PzRJAIeea1EKrJTkh/PHW39XN
 OyNv7N2WZYv9ozVttUAAAA=
X-Change-ID: 20261202-dr1v90-non-cacheable-wip-88ef84600b34
To: opensbi@lists.infradead.org
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, 
 Zhuxu Ran <zhuxu_ran@zohomail.com>
X-Mailer: b4 0.15.2
Feedback-ID: zu08011227803da37ffc9a605671a6798b00005521313da2c04f479ff19f5807a19e812bbd1f2bd2f74938ea:ZohoMail
X-Zoho-CM-AccountID: 475a6e82b6074d1cdb8624e432e1257a5f0812bb6089f487c4846d9f660201e2
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_223940_803097_1ABE64B3 
X-CRM114-Status: UNSURE (   8.42  )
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

Add initial OpenSBI support for the Anlogic DR1V90 FPSoC, which
integrates a Nuclei UX900 RISC-V core. Support the UX900 ACLINT
devices, initialize the DR1V90 timer clock and caches, and configure
non-cacheable DMA pools from the boot device tree.

The DR1V90 has eight PMP entries per hart. To stay within that limit,
merge the machine-mode ACLINT MMIO ranges and use a single PMP entry
for the OpenSBI firmware.

Tested on a Milianke MLKPAI-FS01 booting Linux via U-Boot. The PL330
coherent DMA test passed using the reserved non-cacheable pool, and
the streaming DMA test passed using dmatest.

Signed-off-by: Zhuxu Ran <zhuxu_ran@zohomail.com>
---
Changes in v2:
- Move MATTRI configuration into a shared Nuclei PMA driver and
  select it from the DR1V90 platform.
- Use CSR number tables and limit accesses to the two MATTRI entries
  confirmed on DR1V90 hardware.
- Remove the software check for overlapping MATTRI regions.
- Select the timer clock source before initializing the ACLINT timer
  and configure PMA and caches during cold boot in early_init.
- Drop the barriers around cache enablement and restrict CCM access
  to S-mode.
- Link to v1: https://patch.msgid.link/20261202-dr1v90-non-cacheable-wip-v1-0-f0b131e4a207@zohomail.com

---
Zhuxu Ran (5):
      lib: utils/ipi: mswi: add Nuclei UX900 compatible
      lib: utils/timer: mtimer: add Nuclei UX900 compatible
      platform: generic: nuclei: Add cache and PMA CSRs definitions
      platform: generic: nuclei: Add MATTRI PMA support
      platform: generic: anlogic: Add DR1V90 support

 lib/utils/ipi/fdt_ipi_mswi.c                 |   1 +
 lib/utils/timer/fdt_timer_mtimer.c           |   6 ++
 platform/generic/Kconfig                     |   6 ++
 platform/generic/anlogic/dr1v90.c            |  97 ++++++++++++++++++++++++
 platform/generic/anlogic/objects.mk          |   8 ++
 platform/generic/configs/defconfig           |   1 +
 platform/generic/include/nuclei/nuclei.h     |  53 +++++++++++++
 platform/generic/include/nuclei/nuclei_pma.h |  11 +++
 platform/generic/nuclei/Kconfig              |   9 +++
 platform/generic/nuclei/nuclei_pma.c         | 107 +++++++++++++++++++++++++++
 platform/generic/nuclei/objects.mk           |   7 ++
 11 files changed, 306 insertions(+)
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
