Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A245606A322
	for <opensbi@archiver.kernel.org>; Fri,  4 Dec 2026 04:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U4cblmTO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=qqEZzjPM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=DDemctah
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qYHO1kFgnd5k1YAL2C6WvAfCchdRf8Yt+mIml3t4ttU=; b=U4cblmTOISBjaST0aNwF0IkwTo
	QVtVjCjkj7KAtQYhLS7BaEcJvM12YIc35RQtDYzhnPSVMe9dntB7l12DPffSjxx8rQpsXLH1ZIVzr
	c//C5gAWrcx+xRdW7RSMD1l8hyifzfTT3K23CEo7wxFMD+ZKAXWDg42SykUAbs830fg5VPm1kAmrl
	QC/bmJAY1qfucENPQINp7J5R+fEm3Xn2tr51K8PWNsUwVmwyBZvJbEm7Bv08XcytmC1R2VhwRRfCN
	q9MDGk+Fz4viGqXyc868Up6Ta/tTBz5iutQXyAvIFyLlvs0N0lTfMpU3q0MLzVovkDQvUCyQkyPnb
	TJLaNyeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL1H-0000000GdcU-3X2g;
	Fri, 04 Dec 2026 04:35:39 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL11-0000000GdYI-0fUv
	for opensbi@bombadil.infradead.org;
	Fri, 04 Dec 2026 04:35:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=1oi217HsSv6O+65uz9NpAb9xWShl0WJXoG76P9AVoeE=; b=qqEZzjPM3ZROECPHjIzDer9/6b
	7/f7IuMXctR/FLpIQM6Ew9RD4fKh5LmCrKa/sP6MBgU6hTZdaPG0wcUz4ropGRV8p2BrQjoE9dIag
	+nGeOm+panW83oHeVjAugPm+qRM3ZivqA4lXLYHPFriBgPQHkyl+hT8bwwW7nEJ6gVU1eQO3QuooQ
	slY2A0xPnZomLbIEO/24cR+vyPElfoJXhYVe4Ege2VbmQabX4Krxjg4dowbWCgwrkRPAWBuRm+vB5
	l0VkGnZN9fHbHs/4iZrTztoJFGUS/deD7fLiUMJ1OJpD8sDGyKrVWkELtBC7l7rbA+VVp9/42hsbp
	OIA+mbFQ==;
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL0t-0000000DyKG-0pFU
	for opensbi@lists.infradead.org;
	Fri, 04 Dec 2026 04:35:17 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-38747f42472so878427eec.0
        for <opensbi@lists.infradead.org>; Thu, 03 Dec 2026 20:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796358913; x=1796963713; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1oi217HsSv6O+65uz9NpAb9xWShl0WJXoG76P9AVoeE=;
        b=DDemctahP4ji+8g4a5E7gO9XoWhT49gbGSusCCmjx6egGorSQ0O+zU3PArsegnDUmN
         xgPdyJVgjBiOWp1fQmPQioiCR4/8ZMTRcVdpfiKOAPyzTqYTf6nAdAo41EMZCo2WQ6kY
         ykLDiLI9AmCY4ejbhHHEizw4IUCSar5ZVWL2/dtTsGNoGOei0dcMF0bivSO0I0VjDeXG
         hB0uUnbbN5IBi0JhJp5TsVbg2t2blV9W6zZqce1cFUTUWNomzSeO6fA5Kkvm77d3SWiN
         lsxiN5qbmHu5sUJk5q/faLeHypdWIcKZZXgQ+DYE2FTrTYZ/Z13wlGNjQuuv89PiYUWu
         LmRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796358913; x=1796963713;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1oi217HsSv6O+65uz9NpAb9xWShl0WJXoG76P9AVoeE=;
        b=FAIGQ7kM8DS2bAeSrZzbccYqbeFHhvq2ccsyKG95N4+bflxAiKNaOHHLV+zrYpcHnL
         53ag3P46W1pNDX0hiXc8YZ2nvX08NsDIrRE42o56DlNrl2Rz6i3+vSG3zyNataXre7TN
         zZyEAIr6B0naXYu36hbO3tmRx/202QVFLnBkHfO9vGH6WYdvM+3NX0hB+IQGWiGNnHRH
         WGK71qs1vLkYqkgMwfWWDckYAuxeD02kbCeSYhBLkH9NaIfWSQBIymVznLELMaRUZyky
         RAIz6YnIxqMNh1TOHkD+Ed4KRhQEMiGJbRzTa6wE8bvRYtIzFy7Flp7QFXVdgolKxUi+
         kleQ==
