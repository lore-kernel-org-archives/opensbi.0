Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1171B606A32A
	for <opensbi@archiver.kernel.org>; Sun, 27 Dec 2026 22:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p83ZD3hj;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=JIAgd4W8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=FePPzNB8zwSw3T8bo9u13p6es3g1O1/6mVZ4wf9q5Hg=; b=p83ZD3hjbH9ozVHdfDOmU6VfOm
	AruRXVg/ZrUMDejPZ+R2/TR+xn93XcAgNmAN4fw/0MdmBEaBRu4nllsJoX8Xoqxzn+Mw4MdHxrv4C
	4QnJI5QlG/N26QGpSD029NCEC6feP+MJ3y58g+oSQNYJmoO0NxehdTOlupCd6N515hIXojXO6RTXl
	UzYmd4E4u8IG5fSaBE3YoicLJEEybyeSqQMo/zBdyNQ0GJUkAZwltLQe0vT+ZZ5zS1LpmPzcn57ev
	qXjcSLIyESKqhAOji7xc14mQnCcGv1D1mxWaqatII9jSLFg4xuZKgAzyzJ2rWawDWm+eLpiY/52ME
	MZPGhWeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhx2M-00000001M4z-2n64;
	Sun, 27 Dec 2026 22:48:22 +0000
