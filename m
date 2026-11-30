Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A9EF606A32E
	for <opensbi@archiver.kernel.org>; Mon, 30 Nov 2026 10:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zTtI7okj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=VSUsM3iF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MHPRTBK+V+ZhqSgFxbXOZUosqXrkHymfsiBOSExp6dM=; b=zTtI7okjflcIcUnj6WKePQVQ4X
	cDan56gRFnXIlhfgdFKqU78s70Lvxtmyfb5y3zstxNx2TcW9umPxg7XB4V93LSuN6ltj6/UaL+W8+
	nt0CIX0bB4aaX4d4rIXct5aZ9iNwyf2Xw2cKYJMs4wxdzSw1yX5zms1g2DyLQ3NLFUXPORsFL/Ll/
	dxn6vM1tcdQbwWYYHmhM+Dqf+wnn0XuSwj1Mr532IikIQMQCYgWvcW/OFQ5RkkLLpGoWgfvL//kbX
	p/uQBnYUj/kgP3KNvlhtfmqiSS02UWN5F+QxSlj7emcSt4FinrYSoaHRBxUGSTOlNVGa16GNgTIIL
	L7/1MVkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyNC-0000000453z-2xnP;
	Mon, 30 Nov 2026 10:12:38 +0000
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyN6-000000044wE-13Aw
	for opensbi@lists.infradead.org;
	Mon, 30 Nov 2026 10:12:36 +0000
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so6940847b3a.3
        for <opensbi@lists.infradead.org>; Mon, 30 Nov 2026 02:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796033551; x=1796638351; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9K4GbvZUjvgLQtzgN1nSZ6y1AkZ+OXZiptbb/nZqvX0=;
        b=VSUsM3iFTcI5MkWqI7HUxm+FB8r6rzIHYclpZ0xbSsGbi4MAzrfvyzxMx+IpNkhrEp
         pW2VfCuy3r8a1xh5VBFYqindrhw1CsHnPUshlxzES/DCTqlp8CAT7f9FIbLUNPw7I6Hq
         srRVmBs5nBeKfdPp8lpXkTcAZ3f03Gzgl/60dluaFZgsG1PZcsrAR+I2xYBv4Uj7UQyl
         dRTKTRL02r0/0q3/ee41muP66YVEgP/Qk9MiuXruiwZUU4teUoQgHRpfjbsys1tFIBFG
         mq9eRIIAuiS+a6zB9h1T8+mI5F2yNXmZrlnXNukur1z+SCvZhWeOmcn5VkuurG0hWsbS
         06NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033551; x=1796638351;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9K4GbvZUjvgLQtzgN1nSZ6y1AkZ+OXZiptbb/nZqvX0=;
        b=RuAQ3CkouM2MgBArDKNcSbKGesl6Nr1HThTaE/5/ACVQPY8C4FtzIEJM66Qv/tId1p
         cuVX8vf8bVm3jWYcZCw52/i3tCGJ0OsZ7T9OdSOowfS+wghb4DHxJ/0or12dAOBNycRc
         6SP87wnOpuevamkD2jgAGre4Ej8NPJn5stKTxbXdE4JAHBCRpi6qTVZ+bheYXCzeBaEe
         vP0OICXLt9DJyI8RxyjVc2i3fqqlw+Xfb0fZxy9vXBfWdUOpAKzM4TmOB0zQp5zfVgj9
         vElQrl9yvmq2uUJ1yiirfKPa0W72RJ8AyBeYfXVpYZDuXAjzPt7kUwgbSvrcLU/8zowd
         fEyA==
X-Gm-Message-State: APuU4Z/6FW0n6hO53aBMC6C9/XI4WObIeakTpnA/lCMS3jam7lUTrhC2
	6T0Rd296pBNqdqblSyCb3BX3vd7joDF0i6gLNls6tc+2YMBlTTfc8UpWOHeV3igbSJTo+sw8zge
	QpJpT+eeSd+Omlbc1TQYYS/cxpTIz0RMgTiE0LLPxxd0Hv1EVYZMoIxVwlSyIPp6fOg0SkcATvn
	TDyo2kfevB+3+JFz3dwhMBC6rxmvO1UZdnDrOAsfqd39Chl2nP+YSEUw==
