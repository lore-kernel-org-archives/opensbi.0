Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38507606A31A
	for <opensbi@archiver.kernel.org>; Sat, 12 Dec 2026 04:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QTF7LuFw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=WkfBWHAk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FW1hNVFVCI65iZiGSZ1qVmegfF0wejNiUSLvURD5mCw=; b=QTF7LuFwgwmMqOi4vQToNWF0Cp
	ZNSgR6Za5S/JjglHM3xg/0X2it0q4aRkE3LVfypaKwxSEUp3P2CEHAmHgO//DD1H2LbrQZOOzdlW8
	qSMSKRlZ/heosb29uEsEZpKk8l7gW7edbmv5v7joKkjl9JrbneJ8ifn4/CvCnMiuC+0dwezDzyO8F
	d8db93S+tNyEqhEIg6PZ1TicQIoI6MEvveU95tV6GT6DSM/DsScfmG3KpevotbCMAEHusqA8bSRKl
	MIjRLZwUSALXvsD/t0wNfyMQEfNF/wRiRX9b+hfzJfrYeECGvoD6M7GGp7B9VdItF0JOtux8IIDDR
	EUaRg6fw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEdP-00000002Swk-2Xs4;
	Sat, 12 Dec 2026 04:22:59 +0000
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEdN-00000002Suy-2Dwc
	for opensbi@lists.infradead.org;
	Sat, 12 Dec 2026 04:22:58 +0000
Received: by mail-dl1-x122b.google.com with SMTP id a92af1059eb24-1a2761c69fbso2411485c88.0
        for <opensbi@lists.infradead.org>; Fri, 11 Dec 2026 20:22:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797049377; x=1797654177; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GntFU/zpVwlMjrj3jGXvGztmynH6qTCQ0wQXSvfvNZA=;
        b=WkfBWHAkB2p0ZHYv4dRK1dlF5OY5EiHlWSWjfDv/BR7lNyzetJX6f9l2HY8q69dAWv
         UnklrCHHV9qh+KfnZFrSYrSy2b+xLItvi8f8aRNGzyR2bCbYxGbYG5+Jytsd6q8Orhxp
         +QudpAODgnsyYZPxPLnXdyqfX6hhZaE3q7l53EFE+LjyHCuUeA0BXncIPVlGeeKeptqz
         HhrSDTdbLubIssud/6/HRxe3BV3Y3DL42besoCJ4OXb5BvgxFkOXi4HZy+oUC4FyZdQC
         YNeBXIxXL55kmU6FhAEbV3wW1HamX7MN7EoWE+oJxEmhzLxutdUVDYOQS3U3+aiYyisW
         HuZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797049377; x=1797654177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GntFU/zpVwlMjrj3jGXvGztmynH6qTCQ0wQXSvfvNZA=;
        b=THzc1W2LweGBTS1HUBo9EqQJCJPyDulyJ+QkOEdVBe4TNVqdZ0dpbWZN76+yM6N/Oc
         5FrnLljwUhcYhhjAF5t+umd0o28RuIN5EpNTOFx8cXZGb+4MbEe5GxaXHHf21lwwdpg8
         C2gOx8615ITWJA/aGDRUYE89kUEeqAUn5BXWReas/UQQtmyt2U5SVHRuGaWJRniPkJmR
         d2lBEqowDIVrtTS7P1e6VOX9S/AcnBM1UJyLIBjfkH/Y0FGdvaWFkMVfo86Z7aJgfEwh
         kq+DZQE2XoC0JhpcJjM6KX9qG+u/g/RelDOd58w3IjRaf9GY0fj2Xg48MaaYA1C7qmx+
         LgZA==
X-Gm-Message-State: AB4q+uHo+5+/s0hFd2YExk+Uk92YgOjCzhNVvqavY/bNkvkfn2I+qAKl
	MOtH2E9R5XhtEpD++3E305r/dx2GB9E9DtYxu143znMxzc2f7wRV+5ynqMykkkVuu6NSoBNL5hG
	UzZYhjrv3hrijdoOiBNTLQifza+bbZFLBnwY9as+pu832vAYLTZQaHeo3XIXEM86yaAnhv4K0GM
	B2Qidy4HNOXLe4G53clwk3iA4apIWnZgCYudU3PbOzWtZxqQJHvcyo+Dc=
