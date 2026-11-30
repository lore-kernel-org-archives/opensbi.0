Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45623606A32C
	for <opensbi@archiver.kernel.org>; Mon, 30 Nov 2026 10:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iundzDVr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=HcYknxRx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gBMfGTYVkzyMyEeu+KL8I6Bs6covvdyAo686P3OCnUI=; b=iundzDVro1rwxq4vdD0BlANOFy
	HBS38xb3pMrkvtRsb4KlNr5O4RhW3aLxpiTh2hEIT1Aa/BYRgA+cirET2H9olC0ULlatTvy4DUqls
	GzKivhcKOg9d0qj7oqZstnwkrc5JH1zC3eV10Up30sUXDSw5FPxTu+NKwRTtHZUupP4xApcbTfPeb
	gPB81o2j4soL7zlMQgAyLbajrqjuuHJLUSoINSk5jeFQg6stMl3+semgg0DpcJhEdFivUL4dXkor+
	Mc33SGslxitwnTBBUUNlW2/IgsNpgkiZ1cpDSxnP9TDbQ1lzU1Hdy5UWR+h1E4dGWqS3w8lpPbjQN
	TEtoNoVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyNC-0000000453r-2SPg;
	Mon, 30 Nov 2026 10:12:38 +0000
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyN3-000000044sn-1nKR
	for opensbi@lists.infradead.org;
	Mon, 30 Nov 2026 10:12:35 +0000
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2f05bc71e01so42369875ad.0
        for <opensbi@lists.infradead.org>; Mon, 30 Nov 2026 02:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796033548; x=1796638348; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/9XvAZjRIrEZSNm22h8CjwpSbGjoBvSXAK8X3obGPTY=;
        b=HcYknxRxdSl6DYiARgNPSzc4nK7YLZ8OD29eDlZfJIvAeT4R3sS3vhBKTXrNJ8H3Vn
         eg34nA+mD+xrZm0w1ny1klwOgeDPTxZVb2Orol1xFYZWEECg26IWV7B5JPeNrbIF+gTZ
         5bZp4zuGbPRDqVX39ejSsL44Aw3ZgEsaPFvh1sHlCk+Q0R0jpucxlfSwYb63Z2vty/s3
         k10TKDQb2M52lccDVTtDCq/rkm/qfEavurMhffkQrli/0NiHpTQBmLcpJOYSV4CELwzN
         bdqG5UNiM0lR+bdtIb657w8sZ8t4C3jkr6Xp8nOu+BUDV8QgRSvudDH+Pc1zCWJGYcwE
         V96A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033548; x=1796638348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/9XvAZjRIrEZSNm22h8CjwpSbGjoBvSXAK8X3obGPTY=;
        b=e8NJkmQjFXvLAY7Q9AqLKx0WhyH9EHdZlPNkbvcXs3YNDaixRcT7Bre3ng+MPiiNJ5
         Es7TMV7FOzjiI7fFBvt5iXXm1sNo1w9RNLZHcrFb/seb4OR8gNajenCSsXKeM1cPSCIe
         GxwjUw7I+Zlt+cfeNEWK/KYyLiCfsNwSQOo/5VxE4AEt3ICH8ZQHNzTUnHs0WBTBhQFa
         xd5fauXXOwvwnje2772V0KYfv+++mF0ZBK9nx6S0MH63kVWF9ioxPZHpAToZQ2BG1+5k
         q2GD6TC7os3skbFsEVbaKYq+zlro3UIQRIHefCT2ysSyEBbY1HukAsxFzccE8rZ8Bh+v
         XKGQ==
X-Gm-Message-State: APuU4Z/P/Fxg/sc4xQA2Y2Bv5naqp7yhd23L9/gYPhIxFWgUe3hE2dcn
	sFWAgDLqy31jKIsPvGY5vnAtpag6TvtH1zU34zXGQFwxcXpmXaS4uyZXnG/Ouc84aOuQqflPhIV
	1EsGD3rMeaWjBWfjxwTJi4KO8Hans85As/qpxq9v6LNJInoO/tuMPRysFvyCSL1mwS/te2kRvJH
	TLMi4ZqxSQk8HlA/SIPhHY+Nat9EtUwJ5Z34L1xJG6L8UGvvndvYS+1w==