X-Gm-Message-State: APuU4Z8KCV3zjzgpUV8p15LRRNoz83nWIIAnMVVx5NdNLr0kWWE1LfxF
	+4DsI5P50b8yMt2aRIAmkuVmVp+Vggmvvnp4ywvxqvLoIwgbMJXYxBubHm1c1NJG4qfQmrQPS1q
	LGAFP5S2Xqohg04Vj5ptv8aj66ql1Xkeup56tptkyexjrSyef0tfmQJ6UKutp8kRDN13CEcHdti
	9+kPcZ3j0M4ublSGBMg+WyIby6i4Q3SkNYxw3HA2lVyM3aR2+PS/Pba34=
X-Gm-Gg: AZFdTZcb1aTDCcIbjX7wXdjBDI7OH6jYep8/mVZVR3VsXvhzKzrm+aPpbNdmIybPmzd
	YC19sqAk1QYsyjVwrjkv2aZWAc5k0fMB8iVLxsChqkZM+lcE68Gh1vIarfczv17w3bf8Vfw5u6+
	MJuAkYXgyWuAsAktAGkagKA+eFRTk1T4savZRLFgc8Bt0XJyfsnP6YWYYtkuLza2+L6kkh8urRO
	NIoaoFYIJzAS+y0hcXHuKcqxfuFeHsFijnTGHHfcekzuxPonpCZ+U4KQSxYGjIjRw1zgEe5iZmJ
	OOlwt8wm2y0FpGSpEAOYDF9V6206aBQgr7QuJUqwDofpCqS3EoYugsM/untuW8yFSG6/VVx3oWH
	EnfJjB+uXnQg/wQC2b2uMXS25USdrf2qnDOjkMtP8d7KeRAieFBCgCIsWJYk3G9MwXRPG2/PSFJ
	HYNjHsE0Ai+2nxxGMBTkW9JkHCLSfLc2hIhRAlqCG/hxQLXHLbfl7RI7VhR7nYsYzZt1H8Ffjl3
	KODglREwKBCzCM1+fGQQ6McCYPmDs6L2pZoIYTdZr7L+J6Qty0ALSQHTWP0coeHjQVvgx+6Fi1W
	eDEUyaecnh6S673d0SvjFvMZ9OYAeG3rFdRBfRuhGWcG8o/AM/M=
X-Received: by 2002:a05:693c:8116:b0:373:5561:8d06 with SMTP id 5a478bee46e88-3875220dd6dmr1066791eec.37.1796358912414;
        Thu, 03 Dec 2026 20:35:12 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm4248795eec.7.2026.12.03.20.35.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 20:35:12 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 5/8] firmware: Explicitly provide the .htif output section
Date: Thu,  3 Dec 2026 20:34:50 -0800
Message-ID: <20261204043505.2947233-6-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204043505.2947233-1-samuel.holland@sifive.com>
References: <20261204043505.2947233-1-samuel.holland@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_043515_301872_7BA211E8 
X-CRM114-Status: UNSURE (   9.47  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently we rely on the linker to implicitly allocate an output section
for the HTIF conduit. Make the layout explicit, so we ensure the section
lands in the correct PMP region.

Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 firmware/fw_base.ldS | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/firmware/fw_base.ldS b/firmware/fw_base.ldS
index 4063fe5d..4dbd9466 100644
--- a/firmware/fw_base.ldS
+++ b/firmware/fw_base.ldS
@@ -82,6 +82,11 @@
 		PROVIDE(_data_end = .);
 	}
 
+	.htif :
+	{
+		*(.htif)
+	}
+
 	. = ALIGN(0x1000); /* Ensure next section is page aligned */
 
 	.bss :
-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
