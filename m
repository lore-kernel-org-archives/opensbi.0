Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0CE4606A322
	for <opensbi@archiver.kernel.org>; Thu,  3 Dec 2026 22:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=swCGfRDk;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=WbSd4yV1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=V4qS0twLhGvxCEQJcwlHsthrJIooKOzVuixuHY/a7eQ=; b=swCGfRDk3SmUwDVrg/6vBEEJc8
	HZ9mq8iiKVVXi1HLYwmI1xM1z5ukxSOFxTTXaMnJNmtIqa4L3tqOJxLLGqnKQBEBO/+IdNjqvGlwj
	swabMO8gxXEmBp2MEn9XAiBk44ALyezBI1IoI3NhU6UjCBjvOFD+oHLLhi8/Kig7mGpKmSsd68XrI
	hbbDVXi32m5iYHjMjThNb8aoTtXUGt8vMAUH18zLWgZfXay+iQWjW6wNjpoy01kM9d3di0woqR/1T
	VZlwe2+1BRl6IMzgqLhchrsDSA6HkGNnAtuONCNWVnei6L1kyzH2TCQ0JdQ+R1zaVrRWEu+q+y2Dg
	OD5En0nw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZF2f-0000000G6F8-11AK;
	Thu, 03 Dec 2026 22:12:41 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZF17-0000000G68y-33kF
	for opensbi@lists.infradead.org;
	Thu, 03 Dec 2026 22:12:40 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-3869f03af6aso374962eec.1
        for <opensbi@lists.infradead.org>; Thu, 03 Dec 2026 14:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796335865; x=1796940665; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vi85WPcFD4tVC3Y7eeSAAQJha/WqOABUJ2mg/BekjjY=;
        b=WbSd4yV16pqfHqOCUnz0PIO2ttn5yFGesPwxKuJlFnI5x4MQQJoRwaieljmPrSFb+U
         lYhlD1bpfztnaCqDAbFLjo6rqn7px3i4Zf5iuKKUi3kJrqjw6pecsKBDvfx2xpg75+oP
         JP4wLTuFFFvCCb/NOdKfawvQZqSRujBBhNJgyEAH9zl2HrBRmxXVuQYdTi0odOyPHrwm
         YRUdZgBU/ddENoIT9IKwrTYQB+pNJi4cOPIM3Hr6wFxQiWzBnThiIO+8RMgCKHqsYRHn
         tekBtQqVajhXZVLBbj+zjdsctfnOpnxRS84EHvQtsmnyagWHR4vLEYXLoqjNZoMEOGD3
         1bMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335865; x=1796940665;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vi85WPcFD4tVC3Y7eeSAAQJha/WqOABUJ2mg/BekjjY=;
        b=l7VgV2Te9qIZdArWiA9SPm6/PlQpwGlUCWXy32IsBCT02rP3rkY3EfRhINOj7NNN70
         SK+GlnyP7QBoE/BBsOBN/pKnxvP2e6RF0to6Jm4n4my4Nl42f/A1YWS3NehxcBHIq2qm
         HB5X18n1kjaxyCd6Z5IGTq8F8ANCseJtig4Bk2Lgh7942Rww5hXeS9XvvMSoeFQCi/Hc
         s1O9Zq6Q32p2ZqJIoH+XgQ56VNbrIVpuxQq8skP0v6HsCt8yHG8VHTx/pHXFCujRt/1X
         +vUwoHCaUVEorw10SlMY1ixdBTN78a1Zki63CNAGjw+uWuqcDhhDmQt5z+Dgc3KdIBgc
         99wQ==
X-Gm-Message-State: APuU4Z/hrLngngmxa+AB/oPu3J/4/Q4MjYYWs6iWQo4e6K2PK5q6PTsW
	mhb7Jkxe1gGX5Gy/66FyKGNo9KYDZKCc63Lr7g/gBEptJIzkbQQuLBguUMVI0ZPdqK7VFp/Gkv2
	Adni3gifvSurBW0cYjZOi/iL4+Af9ovdD4w9ksZB9hIbUki9oqnc6aKu1r5oq6dQVxQ/+P+JkBV
	/28KdcMQbRc/j+vnXvqLWgeXp+508AzAVyqltemG1vtb2ZdpzYCIUZX+I=
