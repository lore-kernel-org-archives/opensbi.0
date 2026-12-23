Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C99606A31A
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 14:18:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hraFYeC7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=lJ7yziXu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9APCRsskkBBFhsmxifF8Uwo7XUr9IraMUPwmB0Y61ak=; b=hraFYeC7X0sOyWzwmzBpEZZITS
	+TTQM95rEL5EjR2rDDBcXIYKQM8metwibkTw5NDWskuTNesLVPDvr0WkQnpKXmwXB4+5+9x5KV9OV
	E7QuZnW/qmZKYBT1zPMjcrIeSg5IFePqmZA2ZmSqJ+kFkJYTWmylqkpcTaonPQorv9KQnDj/48FdA
	5fuG4YtAKjYE0ICsRmQ2rCdgP5800o2DiIYyacqhhjGBWlbeJ2YY/YzvY2+mS7DMxxrfSryzJuEU6
	JXL4tVLlU+C5XUxdz7cfBY7JGXs6fi4Nxv3lidfX0IZio4cWsZb4ur7iervbszE98YI67Hd7u1B43
	zLh35cyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNAj-0000000DcDv-3gQm;
	Wed, 23 Dec 2026 14:18:29 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNAg-0000000DcCT-1Je3
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 14:18:28 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-3282db206d3so220343eec.0
        for <opensbi@lists.infradead.org>; Wed, 23 Dec 2026 06:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798035505; x=1798640305; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k0fF6macUF4qHcZEWJFN4/HPz6jk4qmzDGh0P570HQ4=;
        b=lJ7yziXu1m7Ph24xEOEGEA928jzommheJrwhKLix15B3KOx0tl9f1pLppm21NvhCl5
         EeNWYhORJPPdS1GPtpK2wAe1CrGudAiL4ad3iy+kx+IMV7sCtJf/PfsKmYvFtYRt74EV
         bbRSQiwvJHJNqV52rrZpu9D95hy/EnPdE4j6dswhEsOe9wvFDkEMslfwGC3nqlqxWG8n
         VsRT4jSLzmjAQJesZeWHFAJ+wPnpxNae4Ey+BJ3mf1B7TGO/lMZBIMPuvaMFJS/DZGVD
         xQ3rZrIshUrBn+L+pA/4Nccr1OFw1KgpQO2RW9idYjicqgpcHcVe8QsmdhmLXeTW5xeE
         L8Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035505; x=1798640305;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k0fF6macUF4qHcZEWJFN4/HPz6jk4qmzDGh0P570HQ4=;
        b=mmInCXyTLzF8lWdLGcCSASFo7K732PWbkG444ysa+hWUFi5EWZvlDR/6A4Nhyperlz
         KpkyQu25Ry+fl8Z2Kpe3Vvo/Nzcx7xDFVg18EKOT21j2srAJwZ4ydns2XAFzRDaEXTjg
         60+sQe3JiaDdPo+o9x6a1T9ziasGZVvm/ITpVgmqM3Ue2t6y+JR9YpcUOyZoP6e9cP5O
         iuHKC5HpUYz14baA1GSDIeQmQ4vHWsv31MwStZK0e2BgNXKP4XUi2AcIDoIYWI5oJZFV
         vWKQQ8wB/l271EKDWx6FjfB6eFQU89QLLcUWBEstr+4Z95v5y/+7++q31aye8CQEKe4J
         n+Xw==
X-Gm-Message-State: AB4q+uHyD28mbJG7jtho6j9+KLQisCt6G2THQO9Y1rRdhGtpuQrhTYn1
	dlTULqBSfrmGuyrrhjIg3IRqQnhFLmwoX+MuE80wZpEuMvk1aKtAhlTrkbbDFbmL0JfTkGTOAhy
	WmFsq3/gcUDnMPO5vKpWZFPgznvz1Fy3x+5wNt7nT7fPjbPSCKn3S9PmoINSqHGArjWDTeYvBqK
	/iFVA+Cu1NuB4PYVlu4KRnmoYJEij4bFAz32h01WkAsvSO65sn7JL5F9Q=