X-Gm-Gg: AZFdTZfKgQu835VFsChnUjymJFXPjgASiodyM+QilhQB314hFVKTLSardDSqAAraQzf
	vCV9l7PDba1gY82e8pznPz/Nb4VlSgiYxaP9gsOJ2JNy08hYhl2Ei3N+P+sv61AoFW1CIqntIoU
	PDi7PWfOdf1V2TIY2ubo0HY3mkeslWWwH+U3w3nx2k1dyygFFP9VVzpF3O5CIWsk4GJh+wV0Igx
	8p7kgXqTq9ELUkv/A8gbWOSz+5o+9+b4/m852rDmz4gedmRHTnjinRzD0KdB60e12f0xOxAMcDm
	PIp0ewfveRZHFrISeOJKz1M2Qd2LjBR5aVTbgWMXolY9t2cnT6g6A9+m+v7hc7aRNwN9vvYpKNc
	OVXsGbUIs3FzFQmDY78sTsALoE2q+6GWOWSWjay64XPfJBvmg08ipNHwtjnWU6PseJx7gOm6/IZ
	Qiq2iLm3FB7NAjh2dmJOmiseSIKyWftemHu0b13nUx4/BD1t11GTSxjCVQfAxdfHP1GVQOBuFjT
	jSpdie/j7Bv7hDFy9Cr1V3WhjIhinCz1Ob92V3Pap/M6v1GaDb8VubWQTM9F4Hwa6IWTCmIv06W
	JeWnj2d6qHL1MlxBehv9cns7aE9PEGDMGvKjKRx/tiV63Lgm
X-Received: by 2002:a17:902:ce82:b0:2ef:ed4d:d694 with SMTP id d9443c01a7336-2f03ef3d33amr348203445ad.4.1796033548262;
        Mon, 30 Nov 2026 02:12:28 -0800 (PST)
Received: from localhost ([136.226.240.199])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c42a6sm164194805ad.23.2026.11.30.02.12.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:12:27 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: opensbi@lists.infradead.org,
	anup@brainfault.org
Cc: ganboing@gmail.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	Yu-Chien Peter Lin <peter.lin@sifive.com>
Subject: [RFC PATCH 13/23] lib: sbi: mpxy: handle temporary shmem map and unmap errors
Date: Mon, 30 Nov 2026 18:11:37 +0800
Message-Id: <20261130101147.3270879-14-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101147.3270879-1-peter.lin@sifive.com>
References: <20261130101147.3270879-1-peter.lin@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_021230_609401_DA03056B 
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MPXY calls access the S-mode shared memory between
sbi_hart_protection_temp_map_range() and
sbi_hart_protection_temp_unmap_range() but ignore both return values.
With Smepmp the temporary mapping is verified and can fail, and M-mode
must not touch the shared memory without a valid mapping.

Return SBI_ERR_FAILED without accessing the shared memory when the
mapping fails, and report a failed unmap instead of returning success.
When a call already fails for another reason, keep that error code.

Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
---
 lib/sbi/sbi_mpxy.c | 61 ++++++++++++++++++++++++++++++++++------------
 1 file changed, 45 insertions(+), 16 deletions(-)