Received: from mail-dl1-x1232.google.com ([2607:f8b0:4864:20::1232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhx2J-00000001M4e-16tg
	for opensbi@lists.infradead.org;
	Sun, 27 Dec 2026 22:48:21 +0000
Received: by mail-dl1-x1232.google.com with SMTP id a92af1059eb24-1b5ffcf1681so6249497c88.1
        for <opensbi@lists.infradead.org>; Sun, 27 Dec 2026 14:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798411698; x=1799016498; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4bJ6+pjn5TElaDOerH5eJxz74NmqzyBWAgDIWwsgZW4=;
        b=JIAgd4W8SDqWt46GdYXD05YpsT7vwA5K0oteaH6V0G1HHjjTIF9TkF6JPpvdXQ6F4g
         OdvO6USD2Itk8Hh4qCmQrPquuGFLC4o+FnRynL3zZmZNoWD4FbUGjv9tQ4UnV1zpSsEP
         GUPVI39X4j7ojA1B8dEtVmwhDdmtRv1yjOryNXHiSgP4HILI3W3PKwSPPZlSlwt2Tell
         jRrgapQZpFaFOM3/b46iE7pL9yEtqke/+nFmrF8GQUkts34vpzyfAZu2yhSkhB+bPonF
         KwR0jHag5/HQqykXRk8O/s+qYo4j2dlcydjMhjpHm6OnDoUeH2SzkzZ9l0Y4PMLTnsMK
         UOpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411698; x=1799016498;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4bJ6+pjn5TElaDOerH5eJxz74NmqzyBWAgDIWwsgZW4=;
        b=lAQDBHzneZW/FNaq7LnIQWBZCHgLey3FnbbLei1PZkPWDXCuvLTz7VS7khFjmqsz04
         e/eN6M8fSDWZYEQmwfeK6MfaszMjY2PVsyjB/dh1sqtrUd2jj24iVlagXgm3VTkBXwR2
         sry+eWC+4fkd1vH5oOf7RotbykFaenutbWsCWUnBpXaAHYPRmjr73VbWRqCh7f1cOrPw
         PR2HHGQxfWsCC0xb5DlauG6yVInKVSR9qNURr/UpjdMLBZHTFhAIH2k/vQcLvlmtH0Qb
         h5H3bbp1xxnrmTEow7WAIeIPMrRsOxagJf204LNu0qTu4EsMEWWHwrhTvzyuIQjXUpBn
         KI3g==
X-Gm-Message-State: AB4q+uFqmOWd/j95gdq0MQzFoJdKJ6c1Yc82ZAfcCb2JZZBDxJMkqZeh
	C56chTq4SgwQpijfBpXs/d3VIuFosaubQ17OFBjBE8owKY6DsiTxHAvKbCSIQc/qUIG4cskTyza
	YjCWGMmX2kr9vlIIIgHfo8l+FdMoMQVPBk0hr/4buB8VU2yy693ypfpCQvJG0uKdkr/g7oAYHFt
	xG6LdkJjcga8FLGHcTfRimbZrIM5AwelGI/OtUHoNQKTuSvFYFoGoUkQ0=
X-Gm-Gg: AZFdTZeFQqRaguH3OmZOzL3u2zAv2icX6jYp+EkllzdL0yM7z+g0f/nZI5gVLYOVsps
	Trc1eMypmdEWxck5cgotpBDQHm+m9xnSLWAMTRYlN0BYgl16/kj9w4OKcJZ2sDVT2h6D9o8k6Ek
	l/UyYDp+gpGoDQAD/oX/TbSFQNjiGNgwTaFflRaUp7uWeNdw6bc9zfdotOeZxQjE6zWxxkpMMxh
	sXHOKaB4CEfGOE8us7PzK08K8JR0jVmtfkl6rbY0bXWiBES0LN51kZ8UFQ8n0YGGtzi/sl7FwW1
	jA4h3xlQzNbVQo1q3vDNRcHOInK5kW5XyBXg5+YI3Mi8smMNSDNyymw/H/oIkKvpnFl+CZUHxZ7
	J6K0Iuri5T/ANOvyqjwebvls+8hFpAsm660DlNp4MYP318NvLsPquzrIp6g8f0VsWIMqT2iWUF2
	LHM+2O/wS5RCv4wQYQouu980Qdl++cocbRyPLdiL95bla3jlrEt3VLSOshEwKC68LOqPe/vSrkF
	AC6diDbSZAu2driB5mYTuJr8pUcrtOk7Z5q8s+PJ5ET7uAEgieGtSS1ylRvEZfTcNVLxHG1oXG9
	B/6GJzs/d7Z/ju5+z9roG+cRnw2Tg0p+ETLf5I22RMVfZcCBdJfkqDYPa8qI3nVDzBx3W/dI
X-Received: by 2002:a05:701a:8162:20b0:1b7:743c:39bc with SMTP id a92af1059eb24-1c9b8f0cd0bmr16551809c88.14.1798411697601;
        Sun, 27 Dec 2026 14:48:17 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm89301957c88.11.2026.12.27.14.48.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:48:17 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH] treewide: Fix various typos
Date: Sun, 27 Dec 2026 14:48:13 -0800
Message-ID: <20261227224816.447937-1-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_144819_372240_426841AA 
X-CRM114-Status: GOOD (  23.78  )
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
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some of these were previously reported on GitHub, some found by
codespell, some found manually. Third party code is left alone.

Closes: https://github.com/riscv-software-src/opensbi/pull/295
Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 docs/doxygen.cfg                               | 2 +-
 firmware/fw_base.S                             | 6 +++---
 include/sbi/sbi_domain.h                       | 2 +-
 include/sbi/sbi_hsm.h                          | 4 ++--
 include/sbi/sbi_irqchip.h                      | 2 +-
 include/sbi/sbi_timer.h                        | 2 +-
 lib/sbi/sbi_hart_pmp.c                         | 2 +-
 lib/sbi/sbi_mpxy.c                             | 6 +++---
 lib/sbi/sbi_trap.c                             | 2 +-
 lib/utils/fdt/fdt_domain.c                     | 2 +-
 lib/utils/irqchip/imsic.c                      | 4 ++--
 lib/utils/mailbox/fdt_mailbox_rpmi_shmem.c     | 4 ++--
 lib/utils/mpxy/fdt_mpxy_rpmi.c                 | 2 +-
 lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c          | 2 +-
 platform/generic/include/thead/c9xx_encoding.h | 4 ++--
 platform/generic/mips/eyeq7h.c                 | 2 +-
 platform/generic/platform.c                    | 2 +-
 platform/nuclei/ux600/platform.c               | 2 +-
 platform/template/objects.mk                   | 2 +-
 scripts/Kconfiglib/kconfiglib.py               | 2 +-
 20 files changed, 28 insertions(+), 28 deletions(-)

diff --git a/docs/doxygen.cfg b/docs/doxygen.cfg
index 894d36e4..929a3e74 100644
--- a/docs/doxygen.cfg
+++ b/docs/doxygen.cfg
@@ -44,7 +44,7 @@ PROJECT_NUMBER         = "v@@OPENSBI_MAJOR@@.@@OPENSBI_MINOR@@"
 # for a project that appears at the top of each page and should give viewer a
 # quick idea about the purpose of the project. Keep the description short.
 
-PROJECT_BRIEF          = "Open source implemenation of the supervisor binary interface"
+PROJECT_BRIEF          = "Open source implementation of the supervisor binary interface"
 
 # With the PROJECT_LOGO tag one can specify a logo or an icon that is included
 # in the documentation. The maximum height of the logo should not exceed 55
diff --git a/firmware/fw_base.S b/firmware/fw_base.S
index 000f3b03..1573da01 100644
--- a/firmware/fw_base.S
+++ b/firmware/fw_base.S
@@ -370,7 +370,7 @@ _scratch_init:
 	blt	t1, s7, _scratch_init
 
 	/*
-	 * Relocate Flatened Device Tree (FDT)
+	 * Relocate Flattened Device Tree (FDT)
 	 * source FDT address = previous arg1
 	 * destination FDT address = next arg1
 	 *
@@ -707,7 +707,7 @@ memcmp:
 .endm
 
 .macro	TRAP_SAVE_GENERAL_REGS_EXCEPT_SP_T0
-	/* Save all general regisers except SP and T0 */
+	/* Save all general registers except SP and T0 */
 	REG_S	zero, SBI_TRAP_REGS_OFFSET(zero)(sp)
 	REG_S	ra, SBI_TRAP_REGS_OFFSET(ra)(sp)
 	REG_S	gp, SBI_TRAP_REGS_OFFSET(gp)(sp)
@@ -800,7 +800,7 @@ memcmp:
 .endm
 
 .macro	TRAP_RESTORE_GENERAL_REGS_EXCEPT_A0_T0
-	/* Restore all general regisers except A0 and T0 */
+	/* Restore all general registers except A0 and T0 */
 	REG_L	ra, SBI_TRAP_REGS_OFFSET(ra)(a0)
 	REG_L	sp, SBI_TRAP_REGS_OFFSET(sp)(a0)
 	REG_L	gp, SBI_TRAP_REGS_OFFSET(gp)(a0)
diff --git a/include/sbi/sbi_domain.h b/include/sbi/sbi_domain.h
index ab3880e9..6e05d4f6 100644
--- a/include/sbi/sbi_domain.h
+++ b/include/sbi/sbi_domain.h
@@ -139,7 +139,7 @@ struct sbi_domain_memregion {
 				 SBI_DOMAIN_MEMREGION_SU_WRITABLE | \
 				 SBI_DOMAIN_MEMREGION_SU_EXECUTABLE)
 
-/* Unrestricted M-mode accesses but enfoced on SU-mode */
+/* Unrestricted M-mode accesses but enforced on SU-mode */
 #define SBI_DOMAIN_MEMREGION_READABLE		\
 				(SBI_DOMAIN_MEMREGION_SU_READABLE | \
 				 SBI_DOMAIN_MEMREGION_M_RWX)
diff --git a/include/sbi/sbi_hsm.h b/include/sbi/sbi_hsm.h
index 38f90516..67d77db0 100644
--- a/include/sbi/sbi_hsm.h
+++ b/include/sbi/sbi_hsm.h
@@ -13,9 +13,9 @@
 #include <sbi/sbi_hartmask.h>
 #include <sbi/sbi_types.h>
 
-/** Hart state managment device */
+/** Hart state management device */
 struct sbi_hsm_device {
-	/** Name of the hart state managment device */
+	/** Name of the hart state management device */
 	char name[32];
 
 	/** Start (or power-up) the given hart */
diff --git a/include/sbi/sbi_irqchip.h b/include/sbi/sbi_irqchip.h
index f5dbf1c7..ac781a32 100644
--- a/include/sbi/sbi_irqchip.h
+++ b/include/sbi/sbi_irqchip.h
@@ -45,7 +45,7 @@ struct sbi_irqchip_device {
 	/** Number of hardware IRQs of this irqchip */
 	u32 num_hwirq;
 
-	/** Set of harts targetted by this irqchip */
+	/** Set of harts targeted by this irqchip */
 	struct sbi_hartmask target_harts;
 
 	/** Initialize per-hart state for the current hart */
diff --git a/include/sbi/sbi_timer.h b/include/sbi/sbi_timer.h
index 17d6c1dc..436f85f8 100644
--- a/include/sbi/sbi_timer.h
+++ b/include/sbi/sbi_timer.h
@@ -88,7 +88,7 @@ struct sbi_timer_device {
 
 struct sbi_scratch;
 
-/** Compute timer value delta based on arbitary units */
+/** Compute timer value delta based on arbitrary units */
 u64 sbi_timer_compute_delta(ulong units, u64 unit_freq);
 
 /** Compute timer value delta from milliseconds */
diff --git a/lib/sbi/sbi_hart_pmp.c b/lib/sbi/sbi_hart_pmp.c
index d5d6e312..4567fedc 100644
--- a/lib/sbi/sbi_hart_pmp.c
+++ b/lib/sbi/sbi_hart_pmp.c
@@ -177,7 +177,7 @@ void sbi_hart_pmp_fence(void)
 	/*
 	 * As per section 3.7.2 of privileged specification v1.12,
 	 * virtual address translations can be speculatively performed
-	 * (even before actual access). These, along with PMP traslations,
+	 * (even before actual access). These, along with PMP translations,
 	 * can be cached. This can pose a problem with CPU hotplug
 	 * and non-retentive suspend scenario because PMP states are
 	 * not preserved.
diff --git a/lib/sbi/sbi_mpxy.c b/lib/sbi/sbi_mpxy.c
index 8ea802cf..8cb3840d 100644
--- a/lib/sbi/sbi_mpxy.c
+++ b/lib/sbi/sbi_mpxy.c
@@ -215,8 +215,8 @@ static void mpxy_std_attrs_init(struct sbi_mpxy_channel *channel)
 	if (channel->get_notification_events) {
 		capability = CAP_ENABLE(capability, CAP_GET_NOTIFICATIONS_MASK);
 		/**
-		 * Check if MSI or SSE available for notification interrrupt.
-		 * Priority given to MSI if both MSI and SSE are avaialble.
+		 * Check if MSI or SSE available for notification interrupt.
+		 * Priority given to MSI if both MSI and SSE are available.
 		 */
 		if (ms->msi_avail)
 			capability = CAP_ENABLE(capability, CAP_MSI_MASK);
@@ -523,7 +523,7 @@ int sbi_mpxy_read_attrs(u32 channel_id, u32 base_attr_id, u32 attr_count)
 		 * read attribute callback, return bad range error instead
 		 * of not supported to let client distinguish it from channel
 		 * id not supported.
-		 * Check the complate range supported for message protocol
+		 * Check the complete range supported for message protocol
 		 * attributes. Actual supported attributes will be checked
 		 * by the message protocol driver.
 		 */
diff --git a/lib/sbi/sbi_trap.c b/lib/sbi/sbi_trap.c
index e694188c..735b18a3 100644
--- a/lib/sbi/sbi_trap.c
+++ b/lib/sbi/sbi_trap.c
@@ -94,7 +94,7 @@ static void __noreturn sbi_trap_error(const char *msg, int rc,
 }
 
 /**
- * Redirect trap to lower privledge mode (S-mode or U-mode)
+ * Redirect trap to lower privilege mode (S-mode or U-mode)
  *
  * @param regs pointer to register state
  * @param trap pointer to trap details
diff --git a/lib/utils/fdt/fdt_domain.c b/lib/utils/fdt/fdt_domain.c
index de90f35f..9df48382 100644
--- a/lib/utils/fdt/fdt_domain.c
+++ b/lib/utils/fdt/fdt_domain.c
@@ -379,7 +379,7 @@ static int __fdt_parse_domain(const void *fdt, int domain_offset, void *opaque)
 		    sizeof(dom->name));
 	dom->name[sizeof(dom->name) - 1] = '\0';
 
-	/* Read initalization order */
+	/* Read initialization order */
 	val = fdt_getprop(fdt, domain_offset, "init-order", &len);
 	len = len / sizeof(u32);
 	if (val && len)
diff --git a/lib/utils/irqchip/imsic.c b/lib/utils/irqchip/imsic.c
index b5187f24..d4a3bc7b 100644
--- a/lib/utils/irqchip/imsic.c
+++ b/lib/utils/irqchip/imsic.c
@@ -284,7 +284,7 @@ static int imsic_warm_irqchip_init(struct sbi_irqchip_device *dev)
 		!hart_imsic->targets_mmode)
 		return SBI_EINVAL;
 
-	/* enable interrutps based on the irq state */
+	/* enable interrupts based on the irq state */
 	for (i = 1; i < imsic->num_ids; i++) {
 		if (sbi_irqchip_is_hwirq_enabled(&imsic->irqchip, i) == true)
 			imsic_local_eix_update(i, true, true);
@@ -344,7 +344,7 @@ int imsic_data_check(struct imsic_data *imsic)
 	if (!imsic->regs[0].size)
 		return SBI_EINVAL;
 
-	/* Match patter of each regset */
+	/* Match pattern of each regset */
 	fixed_mask = ~(group_mask | hart_mask | guest_mask |
 		       (IMSIC_MMIO_PAGE_SZ - 1));
 	base_addr = imsic->regs[0].addr & fixed_mask;
diff --git a/lib/utils/mailbox/fdt_mailbox_rpmi_shmem.c b/lib/utils/mailbox/fdt_mailbox_rpmi_shmem.c
index 8105ed10..b0e400dc 100644
--- a/lib/utils/mailbox/fdt_mailbox_rpmi_shmem.c
+++ b/lib/utils/mailbox/fdt_mailbox_rpmi_shmem.c
@@ -298,7 +298,7 @@ static int __smq_tx(struct smq_queue_ctx *qctx, struct rpmi_mb_regs *mb_regs,
 			xfer->tx_len - (sizeof(u32) * args->tx_endian_words));
 	}
 
-	/* Make sure queue chanages are visible to PuC before updating tail */
+	/* Make sure queue changes are visible to PuC before updating tail */
 	smp_wmb();
 
 	/* Update the tail/write index */
@@ -557,7 +557,7 @@ static struct mbox_chan *rpmi_shmem_mbox_request_chan(
 		chan_args[0] <= RPMI_SRVGRP_RESERVE_END)
 		return NULL;
 
-	/* Base serivce group is always present so probe other groups */
+	/* Base service group is always present so probe other groups */
 	if (chan_args[0] != RPMI_SRVGRP_BASE) {
 		/* Probe service group */
 		ret = smq_base_get_two_u32(mctl,
diff --git a/lib/utils/mpxy/fdt_mpxy_rpmi.c b/lib/utils/mpxy/fdt_mpxy_rpmi.c
index 624831be..7ee130b4 100644
--- a/lib/utils/mpxy/fdt_mpxy_rpmi.c
+++ b/lib/utils/mpxy/fdt_mpxy_rpmi.c
@@ -189,7 +189,7 @@ static int __mpxy_send_message(struct sbi_mpxy_channel *channel,
 		return SBI_EFAIL;
 
 	if (ack_len) {
-		/** MPXY buffer cannnot hold service min response data */
+		/** MPXY buffer cannot hold service min response data */
 		if (rx_max_len < srv->min_rx_len)
 			return SBI_EFAIL;
 
diff --git a/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c b/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c
index 90cafaff..031b1966 100644
--- a/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c
+++ b/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c
@@ -283,7 +283,7 @@ static int bridge_dst_send_message_with_response(
 			if (source_index < 0) {
 					source_index = bridge_find_completed_source(br, slot);
 					if (source_index >= 0) {
-						/* it is time to send reponse back to the source domain. */
+						/* it is time to send response back to the source domain. */
 						source = &br->sources[source_index];
 						src = &slot->src_ctx[source_index];
 						slot->active_source = -1;
diff --git a/platform/generic/include/thead/c9xx_encoding.h b/platform/generic/include/thead/c9xx_encoding.h
index a45b171e..aacd3065 100644
--- a/platform/generic/include/thead/c9xx_encoding.h
+++ b/platform/generic/include/thead/c9xx_encoding.h
@@ -96,13 +96,13 @@
 /* T-HEAD C9xx U mode CSR.  */
 #define THEAD_C9XX_CSR_FXCR		0x800
 
-/* T-HEAD C9xx MMU extentions.  */
+/* T-HEAD C9xx MMU extensions.  */
 #define THEAD_C9XX_CSR_SMIR		0x9c0
 #define THEAD_C9XX_CSR_SMEL		0x9c1
 #define THEAD_C9XX_CSR_SMEH		0x9c2
 #define THEAD_C9XX_CSR_SMCIR		0x9c3
 
-/* T-HEAD C9xx Security CSR(May be droped).  */
+/* T-HEAD C9xx Security CSR(May be dropped).  */
 #define THEAD_C9XX_CSR_MEBR		0xbe0
 #define THEAD_C9XX_CSR_NT_MSTATUS	0xbe1
 #define THEAD_C9XX_CSR_NT_MIE		0xbe2
diff --git a/platform/generic/mips/eyeq7h.c b/platform/generic/mips/eyeq7h.c
index f08b5197..62b03d6e 100644
--- a/platform/generic/mips/eyeq7h.c
+++ b/platform/generic/mips/eyeq7h.c
@@ -178,7 +178,7 @@ static void eyeq7h_acc_clusters_do_fixup(struct fdt_general_fixup *f, void *fdt)
 		    YN[acc01_present & BIT(0)],
 		    YN[(acc01_present >> 1) & BIT(0)]);
 
-	/* if accelerators present, correspondend OLBS present too */
+	/* if accelerators present, correspondent OLBS present too */
 	/* deassert cluster resets for accelerators and XNN */
 	if (!(acc01_present & BIT(0))) {
 		sbi_dprintf("Disable ACC0\n");
diff --git a/platform/generic/platform.c b/platform/generic/platform.c
index 46a4086f..518d1a57 100644
--- a/platform/generic/platform.c
+++ b/platform/generic/platform.c
@@ -324,7 +324,7 @@ uint64_t generic_pmu_xlate_to_mhpmevent(uint32_t event_idx, uint64_t data)
 		/**
 		 * Generic platform follows the SBI specification recommendation
 		 * i.e. zero extended event_idx is used as mhpmevent value for
-		 * hardware general/cache events if platform does't define one.
+		 * hardware general/cache events if platform doesn't define one.
 		 */
 		evt_val = fdt_pmu_get_select_value(event_idx);
 		if (!evt_val)
diff --git a/platform/nuclei/ux600/platform.c b/platform/nuclei/ux600/platform.c
index 07b27977..3f63287c 100644
--- a/platform/nuclei/ux600/platform.c
+++ b/platform/nuclei/ux600/platform.c
@@ -30,7 +30,7 @@
 #define UX600_NUCLEI_TIMER_ADDR		0x2000000
 #define UX600_NUCLEI_TIMER_MSFTRST_OFS	0xFF0
 #define UX600_NUCLEI_TIMER_MSFTRST_KEY	0x80000A5F
-/* The clint compatiable timer offset is 0x1000 against nuclei timer */
+/* The clint compatible timer offset is 0x1000 against nuclei timer */
 #define UX600_CLINT_TIMER_ADDR		(UX600_NUCLEI_TIMER_ADDR + 0x1000)
 #define UX600_ACLINT_MSWI_ADDR		(UX600_CLINT_TIMER_ADDR + \
 					 CLINT_MSWI_OFFSET)
diff --git a/platform/template/objects.mk b/platform/template/objects.mk
index 9b4bc928..d1b4b805 100644
--- a/platform/template/objects.mk
+++ b/platform/template/objects.mk
@@ -23,7 +23,7 @@ platform-ldflags-y =
 
 #
 # Platform RISC-V XLEN, ABI, ISA and Code Model configuration.
-# These are optional parameters but platforms can optionaly provide it.
+# These are optional parameters but platforms can optionally provide it.
 # Some of these are guessed based on GCC compiler capabilities
 #
 # PLATFORM_RISCV_XLEN = 64
diff --git a/scripts/Kconfiglib/kconfiglib.py b/scripts/Kconfiglib/kconfiglib.py
index c67895ce..2622d489 100644
--- a/scripts/Kconfiglib/kconfiglib.py
+++ b/scripts/Kconfiglib/kconfiglib.py
@@ -4351,7 +4351,7 @@ class Symbol(object):
                                 num2str(low), num2str(high)))
                 else:
                     # If the user value is well-formed and satisfies range
-                    # contraints, it is stored in exactly the same form as
+                    # constraints, it is stored in exactly the same form as
                     # specified in the assignment (with or without "0x", etc.)
                     val = self.user_value
                     use_defaults = False
-- 
2.56.1

base-commit: a5b651fa4a100a3c4504668d69a671d447b41e80
branch: up/typo-fixes

-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
