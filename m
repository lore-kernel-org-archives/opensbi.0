Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C83606A334
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 03:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yZkQVe5W;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KGWz91S6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hoPDeLwzJFVB1qaNn6qPyzVPVqBmXMJNn0KwNgFXM+Y=; b=yZkQVe5WN/L6bd4yYbpVGJbWUP
	mX1qhGAVVwAFWgx3NmnCXHuhBC5A9CBdcQYbu5Hhp4AVcm3T31wasG6qHVx1csYqTrzuDYbowRxgt
	Q8GT1FWYziCq/mNN96XU4yT8z9tL/hSWQ+zHPWECZCMSkjwEPWGrkkNYdSRSecld7CHfiRovUitnH
	0E3Vmc8ChM5W7BXXaa79v87MPFRzCRRnO0ma7v+Aq72NBVFTKcIY4FlJ4UZWpom0SvJW1IXWkLfQR
	Mfe8wZpePJusEkQCRHdyb5Oaa/QOjn53H+1/iX2sBsnAufhL0dwgPX5BQ6tf4w2Z9GBnGWG9IJWgD
	DBFRaF+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDKp-0000000CGks-2AYp;
	Wed, 23 Dec 2026 03:48:15 +0000
Received: from mail-qv1-xf33.google.com ([2607:f8b0:4864:20::f33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDJc-0000000CGEO-40FS
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 03:47:06 +0000
Received: by mail-qv1-xf33.google.com with SMTP id 6a1803df08f44-91c1f548f87so15513876d6.2
        for <opensbi@lists.infradead.org>; Tue, 22 Dec 2026 19:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997620; x=1798602420; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y6JrtWWR2vNPn+d6TH9b8rq5Zu/t+q4HTII2YbJEACc=;
        b=KGWz91S6T1fA7hkzafQt+GhlKJV+7u3vzeU/iQLNXZ0Brxf81No0CB0ieNFkfRNTtA
         e4aT6pMf9KOAJZiwtQHTdxA7HY7C36xreUWzF3s1LoxWJLOZyUJw3RU4Neje2HlSo2Eg
         eZIovsDMVjT3/SC+wBk3hHN2oJI/fsJ91EY6woRH4O8B+1nqf4lh7nEzfnXe91aFQhar
         itsURYavU0l/sEO9ZycqnxHnJyRlTqgPfMfxu7v5scq4Jyc3u/hD4FY0MUlGh9QI4vdS
         wuZ7hPVmMawE2Ce4q+mXBvLQB5Ul6n/TflcCnxrQRRPKl4+aVL84g56JdEA2nx0VD7t5
         KF3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997620; x=1798602420;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y6JrtWWR2vNPn+d6TH9b8rq5Zu/t+q4HTII2YbJEACc=;
        b=XvcpADMWaSYMroW/HYuMcwmjoe6kQwZUHhtB1YDuVw31Hxn5dGK2+tHiDMB7E6xB+H
         XFSefbf1OhQmcFtSw8+zEUS66nyAOQ7U+AjCkjMC5B3zqSjQlHQjOVisn3O2LADwCxDe
         r1AgVMUdJsy/bZHkBTrnGmAmLb2pl5qrySsdLDk/LUdRcGpqZeQbB0JY+oEInKCdcr1a
         GO03YDpbOf/UgV+hVNti29E+jaQ5crN/gJlARi0GcyEaEsFI5YrNLtVbGXVcQoxW/5kv
         wj2QYSylimUgJIhg41vuvzdcGIr4X6n4TjMUgMjFd6O9KGGU9nvuzaJQ++K6aCUex31D
         E4Bg==
X-Gm-Message-State: AB4q+uHTz31bTDbSnRZCwb6+ZgRP05Up8s1KUbkOhW9m4m34IcbtunMW
	ezxsa+pz3K13Sq/6ucdzbXwyBMjmautoJY9WSEs/fJs07eupeikTt9Qt14WygVXxNzWKbQsyN0M
	ycgG+
X-Gm-Gg: AZFdTZfO0Lgop3bXEyEhD5Y4XskBiGgykMw3OLR16LG893Kwo2NUC5vM4Li1YiGKcQP
	ScSZwjoR8WWfz/p4SxN3nzTl6lUKEpQcW0I320/zqFCdZRT9r5w8T7CzOffnaHcKT7pF+VXadXX
	/gETrx2OjYt7EEW261jZtjGspaibVaT/fvL9mK2vstY72mq/JxjAeV5zmcL08wrJKJ9JgWltF0O
	b01FN0sNCn/xeUVHhiC/+c9MJNYjQOS8tNYxo9YDokw+NuGPprng+EnMarPxb13fEusrDB0c98E
	HSUSAEsyVAQyK+Y0RDOrXOw7VcRW1RfJSpLt1AAzaVY/aPGisa7C3zM7Wxapxl/YSxwvgcLKfNb
	1HClNOzFT1njPiqvgpNkvaHEsW12vq5oGjwDQMJSJ0d5OXoHfJsdABU5fMt1o2pF+zk9A85VzM3
	8+EJBcFeBAYEj5dsck44Hh+yV05xv5ZWW2NTdTLA2YW2YoNArUDwVIJxDKz1gGuZ3n/2cvNczVb
	SI3DNU78W5dfK3+HbktaKQe7Y7QruSCb5yC16A6fEVieLA3MxN5VDx5m7EIZJwDeNEkel7t17jB
	j6/hK0MYUntZ2qV7TvbIUv3SfKvJ692YxrCjQXFhShPle+vDOll/YtGZkycSFK27nQ2cac/tu0f
	DYEYqXR7HDlDsfhKkK0QEvBde4Q==
X-Received: by 2002:a17:903:98f:b0:2f1:1e93:9f23 with SMTP id d9443c01a7336-2f77215e147mr39563665ad.49.1797997306949;
        Tue, 22 Dec 2026 19:41:46 -0800 (PST)
Received: from FJ7FR2JRQ3.ramaxel.com ([203.208.167.149])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50f66asm82149075ad.45.2026.12.22.19.41.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:41:46 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org,
	atishp@rivosinc.com,
	clement.leger@linux.dev,
	himanshu.chauhan@oss.qualcomm.com
Subject: [PATCH 2/2] lib: sbi: pmu: Acknowledge the overflow IRQ when queuing an SSE
Date: Wed, 23 Dec 2026 11:41:38 +0800
Message-ID: <20261223034136.32950-4-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261223034136.32950-3-zhangzhanpeng.jasper@bytedance.com>
References: <20261223034136.32950-3-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_194701_621207_D244EB31 
X-CRM114-Status: GOOD (  14.18  )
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

OpenSBI masks the PMU overflow interrupt before injecting the local
PMU SSE. It relies on SBI PMU COUNTER_STOP to clear the pending bit
in mip before event completion unmasks the interrupt.

With Smcdeleg and Ssccfg, the supervisor can stop and rearm hardware
counters directly without calling COUNTER_STOP. Completing the SSE
can therefore retrigger the interrupt for the same overflow.

Clear the pending interrupt once the local SSE has been queued
successfully. Leave the per-counter OF bits intact so the supervisor
can identify the overflowing counters via scountovf. Waiting until
completion could discard a new overflow that arrived after the
supervisor rearmed the counters.

A supervisor using delegated hardware counters can still call
COUNTER_STOP for firmware counters. Do not let such a call consume
a hardware overflow. Keep the existing behavior for requests that
include hardware counters.

Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 lib/sbi/sbi_pmu.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/lib/sbi/sbi_pmu.c b/lib/sbi/sbi_pmu.c
index a13d92d2..ed545fb8 100644
--- a/lib/sbi/sbi_pmu.c
+++ b/lib/sbi/sbi_pmu.c
@@ -350,7 +350,14 @@ void sbi_pmu_ovf_irq()
 	 * on an irq being triggered
 	 */
 	csr_clear(CSR_MIE, sbi_pmu_irq_mask());
-	sbi_sse_inject_event(SBI_SSE_EVENT_LOCAL_PMU_OVERFLOW);
+	/*
+	 * Delegated counters never issue SBI PMU stop. Once the SSE is
+	 * pending, acknowledge the interrupt but leave the per-counter
+	 * OF bits for the supervisor. A later overflow must survive
+	 * until completion re-enables delivery.
+	 */
+	if (!sbi_sse_inject_event(SBI_SSE_EVENT_LOCAL_PMU_OVERFLOW))
+		csr_clear(CSR_MIP, sbi_pmu_irq_mask());
 }
 
 static int pmu_ctr_enable_irq_hw(int ctr_idx)
@@ -695,6 +702,7 @@ int sbi_pmu_ctr_stop(unsigned long cbase, unsigned long cmask,
 {
 	struct sbi_pmu_hart_state *phs = pmu_thishart_state_ptr();
 	bool any_already_stopped = false;
+	bool hw_stop = false;
 	int ret = SBI_EINVAL;
 	int event_idx_type;
 	uint32_t event_code;
@@ -721,8 +729,10 @@ int sbi_pmu_ctr_stop(unsigned long cbase, unsigned long cmask,
 
 		else if (event_idx_type == SBI_PMU_EVENT_TYPE_FW)
 			ret = pmu_ctr_stop_fw(phs, cidx, event_code);
-		else
+		else {
+			hw_stop = true;
 			ret = pmu_ctr_stop_hw(cidx);
+		}
 
 		if (ret == SBI_EALREADY_STOPPED) {
 			any_already_stopped = true;
@@ -736,8 +746,8 @@ int sbi_pmu_ctr_stop(unsigned long cbase, unsigned long cmask,
 		}
 	}
 
-	/* Clear PMU overflow interrupt to avoid spurious ones */
-	if (phs->sse_enabled)
+	/* A firmware-only STOP must not consume a hardware overflow. */
+	if (hw_stop && phs->sse_enabled)
 		csr_clear(CSR_MIP, sbi_pmu_irq_mask());
 
 	if (!ret && any_already_stopped) {

-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