diff --git a/lib/sbi/sbi_mpxy.c b/lib/sbi/sbi_mpxy.c
index a09a09dc..1f50569e 100644
--- a/lib/sbi/sbi_mpxy.c
+++ b/lib/sbi/sbi_mpxy.c
@@ -401,10 +401,14 @@ int sbi_mpxy_set_shmem(unsigned long shmem_phys_lo,
 	if (flags == SBI_EXT_MPXY_SHMEM_FLAG_OVERWRITE_RETURN) {
 		ret_buf = (unsigned long *)(ulong)SHMEM_PHYS_ADDR(shmem_phys_hi,
 								  shmem_phys_lo);
-		sbi_hart_protection_temp_map_range((unsigned long)ret_buf, mpxy_shmem_size);
+		if (sbi_hart_protection_temp_map_range((unsigned long)ret_buf,
+						       mpxy_shmem_size))
+			return SBI_ERR_FAILED;
 		ret_buf[0] = cpu_to_lle(ms->shmem.shmem_addr_lo);
 		ret_buf[1] = cpu_to_lle(ms->shmem.shmem_addr_hi);
-		sbi_hart_protection_temp_unmap_range((unsigned long)ret_buf, mpxy_shmem_size);
+		if (sbi_hart_protection_temp_unmap_range((unsigned long)ret_buf,
+							 mpxy_shmem_size))
+			return SBI_ERR_FAILED;
 	}
 
 	/** Setup the new shared memory */
@@ -436,7 +440,9 @@ int sbi_mpxy_get_channel_ids(u32 start_index)
 		return SBI_ERR_INVALID_PARAM;
 
 	shmem_base = hart_shmem_base(ms);
-	sbi_hart_protection_temp_map_range((unsigned long)hart_shmem_base(ms), mpxy_shmem_size);
+	if (sbi_hart_protection_temp_map_range((unsigned long)shmem_base,
+					       mpxy_shmem_size))
+		return SBI_ERR_FAILED;
 
 	/** number of channel ids which can be stored in shmem adjusting
 	 * for remaining and returned fields */
@@ -466,7 +472,9 @@ int sbi_mpxy_get_channel_ids(u32 start_index)
 	shmem_base[0] = cpu_to_le32(remaining);
 	shmem_base[1] = cpu_to_le32(returned);
 
-	sbi_hart_protection_temp_unmap_range((unsigned long)hart_shmem_base(ms), mpxy_shmem_size);
+	if (sbi_hart_protection_temp_unmap_range((unsigned long)shmem_base,
+						 mpxy_shmem_size))
+		return SBI_ERR_FAILED;
 
 	return SBI_SUCCESS;
 }
@@ -475,7 +483,7 @@ int sbi_mpxy_read_attrs(u32 channel_id, u32 base_attr_id, u32 attr_count)
 {
 	struct mpxy_state *ms = sbi_domain_mpxy_state_thishart_ptr();
 	struct sbi_domain *dom = sbi_domain_thishart_ptr();
-	int ret = SBI_SUCCESS;
+	int ret = SBI_SUCCESS, rc;
 	void *shmem_base;
 	u32 *attr_ptr;
 	u64 end_id;
@@ -499,7 +507,9 @@ int sbi_mpxy_read_attrs(u32 channel_id, u32 base_attr_id, u32 attr_count)
 	shmem_base = hart_shmem_base(ms);
 	end_id = (u64)base_attr_id + attr_count - 1;
 
-	sbi_hart_protection_temp_map_range((unsigned long)hart_shmem_base(ms), mpxy_shmem_size);
+	if (sbi_hart_protection_temp_map_range((unsigned long)shmem_base,
+					       mpxy_shmem_size))
+		return SBI_ERR_FAILED;
 
 	/* Standard attributes range check */
 	if (mpxy_is_std_attr(base_attr_id)) {
@@ -538,7 +548,10 @@ int sbi_mpxy_read_attrs(u32 channel_id, u32 base_attr_id, u32 attr_count)
 					       base_attr_id, attr_count);
 	}
 out:
-	sbi_hart_protection_temp_unmap_range((unsigned long)hart_shmem_base(ms), mpxy_shmem_size);
+	rc = sbi_hart_protection_temp_unmap_range((unsigned long)shmem_base,
+						  mpxy_shmem_size);
+	if (rc && !ret)
+		ret = SBI_ERR_FAILED;
 	return ret;
 }
 
@@ -629,7 +642,7 @@ int sbi_mpxy_write_attrs(u32 channel_id, u32 base_attr_id, u32 attr_count)
 	struct sbi_domain *dom = sbi_domain_thishart_ptr();
 	u32 *mem_ptr, attr_id, attr_val;
 	struct sbi_mpxy_channel *channel;
-	int ret, mem_idx;
+	int ret, rc, mem_idx;
 	void *shmem_base;
 	u64 end_id;
 
@@ -652,7 +665,9 @@ int sbi_mpxy_write_attrs(u32 channel_id, u32 base_attr_id, u32 attr_count)
 	shmem_base = hart_shmem_base(ms);
 	end_id = (u64)base_attr_id + attr_count - 1;
 
