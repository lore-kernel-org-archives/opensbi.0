Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E9B6606A31A
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 03:44:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lSZ8mSDT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=BGYnlyEr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cOTLb5LsoQ/GUt7DUWCNcmlasO/0RC0LnoW4T3zBM7w=; b=lSZ8mSDTdRwBlVsYSYn4nwzZdX
	enh90lWXNfMBBROyI0oOL4MD6saqYBxp3R0XGdS3ZB+fzAXRQchxDT1mbkB5mrUfKSiO/Fa32Fv4U
	nUcpWs04Orx7QfPOy/6PdnPyZE+VjBNJFjXQzviacfnfegqLmLyfMQOCgUdF0fBaQ4iCOtONqjk9l
	4Q2+MbGKPS6mnmPmH1FimGMNQWZmHfmXYWdKYtZ/rkivz1+ZMrsNIWUi9+tIuB0UZZ5RzGhdR1q5X
	xdXO1HJ35hYbIputW6qrDPqkF9LU8QVxyXyy9fUdaZM8moD8EGK39+s+NDRprWjbni48rk3g59VsN
	Wpt+ChFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDHL-0000000CF6v-3SVB;
	Wed, 23 Dec 2026 03:44:39 +0000
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDEf-0000000CDJc-3BUk
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 03:41:58 +0000
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f775b08c86so8243385ad.0
        for <opensbi@lists.infradead.org>; Tue, 22 Dec 2026 19:41:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997304; x=1798602104; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OO4WaLMv6S954zK9X38JPWaB3DZqRLvV7hStvgczcso=;
        b=BGYnlyErgnCqs5l6dCeiJyNIJECD1ucufRTkpCyBfDkIjRrbN+LZsU544wouTAR0d1
         S16SEZvcxoUFlORBn3tQz4QP+cPsXKPB8HZu2NWzwfcJJW6MR2UIBm0KubhOxsGf+uO0
         7AaTFbmdK+0VA8270XKiIJVMuyEFu4nEdfaumga/ypU8utcIxWJahFplrJJ5Fq+5gnR9
         xDfdHhvhuouXipqfyabl8EDfbOAtn6voQbnAYn44vEertHiR1LxivlaHHMBRHLgFp2ts
         KKVVGTKJaKc0uLlvkttF9dR3ckA+3f5tox/Ci2QsgGLP4AK5LVsLZ4opM/he+/DfuG+m
         uJRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997304; x=1798602104;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OO4WaLMv6S954zK9X38JPWaB3DZqRLvV7hStvgczcso=;
        b=2e7ztxfNSR8G/IT5TFzDcZvAywMiGA8/JfcHPmNSAMT8sKkiLFImA/kz3JLkDJSoAn
         k2bFKl6BmhA+RrBCWx1JCsYA4vTsdr/dh6/hZAxoIZr9BTKTercKmx4XpDc1rYsWcAsH
         OzW/+3uIJwxxSdHRMtr+wF/zvMOVwhLk2iQvNrsJm/lGCXUmc7Z0soCseWg558pmCvoE
         EaCAZTK4lBcWPfvryrWAJ7kghynaHCL0Mqft15kpPTa+ldGHvF8rFk5tTB/bF7Vg0DYY
         d2PuFZxMB8WrMb7BUFAjW8FqQUIGiAZsPbZ6LiPY/l4z+vk9Da82IH1CVLy1dgCosh3i
         lMcQ==
X-Gm-Message-State: AB4q+uHwQ0TCHCTvqGOWQYJhwsI+xZeewNM/rITF7GzearlhKPTXhTvK
	yyPQM3gPNl3GODOyyhjFxZXYK2cd3czNsVHMTFWKKb4CLaltrfwgZV2fu/rWBXefgjtMk8bFvVl
	RRy+0
