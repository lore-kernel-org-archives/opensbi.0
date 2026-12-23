Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CDB1606A31A
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 14:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i1Nm0hu4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=DnZUwDMk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Oaf9F4nQ9QRLNBTFSN1oTm3twnlIrhzDIilbFmWYObM=; b=i1Nm0hu40RQsUwY71ZQVWay6xt
	BY9wiKz7MQZs4QbYi4VRevwJzr5rsNjg7K2E06l7a8b887DWBoeuI9022hzkV6k7lZFPAwf4+m2mp
	0fyuLboS4cqG/sWt7Hw0j8Vj/hq2ALeBJTd9y/NCPwVqoR5nd9RGQo4P7z90rZ48oDBDbU422B/EF
	e0D73UhWMV/XCbghLdDpQHUWitm7DO9ReFTu68D6ssRWeScylMOT7tKzfETQjY+OtSmyp9HtZkXek
	bB2PomD1PcM1QIIEPX4MXu1OtPE/PWwwRlLcJqZ9zGr6F/ayMxJOTWV2Ez47hqNh8ClezkFJ+4ZA4
	m84T+Ixw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNAk-0000000DcEX-43wj;
	Wed, 23 Dec 2026 14:18:30 +0000
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNAh-0000000DcCu-296p
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 14:18:29 +0000
Received: by mail-dl1-x122c.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2663102c88.1
        for <opensbi@lists.infradead.org>; Wed, 23 Dec 2026 06:18:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798035506; x=1798640306; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oVFp1Y/cFNFnwMLOigvu5iZzgvh5boPxdmgpvdOVUf8=;
        b=DnZUwDMkLk+2IBI1/SnalIR5wy/He+MksQdnyto1Aq04GU9MkQLYWJDnWTtv8NWWS2
         wymXplSuWzI5sGyxsxCPIzrcB5G7NRCHeZ+EXuYAS0tVQA3UzMA5HmH18zsZV8FaoEnG
         sjMLdEnMx+dtkBrI6+W5/JO5c+rL3Ey65SzNtz87+tCo9QD4TU4algd0YcnHJcCiPqsV
         s8TvIpcXcYAFWm/MUq3y1TB7A5HJhYV2o06rkyzgTq766VMgsWTP0/fHT14kXcoM88e+
         ogl20q7/NQcBFWrqoHPNrDPIkkE/PIUp3KPXUR3WsJAr1Lpt5Sc0fGKG3+YXPiwfksbz
         AfSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035506; x=1798640306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oVFp1Y/cFNFnwMLOigvu5iZzgvh5boPxdmgpvdOVUf8=;
        b=ADn9ZRolZ3on/FytI1AjETYXTi90uQ9sm/rNJHHO424MoXvoDciYRiaqiv9hSdbAUh
         y/ZtICsJHtpCujDdqv34US/0OSiJdXYTUNVYWdVW+2AaKhQt8c1TAF7txTk6SqGl5/Xh
         V89QvZo8q+hDlc4hSMPZXLKmwwmanOtI9ZblFCXZlqJCciuK1j6TCLTxietjns45A9JH
         7PcfNanWx9X7lfG9y8eUGNQlXlHE5Xlo1FXMgzCClBqrLcwMAXlmMIeAr2nT8MZe2TBA
         Qt/k6YSqP9bni41r0IYR4WMdeYULK0DRMa10hu8tD2lSRm606KlaLL8eE4zaDoCYGRG1
         RIhw==
X-Gm-Message-State: AB4q+uG/h1ME4famuMYKa3VUKccubqyw9xK7jUH0HotvBoaFIknW27nA
	xPZhgwgHLEA+tEbNAdb+yuGLSBPHg9DuvvjyxjLQ/Eg9cAcTxQteALlGrN+0ghMvc8SmYZCxzgT
	iFdPS8ubsmTeiok0ktMareOMyX7+em6DQBUFwJdcYR9jVTkrzqGaFzVoki6ZcrGxUvQY65nwAUw
	vfltyVRmmi3KHg53s5HmkYzG6NbgB09vp1EdNVMN1aMcWOTt0Hl/pRfCU=
X-Gm-Gg: AZFdTZcFnYRsHETE2F6P1IyAU/9yPGt0G8j/+h35FbC32yKpoXQI9CsafivIzhTe5Up
	SWIKflECMGw0Hb+nqmfuHidjqkz1fZgnkYf1cH3wUz/NBnjIN4y1CjzcfqVVFDb3ehZiptKSSn0
	WgZsmry6Kno9tvW+NcFkymTVHDZ/3qG0KMSTJHITDvCEX5GGq1HBOew3c0j1iGcLB7bjynO191t
	0i13hQg4MP/M59n5Pp402g9zgP/1CemZ/6GAs8ippwv10mGOEJoy1c4YLdJflzU6Zi0a7Hwink0
	90d3wmDwUjnuuu1N7RbASHQpcSiUcpKyp7SDfqH2t769bfPjIfnLyJwXJ0kqmXtCX0due1gRWQI
	7BZjjM457t4lNcgttWZAc53Y5pfEZN7estgcqlgVwpcSCdWEx3SzAuuOgfkN6j/yGTQIGbya1JP
	cR3QK5IFd2ASEs6vRZ94WjKKzAs10KGSCvSEf0J0UG2+i4WOHlvgNdg5Koynd+csJqVXmUosKCz
	/dTQyjR1hnAlqypOURe84EKS62SDU3v5id210KowrcRFCSM+4jn99X/2GRqTtFMwehxSDVODNaS
	7qHsDTd4SSHWwpjKbYPHz5c3Td0AXO1xJK4k/IE8EcDXixu3VGL4W7FjVZgKZ1bbgOEJrZZR
X-Received: by 2002:a05:693c:2293:b0:376:37a2:87f3 with SMTP id 5a478bee46e88-38b277d405fmr7722659eec.31.1798035506222;
        Wed, 23 Dec 2026 06:18:26 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a2ffc12sm46016240eec.7.2026.12.23.06.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:18:25 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 2/5] Makefile: Include from platform_src_dir only when defined
Date: Wed, 23 Dec 2026 06:17:54 -0800
Message-ID: <20261223141823.2507421-3-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223141823.2507421-1-samuel.holland@sifive.com>
References: <20261223141823.2507421-1-samuel.holland@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_061827_571280_AEBC4E80 
X-CRM114-Status: UNSURE (   7.49  )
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

platform_src_dir is defined only when a platform is specified, so this
would add the nonexistent path `platform//include` to the preprocessor
search path when building libsbi.

Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 Makefile | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Makefile b/Makefile
index e8633776..bc78b72b 100644
--- a/Makefile
+++ b/Makefile
@@ -370,7 +370,9 @@ ifeq ($(CC_SUPPORT_WTHREAD_SAFETY_POINTER),y)
 GENFLAGS	+=	-Wthread-safety-pointer
 endif
 endif
+ifdef PLATFORM
 GENFLAGS	+=	-I$(platform_src_dir)/include
+endif
 GENFLAGS	+=	-I$(include_dir)
 ifneq ($(OPENSBI_VERSION_GIT),)
 GENFLAGS	+=	-DOPENSBI_VERSION_GIT="\"$(OPENSBI_VERSION_GIT)\""
-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