-	sbi_hart_protection_temp_map_range((unsigned long)shmem_base, mpxy_shmem_size);
+	if (sbi_hart_protection_temp_map_range((unsigned long)shmem_base,
+					       mpxy_shmem_size))
+		return SBI_ERR_FAILED;
 
 	mem_ptr = (u32 *)shmem_base;
 
@@ -709,7 +724,10 @@ int sbi_mpxy_write_attrs(u32 channel_id, u32 base_attr_id, u32 attr_count)
 					       base_attr_id, attr_count);
 	}
 out:
-	sbi_hart_protection_temp_unmap_range((unsigned long)shmem_base, mpxy_shmem_size);
+	rc = sbi_hart_protection_temp_unmap_range((unsigned long)shmem_base,
+						  mpxy_shmem_size);
+	if (rc && !ret)
+		ret = SBI_ERR_FAILED;
 	return ret;
 }
 
@@ -722,7 +740,7 @@ int sbi_mpxy_send_message(u32 channel_id, u8 msg_id,
 	void *shmem_base, *resp_buf;
 	u32 resp_bufsize;
 	struct sbi_domain *dom = sbi_domain_thishart_ptr();
-	int ret;
+	int ret, rc;
 
 	if (!mpxy_shmem_enabled(ms))
 		return SBI_ERR_NO_SHMEM;
@@ -742,7 +760,9 @@ int sbi_mpxy_send_message(u32 channel_id, u8 msg_id,
 		return SBI_ERR_INVALID_PARAM;
 
 	shmem_base = hart_shmem_base(ms);
-	sbi_hart_protection_temp_map_range((unsigned long)shmem_base, mpxy_shmem_size);
+	if (sbi_hart_protection_temp_map_range((unsigned long)shmem_base,
+					       mpxy_shmem_size))
+		return SBI_ERR_FAILED;
 
 	if (resp_data_len) {
 		resp_buf = shmem_base;
@@ -759,7 +779,10 @@ int sbi_mpxy_send_message(u32 channel_id, u8 msg_id,
 							     msg_data_len);
 	}
 
-	sbi_hart_protection_temp_unmap_range((unsigned long)shmem_base, mpxy_shmem_size);
+	rc = sbi_hart_protection_temp_unmap_range((unsigned long)shmem_base,
+						  mpxy_shmem_size);
+	if (rc && !ret)
+		ret = SBI_ERR_FAILED;
 
 	if (ret == SBI_ERR_TIMEOUT || ret == SBI_ERR_IO)
 		return ret;
@@ -780,7 +803,7 @@ int sbi_mpxy_get_notification_events(u32 channel_id, unsigned long *events_len)
 	struct sbi_mpxy_channel *channel;
 	void *eventsbuf, *shmem_base;
 	struct sbi_domain *dom = sbi_domain_thishart_ptr();
-	int ret;
+	int ret, rc;
 
 	if (!mpxy_shmem_enabled(ms))
 		return SBI_ERR_NO_SHMEM;
@@ -790,16 +813,22 @@ int sbi_mpxy_get_notification_events(u32 channel_id, unsigned long *events_len)
 		return SBI_ERR_NOT_SUPPORTED;
 
 	shmem_base = hart_shmem_base(ms);
-	sbi_hart_protection_temp_map_range((unsigned long)shmem_base, mpxy_shmem_size);
+	if (sbi_hart_protection_temp_map_range((unsigned long)shmem_base,
+					       mpxy_shmem_size))
+		return SBI_ERR_FAILED;
 	eventsbuf = shmem_base;
 	ret = channel->get_notification_events(channel, eventsbuf,
 					       mpxy_shmem_size,
 					       events_len);
-	sbi_hart_protection_temp_unmap_range((unsigned long)shmem_base, mpxy_shmem_size);
+	rc = sbi_hart_protection_temp_unmap_range((unsigned long)shmem_base,
+						  mpxy_shmem_size);
 
 	if (ret)
 		return ret;
 
+	if (rc)
+		return SBI_ERR_FAILED;
+
 	if (*events_len > (mpxy_shmem_size - 16))
 		return SBI_ERR_FAILED;
 
-- 
2.43.7


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