X-Gm-Gg: AZFdTZdXx2G8IPjeuZJYnHkk0Yd9o2m4wzi2fsvpCgv71Yp/ipIcZwEC+c3fxIgDaRA
	+mqYFILvucz4ZxkMojLJXj42kCvStpC8pGO7TZKKHJcGkqONPL/WQuIX+kB6pwB34MpYweGQ3ng
	9cLrKjNkvJUPiWwZukGX2NxNZ6MxL94d97M9aoMPMn0t80NkpMSK5+ce8fPEQlLrfRWYkD7PcS4
	X/GWFYO7ZeLncpB7hHPdOJBuvHSK/rLQtUZxUxLDbao6VWCLRdslSw7x6Zv72C1qfWA7tkNPZ7E
	WnizoTzbhX13b1oK3Xp1VXLpunYn5eguyUoQwP1+jx9f2WKZqLWDMHjGgk6Ak1xRWg7QiV8YeKn
	9KXWokhRDesizBgmEV+wMK0IoZgIwr7a45eXpgNv7waL9gaNgrbl8S8X09eVOlv/+ivn8e5k62a
	TY5paZ1q1vgFl4gUV4+O4lf9AH7p0tfYC4/qZvAUqo5x2akRV29esGC1lc38MyMgB++wWWnqwyC
	bRgQtCGnbiELknEKiyqIaTTFJOghKNvWadR3gpixLV2YSlvYQyIO+mRWw3hXIHsNhco4idFFu0Q
	oeQ+lqxU9Glu8l9hgIOKrc9RpspH7OaIRR6r+lfRJL2uDgaVtisJI6vg57UfA75rzC2MT/ZK
X-Received: by 2002:a05:7300:2149:b0:38a:d71f:103f with SMTP id 5a478bee46e88-38b181ea93dmr8371611eec.4.1798035505305;
        Wed, 23 Dec 2026 06:18:25 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a2ffc12sm46016240eec.7.2026.12.23.06.18.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:18:25 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 1/5] Makefile: Fix build after removing Kconfig files
Date: Wed, 23 Dec 2026 06:17:53 -0800
Message-ID: <20261223141823.2507421-2-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223141823.2507421-1-samuel.holland@sifive.com>
References: <20261223141823.2507421-1-samuel.holland@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_061826_355488_DEA2858E 
X-CRM114-Status: GOOD (  11.15  )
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

If a Kconfig file is removed, the next build fails with:
  make: *** No rule to make target '.../Kconfig', needed by '.../.config'.  Stop.

This is because KCONFIG_AUTOCMD adds a rule to re-run genconfig.py when
any file in KCONFIG_AUTOLIST is modified; this list contains all
(transitively) included Kconfig files. One of the files referenced by
this rule was removed, and make doesn't know how to rebuild it.

The fix is to tell make that a no-op command will rebuild the missing
Kconfig file. Even though this does not actually create any file, make
will consider the file updated, and re-run genconfig.py. Either the
missing Kconfig file is no longer included by any other Kconfig file,
and the build will proceed normally, or genconfig.py will detect the
missing file and exit with an error.

Fixes: 662e631ccef2 ("Makefile: Add initial kconfig support for each platform")
Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 Makefile | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Makefile b/Makefile
index 242b516c..e8633776 100644
--- a/Makefile
+++ b/Makefile
@@ -276,6 +276,9 @@ $(KCONFIG_AUTOCMD): $(KCONFIG_AUTOLIST)
 	$(CMD_PREFIX)printf "%s: " $(KCONFIG_CONFIG) > $(KCONFIG_AUTOCMD)
 	$(CMD_PREFIX)cat $(KCONFIG_AUTOLIST) | tr '\n' ' ' >> $(KCONFIG_AUTOCMD)
 
+# KCONFIG_AUTOCMD may reference missing files; do not try to rebuild them
+%/Kconfig:;
+
 include $(KCONFIG_AUTOCONFIG)
 include $(KCONFIG_AUTOCMD)
 endif
-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
