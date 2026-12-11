Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D3B4606A31A
	for <opensbi@archiver.kernel.org>; Fri, 11 Dec 2026 16:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pPDs7xmg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+I2cuj2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=c8ZnjdNg0AjxNJQ/VXJriENGyKeejabg8gFlrq7Eaxw=; b=pPDs7xmg+lWvQNU9PUQimiG6tY
	EYJb6mLewnOfg4mP3nZK2SRDp5NEEMD2VCa5VhKuDnCHXEb6lUfF5GFjMfbFFEZDrxOSLkmE6tUsl
	El58UB4deYMbzpzmTmgBE7HWcc1oduiUdPVlFl9Xw1B7B92qZFGRG/6uVzjN03CDjPnR/d4JN0aBY
	tNanIKrwECk6GgbFO+L30PXwIiXkL4OiOWI2/OoCMdlWUrwPMCQkKbVPSxYo+UHpRTiKRlJU+NejW
	0x2LWR7PuXlgJixeQYmFQ26wrHGnuwfaNxdsLWh0I/2EzkBJ+9wg7K+Jrbz+8epSB8XnrSZCz+zhu
	wiNd1kqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3SF-00000001J9g-3tsT;
	Fri, 11 Dec 2026 16:26:43 +0000
Received: from mail-qk1-x72e.google.com ([2607:f8b0:4864:20::72e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3SD-00000001J7S-1Jk5
	for opensbi@lists.infradead.org;
	Fri, 11 Dec 2026 16:26:42 +0000
Received: by mail-qk1-x72e.google.com with SMTP id af79cd13be357-93f3c616c84so74044585a.1
        for <opensbi@lists.infradead.org>; Fri, 11 Dec 2026 08:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006400; x=1797611200; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RuABv0bSqnVpmzVyucaNelLjrKZqVA4gWJXLsn2u7ck=;
        b=m+I2cuj2UJnsseQzMO3b1vGox2khJYzYWmTjWqqFebh1AP1T7CNFzjKPoGgL3vEFt8
         V2asbRNQFs8se/6oiGuiBhdgKiq9b5Jk9OCfHTNnfyaHZdBcFH95+s2sFx5bepkm/SOu
         wp2DaMsAC7A6LNvx/Iw96Im+hno67/ScziR6tukSNBQcF5lCzUTmjB6cXA5EBySQ7kAq
         kkJZGMNPMfwVPEe7TSfYK6b9SkWMxBqDUhJ7baFYtnl12HwgZFuDrelmroph8n+/F/GG
         AJtSCuyrzBcQ0x5OCLXTCOdCOsKakFy59FGM2+PaRnrgUaSQKpokwlT0joPec23NQ6CI
         1nAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006400; x=1797611200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RuABv0bSqnVpmzVyucaNelLjrKZqVA4gWJXLsn2u7ck=;
        b=dGCPRVCiNF3ZdywgQAx+RUnP+LK+2dzDk8eSlXCct9VVJCFvzZnyGyQxhPNbvFvQrQ
         GORXTQoaMZK92NcCe1gXX5TimmUwIxLnk2St9tvKeM2RVnCb9TqaLYfOUke7s0JZ6wWR
         yVc29VxYf+eHIFFYDpYaalgXiUShgUv8Eo1yZNkpIe+IAkoz/syZl5T1DSe6J9ID68r0
         Ar4HnZIIKts7mpYKrc2PXxYDQ1suZQP1usSngwSGJLLEjuw83ttgT+ZvhWFDE5pKumyh
         W0l9OmnRYvH64gSNIMV/0K/1AdtgGCIU1Wh9/1DzhZhcBoI72CXJ9VRNc20aPXGLn3+a
         1ckg==
X-Gm-Message-State: APuU4Z/1Ek+IAEi+Hkq6Cmmm1//puSwReO06CZQbJiEBu51rJvePYCZB
	AoUbabYmQr2oSweysnU7ib7oLqTZIVROwP3ZHnA2sEYwv67N4SIvKCNwIgq41g==
X-Gm-Gg: AZFdTZcIbX/Fw5o5eUWArjav/wXOY3nTWcXUTgZD2MX2ad5E52d3/oUczopNylPxbdP
	AtytLaHXZv9EQBmrEgu/kDAzRO21V8PXxYxYEkvnHF9abqch3pJdS1+f/GBcPsATXL5v7Lm1f9z
	QpFktavpRCk3oV1zwN9+96TNgoNXeNIzZq76WwGUogewlkUfdAe3NI6oSabfdNJMfBeV/tf3JME
	oZ3vNN+L1Q0ZMGFAVKMAem3KQ4x1DXLuDmMmMOlH0Tv65Da4Fc/o1DgsJVCasFFCAliqe8SUImJ
	CQJU+tha9tg8NRiBulDMebG/N/otMOj17YWBswV6IRjZHbPFwwE4ab6Q1iebG4ZGlfdYEQdrTuo
	PqDVqA/G48CLfWYzdwDzGALzeuLzzgrIY6ihO7nqVr1mivSayBiJzR/69RDtpep6taesQA3ydwY
	FCnBA6egquonnZJNDBIXVD3JbaN+JhB7UpY0oSdBJX4wrSPW2G6K0Jgvo+BYK2InLfM9Jn8x96/
	GGv7tyHwVEu+qW9PaZgkpmRUw66xJcbSBtiaQYc9Lj/Va5912G2qmLG6bSVXc1eZop1KYBvHDkC
	1IU66DuCbUJwy3UZeRMJIWDN4o8nKGAK6frS38W0Wh3KuhQCbMa1KBgDWduVdXCDkQFpkJUlalW
	BnosYUJEaEC7eef/Tj4mrWPZEJBLdB3/o0i6oo9r9hRhw1uv8fqlXgYTyf+wQkGmx0i2bXEPlW0
	7N/w==
X-Received: by 2002:a05:620a:17a0:b0:944:907:8f64 with SMTP id af79cd13be357-94ae6def9e8mr454193785a.67.1797006399941;
        Fri, 11 Dec 2026 08:26:39 -0800 (PST)
Received: from ubuntu.localdomain (bras-base-mankon0407w-grc-23-65-95-109-35.dsl.bell.ca. [65.95.109.35])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be1aafsm267141885a.9.2026.12.11.08.26.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:26:39 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org,
	anup.patel@oss.qualcomm.com,
	scott@riscstar.com,
	raymond.mao@riscstar.com,
	robin.randhawa@sifive.com,
	samuel.holland@sifive.com,
	peter.lin@sifive.com
Subject: [PATCH v4 2/7] lib: utils: fdt: add scalar property parsing helpers
Date: Fri, 11 Dec 2026 11:26:20 -0500
Message-Id: <20261211162625.47298-3-raymondmaoca@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211162625.47298-1-raymondmaoca@gmail.com>
References: <20261211162625.47298-1-raymondmaoca@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_082641_385345_814CAD68 
X-CRM114-Status: UNSURE (   8.88  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Raymond Mao <raymond.mao@riscstar.com>

Add helpers to read single u32 and u64 properties from an FDT node.
Check the property length before converting the big-endian cells and
return an error for missing or malformed properties.

Signed-off-by: Raymond Mao <raymond.mao@riscstar.com>
---
 include/sbi_utils/fdt/fdt_helper.h |  6 +++++
 lib/utils/fdt/fdt_helper.c         | 38 ++++++++++++++++++++++++++++++
 2 files changed, 44 insertions(+)

diff --git a/include/sbi_utils/fdt/fdt_helper.h b/include/sbi_utils/fdt/fdt_helper.h
index 75a564d1..c33fe735 100644
--- a/include/sbi_utils/fdt/fdt_helper.h
+++ b/include/sbi_utils/fdt/fdt_helper.h
@@ -50,6 +50,12 @@ int fdt_parse_hart_id(const void *fdt, int cpu_offset, u32 *hartid);
 
 int fdt_parse_max_enabled_hart_id(const void *fdt, u32 *max_hartid);
 
+int fdt_parse_u32(const void *fdt, int nodeoff, const char *prop_name,
+		  u32 *out_val);
+
+int fdt_parse_u64(const void *fdt, int nodeoff, const char *prop_name,
+		  u64 *out_val);
+
 int fdt_parse_cbom_block_size(const void *fdt, int cpu_offset, unsigned long  *cbom_block_size);
 
 int fdt_parse_timebase_frequency(const void *fdt, unsigned long *freq);
diff --git a/lib/utils/fdt/fdt_helper.c b/lib/utils/fdt/fdt_helper.c
index fdd25648..5d91a254 100644
--- a/lib/utils/fdt/fdt_helper.c
+++ b/lib/utils/fdt/fdt_helper.c
@@ -250,6 +250,44 @@ int fdt_parse_hart_id(const void *fdt, int cpu_offset, u32 *hartid)
 	return 0;
 }
 
+int fdt_parse_u32(const void *fdt, int nodeoff, const char *prop_name,
+		  u32 *out_val)
+{
+	const fdt32_t *prop;
+	int len;
+
+	if (!fdt || nodeoff < 0 || !prop_name || !out_val)
+		return SBI_EINVAL;
+
+	prop = fdt_getprop(fdt, nodeoff, prop_name, &len);
+	if (!prop)
+		return SBI_ENOENT;
+	if (len != (int)sizeof(fdt32_t))
+		return SBI_EINVAL;
+
+	*out_val = fdt32_to_cpu(prop[0]);
+	return 0;
+}
+
+int fdt_parse_u64(const void *fdt, int nodeoff, const char *prop_name,
+		  u64 *out_val)
+{
+	const fdt32_t *prop;
+	int len;
+
+	if (!fdt || nodeoff < 0 || !prop_name || !out_val)
+		return SBI_EINVAL;
+
+	prop = fdt_getprop(fdt, nodeoff, prop_name, &len);
+	if (!prop)
+		return SBI_ENOENT;
+	if (len != (int)(2 * sizeof(fdt32_t)))
+		return SBI_EINVAL;
+
+	*out_val = ((u64)fdt32_to_cpu(prop[0]) << 32) | fdt32_to_cpu(prop[1]);
+	return 0;
+}
+
 int fdt_parse_cbom_block_size(const void *fdt, int cpu_offset, unsigned long *cbom_block_size)
 {
 	int len;
-- 
2.25.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