X-Gm-Gg: AZFdTZdk4l8RprL88UqjtFMAxuyqMR4FeB1bEANeeJfXEIkTXjI/EycZ1Uzhm4C0C9/
	aobjbulzbx9SW8ohF/qPwNhioUWT5GFHotZXQEpdWS/44tbNRxujX19wFT+IT7AD0GVg9Ywx/1k
	2j2JkeAcARZp/Lro2eo2Kt7g9TVGxmxehn4bnTFSbPbfpcRfAa8XY4DBUMEKvVfROi5BrHHYXeb
	vGvR1osBnBkT38sQ4dozOdt315JVFCE/9Vkb2Zcuy8kvBCAkUmD7and5XfdshHEQrTKl4Ll5KWk
	CuisOx47MEaEQW2sIwhG9GyRk/K36PP4v5X/3Y596//nJWCBAOs4DLsa2boZ8kCqLPDbgbFApzu
	189ELjlC6L3u08XatytNkan02P74AOxv4vHJK8Xp/Lu6BEE+wFCRiiyoIeZ0JVVDjGpRnNVYf4x
	sJExB+bTKkTJsk251S5tS0lIMrHJrTMZrO3sxuzhAaSm11GDDQzpG92+yLHVUoZQ3Xe4wW0wr0z
	s1SBSEqKixhWLOl8WjewrEyHz7JYmYUUOlKd6c0xhikER0Z+08fe92oqEVMenV3QjsYjnA5F+mu
	WnzU6+7LwvWFyeMhpHo7l2Rnr0UXBsvhWO3ddZ+Jt5EdylyOt/F1qoZxZlu16U/G8u7KUG9mI1K
	WwHWgWImEX2mcrKfT7LMoKyUJSw==
X-Received: by 2002:a17:903:2c7:b0:2f7:2041:54aa with SMTP id d9443c01a7336-2f772394c06mr35688425ad.26.1797997303737;
        Tue, 22 Dec 2026 19:41:43 -0800 (PST)
Received: from FJ7FR2JRQ3.ramaxel.com ([203.208.167.149])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50f66asm82149075ad.45.2026.12.22.19.41.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:41:43 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org,
	atishp@rivosinc.com,
	clement.leger@linux.dev,
	himanshu.chauhan@oss.qualcomm.com
Subject: [PATCH 1/2] lib: sbi: pmu: Preserve pending overflows across SSE disable
Date: Wed, 23 Dec 2026 11:41:37 +0800
Message-ID: <20261223034136.32950-3-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_194155_317586_15A34F92 
X-CRM114-Status: UNSURE (   9.06  )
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The supervisor can temporarily disable the PMU SSE without stopping
the counters. If a counter overflows while pmu_sse_disable() masks
the interrupt, clearing mip.LCOFIP discards the notification but
leaves the OF bit set. Re-enabling the event then delivers nothing,
and the counter cannot signal another overflow until OF is cleared.

Mask the interrupt in mie without clearing its pending bit. This
complements commit f30a54f3b3a0 ("lib: sbi: pmu: Remove MIP clearing
from pmu_sse_enable()").

On RV64, I could no longer reproduce the long gaps between samples.

Fixes: 06fc453ec13d ("lib: sbi: Add SSE support for PMU events")
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 lib/sbi/sbi_pmu.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/lib/sbi/sbi_pmu.c b/lib/sbi/sbi_pmu.c
index d46adc56..a13d92d2 100644
--- a/lib/sbi/sbi_pmu.c
+++ b/lib/sbi/sbi_pmu.c
@@ -1249,10 +1249,8 @@ static void pmu_sse_enable(uint32_t event_id)
 
 static void pmu_sse_disable(uint32_t event_id)
 {
-	unsigned long irq_mask = sbi_pmu_irq_mask();
-
-	csr_clear(CSR_MIE, irq_mask);
-	csr_clear(CSR_MIP, irq_mask);
+	/* A racing overflow still needs to be delivered on enable. */
+	csr_clear(CSR_MIE, sbi_pmu_irq_mask());
 }
 
 static void pmu_sse_complete(uint32_t event_id)

base-commit: 0d4d1fa3ff0a56f7182f0ca692ab6dfeb3d03d1a

-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