X-Gm-Gg: AZFdTZeh1X4OWGdBxYMqh2Qpsc+ARoybg1bEXj5hcvAGcrOiLIjxGOG8icJotgSaqmr
	Hei5LBCJfEQ/7LaZuIVU/udpFD6CrcempfiL1fv2ILyMZBT2sHezbTtYTTUb5fRfqtj6LIGJ6fW
	kaxiLoM+5vk2Pin661wb16b8dNXzo30LJT9a4JbuyUViuTEeHJSBZt8xqUoG5/G4C5x1+CGfVfB
	Alwg6rNeiI5irNSWX0fYDVgrXtpg8WQ0SL/CEve1I2u3+VqBkysUcBbYd9EOK0tv7yXxtef1fcX
	6akKyxfNnj/F/nDTyRm7Ux0O4OfMgsceZiMrLvJ8MRyIbbKiwjb4g5v/kZ1mhX7NchJ5P/LE5hC
	uTOW+2pNR/Zj9fShppe/xOS3gKobpv3NY1lTo0e0IK6sim3RpHllqql0QzwTEtXaQVWnTeyj6ig
	f5cSXgu9yUJl+UP1zQlZ36C/kR4Rcw0TaXCsNXxIRVBxWneOvXNfO/rJty+rjVtPhQWGf9CxnJd
	VKyqgkmVCILQgx+KYkvJUVOqGx+WQLDN26vL5F6aVHm46Ej0jqvHwGqnIlmRxxDrTycHqtwaKfr
	v/SGWNvrnH6Sb+A/fK6+QiciL/4=
X-Received: by 2002:a05:6a21:3b8e:b0:3de:4c08:174 with SMTP id adf61e73a8af0-4014d457f6emr36894260637.33.1796033551128;
        Mon, 30 Nov 2026 02:12:31 -0800 (PST)
Received: from localhost ([136.226.240.199])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc8829sm17732372a12.8.2026.11.30.02.12.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:12:30 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: opensbi@lists.infradead.org,
	anup@brainfault.org
Cc: ganboing@gmail.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	Yu-Chien Peter Lin <peter.lin@sifive.com>
Subject: [RFC PATCH 14/23] lib: sbi: pmu: handle temporary shmem map and unmap errors
Date: Mon, 30 Nov 2026 18:11:38 +0800
Message-Id: <20261130101147.3270879-15-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101147.3270879-1-peter.lin@sifive.com>
References: <20261130101147.3270879-1-peter.lin@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_021232_316007_D44F5C4D 
X-CRM114-Status: GOOD (  11.53  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sbi_pmu_event_get_info() accesses the S-mode event info array between
sbi_hart_protection_temp_map_range() and
sbi_hart_protection_temp_unmap_range() but ignores both return values.
With Smepmp the temporary mapping is verified and can fail, and M-mode
must not touch the array without a valid mapping.

Return SBI_ERR_FAILED without accessing the array when the mapping
fails, and report a failed unmap instead of returning success. When
an earlier error exists, keep that error code.

Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
---
 lib/sbi/sbi_pmu.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/lib/sbi/sbi_pmu.c b/lib/sbi/sbi_pmu.c
index f33238d8..1a5a80ba 100644
--- a/lib/sbi/sbi_pmu.c
+++ b/lib/sbi/sbi_pmu.c
@@ -1136,7 +1136,8 @@ int sbi_pmu_event_get_info(unsigned long shmem_phys_lo, unsigned long shmem_phys
 					 SBI_DOMAIN_READ | SBI_DOMAIN_WRITE))
 		return SBI_ERR_INVALID_ADDRESS;
 
-	sbi_hart_protection_temp_map_range(shmem_phys_lo, shmem_size);
+	if (sbi_hart_protection_temp_map_range(shmem_phys_lo, shmem_size))
+		return SBI_ERR_FAILED;
 
 	einfo = (struct sbi_pmu_event_info *)(shmem_phys_lo);
 	for (i = 0; i < num_events; i++) {
@@ -1190,7 +1191,9 @@ int sbi_pmu_event_get_info(unsigned long shmem_phys_lo, unsigned long shmem_phys
 	}
 
 out_unmap:
-	sbi_hart_protection_temp_unmap_range(shmem_phys_lo, shmem_size);
+	if (sbi_hart_protection_temp_unmap_range(shmem_phys_lo, shmem_size) &&
+	    !ret)
+		ret = SBI_ERR_FAILED;
 
 	return ret;
 }
-- 
2.43.7


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