X-Gm-Gg: AZFdTZeYgYc0+XjK3l1kfQZCYEx8n19a9NZlAh17HfnWRnpH18WcoVaDxg7ImJTk5LK
	aCAQ8LpMttSvQT/PLvNvE4w39lOrTP0eVhHy+c0B9alemc9rUwDwgGmckub7mqsrCXicQ74ZuGY
	b6GvQ2CU8aec5rgIzGYpd4016intshH8ZUmFges+8/zc3T/ArBOBDMyqiFwNOf4cBjACyRjbnXC
	fwvcmt/hbj1hVrfQHTR7tcYEfRgG9pebDRx5rIXwv2o2laM8k456li4Qqkl2I+JSGC6nipE3jkS
	bVfMsWfMup+rD/FGcdVLtAkTdsxjloBkgEZY+OsQZPLtE2Cb15+gmZDMIp2TRZAmLoM1Qlkq9QG
	upLY9y71+ANHC6f4qkdIqa35oLauYVO1RmuF4Hs5XGXbLhn+8qeD5K7NfCvKDbwJwGC41LWoGAr
	gA40kxv9z+QaUhAr1HWqlpWSAP8dx9/Ao2ilAn8ETAQOoUJFoVxQ/5DTgL1gufzKxhdSmBoVKsM
	b0v7R2HSCaNE4UpPL7BPXwlpDaXKOzELElyvu5YKF0/71uXHmRbh06GEOpC1Rs6crJLaFb8rDJF
	PeaqX5wiHgqoAKo3/6ueDzP2zgaLhyss/UOmXT95Z7+Y2Eb+PaE=
X-Received: by 2002:a05:7301:6885:b0:380:c3d7:c263 with SMTP id 5a478bee46e88-389f61e2cdfmr820952eec.5.1797049376253;
        Fri, 11 Dec 2026 20:22:56 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm4813162eec.14.2026.12.11.20.22.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:22:55 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 3/5] lib: sbi_csr_detect: Always use the non-H exception handler
Date: Fri, 11 Dec 2026 20:22:39 -0800
Message-ID: <20261212042252.1492778-4-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212042252.1492778-1-samuel.holland@sifive.com>
References: <20261212042252.1492778-1-samuel.holland@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_202257_824593_39F172FD 
X-CRM114-Status: UNSURE (   9.13  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since the `struct sbi_trap_info` is hidden inside the macro, we can
guarantee that the mtinst and mtval2 fields will never be accessed, so
there is no need to use the H variant of the exception handler, even
when the H extension is supported. Avoiding the dynamic selection saves
significant code size.

This change reduces code size by about 4.5 KiB.

Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 include/sbi/sbi_csr_detect.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/include/sbi/sbi_csr_detect.h b/include/sbi/sbi_csr_detect.h
index 24128f9f..74ed38be 100644
--- a/include/sbi/sbi_csr_detect.h
+++ b/include/sbi/sbi_csr_detect.h
@@ -17,7 +17,7 @@
 #define csr_read_allowed(csr_num, pval)					\
 	({								\
 	struct sbi_trap_info trap;					\
-	register ulong mtvec = sbi_hart_expected_trap_addr();		\
+	register ulong mtvec = (ulong)__sbi_expected_trap;		\
 	register struct sbi_trap_info *tinfo asm("a3") = &trap;		\
 	register ulong _val;						\
 	trap.cause = 0;							\
@@ -35,7 +35,7 @@
 #define csr_swap_allowed(csr_num, value, poldval)			\
 	({								\
 	struct sbi_trap_info trap;					\
-	register ulong mtvec = sbi_hart_expected_trap_addr();		\
+	register ulong mtvec = (ulong)__sbi_expected_trap;		\
 	register struct sbi_trap_info *tinfo asm("a3") = &trap;		\
 	register ulong _old;						\
 	trap.cause = 0;							\
@@ -54,7 +54,7 @@
 #define csr_write_allowed(csr_num, value)				\
 	({								\
 	struct sbi_trap_info trap;					\
-	register ulong mtvec = sbi_hart_expected_trap_addr();		\
+	register ulong mtvec = (ulong)__sbi_expected_trap;		\
 	register struct sbi_trap_info *tinfo asm("a3") = &trap;		\
 	trap.cause = 0;							\
 	asm volatile(							\
-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