X-Gm-Gg: AZFdTZdYbEYLuFeB8+8MibhLLUUGADWyihNgwfr74sG6QQQYqqs7wwgbw0Ndv4ls/pp
	l29YinpXOOEcKG5npr/e626Lpec9vQw6YkdK4vnx75eeUrkoDIFrAKuwfXe2DldgVOGZ0lq120e
	HVIa5EfXebO2zEDf2hgstvUWzO3HfSKOrv5IuxeLwMzCMCwtagLf/QSvMP0LOI9sn3Bm8AOSKMR
	o5P9ynPmF9RODV7KLQEE/MvpsJv3UCz2sx5ZkLkMozzSGiZN6+ohYb5XhHytVWQccBZ+vZNJHBj
	QwBTNAhrjkSnpiwDu/ACBRvijRAjCY3yTEj6M54/fj6AYT3BqPOu1LXjWI5w0CdriQRG1c6rdtC
	K9UkB0CVLUd21SMAwelZqDiBkMRjLuqvitjmYUOlmEfStSPDtg4w0u/30eW7/+9N0M3PGEy+HvX
	ivcvjV10afluoKIQ/+F5d+GNpEWkovDTGNotk805ffOQz3+FwDY3gSKQ47qXtzjcJkKx+Y2/UVX
	7h2N13IshpEbmMWS8zHkRF7Uaxz4wpnn+d/M97X/0FP/yu4OwYgyhxXHdAK6fkuC8AxVl5LgGkN
	fqNS64soPmk/Jee1be3lYJxPP0N1scICt5LDsLo+8mdJgNGf1a0NCBT3fnx4LjjbRpjH1C2Gvw=
	=
X-Received: by 2002:a05:7300:4312:b0:382:2ae3:b1d0 with SMTP id 5a478bee46e88-38742d574b9mr4290567eec.13.1796335864448;
        Thu, 03 Dec 2026 14:11:04 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm555919eec.7.2026.12.03.14.11.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:11:04 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Zong Li <zong.li@sifive.com>,
	Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH] firmware: Naturally align a1/a2 override values on RV128
Date: Thu,  3 Dec 2026 14:10:57 -0800
Message-ID: <20261203221103.2845738-1-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_141105_778753_DB445CCA 
X-CRM114-Status: UNSURE (   9.62  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since the header intends to support RV128, it should keep the register
values naturally aligned. Fix this before the existing format is
included in a stable release.

Fixes: f83d6a730b08 ("firmware: fw_base.S: override a0, a1 and a2 from the firmware header")
Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 firmware/fw_base.S | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/firmware/fw_base.S b/firmware/fw_base.S
index d2c08a5a..ef00654c 100644
--- a/firmware/fw_base.S
+++ b/firmware/fw_base.S
@@ -21,7 +21,6 @@
 #define FW_HEADER_MAGIC_VALUE		0x4942534f /* ASCII string "OSBI" */
 #define FW_HEADER_VERSION		0x1
 #define FW_HEADER_SIZE			128
-#define FW_HEADER_RESERVED_OFFSET	0x38
 #define FW_HEADER_FLAGS_OVERRIDE_A0	(1 << 0) /* override a0 with mhartid */
 #define FW_HEADER_FLAGS_OVERRIDE_A1	(1 << 1)
 #define FW_HEADER_FLAGS_OVERRIDE_A2	(1 << 2)
@@ -72,11 +71,12 @@ _start:
 	 *   0x0c     4  firmware XLEN
 	 *   0x10     4  firmware size (_fw_end - _fw_start)
 	 *   0x14     4  flags (FW_HEADER_FLAGS_*)
-	 *   0x18     8  override value for a1
-	 *   0x20     8  reserved (upper half of the a1 value on RV128)
-	 *   0x28     8  override value for a2
-	 *   0x30     8  reserved (upper half of the a2 value on RV128)
-	 *   0x38    72  reserved
+	 *   0x18     8  reserved
+	 *   0x20     8  override value for a1
+	 *   0x28     8  reserved (upper half of the a1 value on RV128)
+	 *   0x30     8  override value for a2
+	 *   0x38     8  reserved (upper half of the a2 value on RV128)
+	 *   0x40    64  reserved
 	 */
 _fw_header_jump:
 	/*
@@ -100,6 +100,7 @@ _fw_header_size:
 	.word	(_fw_end - _fw_start)
 _fw_header_flags:
 	.word	0
+	.dword	0
 _fw_header_override_a1:
 	.dword	0
 	.dword	0			/* reserved */
@@ -107,7 +108,7 @@ _fw_header_override_a2:
 	.dword	0
 	.dword	0			/* reserved */
 	/* Reserved, pads the header up to FW_HEADER_SIZE bytes */
-	.fill	(FW_HEADER_SIZE - FW_HEADER_RESERVED_OFFSET), 1, 0
+	.fill	(FW_HEADER_SIZE - (. - _start)), 1, 0
 _start_real:
 	/*
 	 * Override a0, a1 and a2 with the values from the firmware header.
-- 
2.56.1

base-commit: d0139edf3168bb63df9b2a499e9031a1a8edd65e
branch: up/header-alignment

-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
