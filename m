Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96DF606A31A
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 14:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TqI8Jmn9;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=ZjslwNB0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iz2gs3xK1nCSEGRX1y3IqwzTI2NqCjmLTaaGI8EWLGk=; b=TqI8Jmn9dhdE4jqHfCVRdkd1iW
	/aoi6HPSXbjrcUyvUxpJT+z+Ve43ncNcIPuFhpaNo0bdJx0fiyCTn59+YSSTIN0y7QspRX6QB4Bnw
	y4WSIWaHed2uxRW4XECgKhC5ONJ0pJbQtwGbb5+9e0ZHsYGjWywGKX/N52gf5+/LYmLlF2PcA5Bnq
	2hG3BO3lB0ePo7cagSpfpWn40o2CWWkCsM1SaCQ7DwQ/LNme3OjQ1LdKltEEhPGdR91Y9Qy/QygbU
	YnsBxLhq0PV8qu6SOBczloJrG3T1B59fjQy3WbXM7UcI67yUDolkFM4Xlhhz5dVG5DJoC37fuo27C
	hQlOcOvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNAi-0000000DcDU-3HxH;
	Wed, 23 Dec 2026 14:18:28 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNAf-0000000DcCS-3iXk
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 14:18:27 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-38ab58f2d41so4325078eec.0
        for <opensbi@lists.infradead.org>; Wed, 23 Dec 2026 06:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798035505; x=1798640305; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jOq6olfR+NxZrofASqckJwdUhTk9Ay140CUgqajQeM8=;
        b=ZjslwNB0eX4fnJ/Q0HG1Sjcl3btdbYG2vmix5RIuad7+t/9VrHBN1BHF9OPyTgPPHY
         27hWFRVIOMGBd4cTpBkvhG+tnup6pjl6ccHNfSvpf1bLdWJ0Jde/JKr1EOXQidfhogr3
         FQkP78Q5B8Lu6ffZEiryoFY7CKZC9/7iuyPXF0/Z2Fi8ThwiP1RQ7np38s+xg3XLVPBH
         9aa0DDPnILDx2+XSqgADbo0EGLYipk06QreYBby79wB+T7cpKmuM6SMeGeZFzcdZ7v5r
         injWgs29/SCU8yE3ymJTAKtfgjQbnug70bxkk6nAxwJTIyytS9Jnwb+wTiOTx9SCETHk
         oDgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035505; x=1798640305;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jOq6olfR+NxZrofASqckJwdUhTk9Ay140CUgqajQeM8=;
        b=IGyooBN0h2j0OQN8APPsvXdbTFA7kSc1iw3EO2lPDJn8FS1pM9Z1Z7R+CnIPsU+l/s
         aIDjBOBobWqdJkTeVKTkOtpbsvSzM8/kMZAA/o48p1YQaEbRt7X++dvfN1tfbIcYIred
         toCyoelc5hcFQ0vSWpTOTfz0Bt+OyW/HT3n9DJiMgMeLeJh44ulYJ5aNWNJggbI+o4ym
         RiQCQkibiKhRNyxHB31sHmwqMwQVKnapE8juNnBSK6yfp87LgWUbnnd1Bfob+UKj0PSS
         nMfG02SFOZvgaOm4FEJkQs9FRPZxIoR+Otxfqh6ubM+Fx1PW3ym2/sZV4Bm5CTo3mlzq
         zS+Q==
X-Gm-Message-State: AB4q+uE45RiV+GrDjMt9Z9z8KdVzIkMG8QmMR1UVw66VY2xEfgDYDD90
	t2+peRHfADSLrEzbeISEGMrZHYSQ2ZvbiET/keaZbWxk/JTUm5K5Q+N6A401dMkZvU3INBfHrC/
	h0QKra/gQvtnjFo0hXcyIuHHRGQuSx8RnTgkCdXFz5IHQg8chIb3J9bkZ/j/7WvZCe/1CabIq1/
	eD5VcYbOzZNaL3VDFNnA7olSCMzLMk5+kcNHzTNUvjKcoXVqh7ygVlVwI=
X-Gm-Gg: AZFdTZct8p3WbLKVE8PpTkKQRr8jq3KeyEGVKBIyZKAyuw/7Dh3Syc5oKkx3PZeKg8q
	/eiX/AR9kJf082FTXHv/q1EKHZDE1Vswdbv/II9CEsIm0DvSVLK3CViiqCT6PbAUDwgDsjgedql
	FEZ5DTIfRX0LkFX2YecDUmZrNjBau3qSGKUbzcWxFtLr7cHMqNhPnjfbYVf6WJkcgxU1X6VIHZ2
	pjsiJNLbWMnFG8sLlo3V9ak9RUnQpucAJm4Gpomhon2N0NfUc0vQ6yYtjg7mgkM1gefOaYRVWMD
	nvjoTomUvmKOwc1Sw9WfCTQPLcda492CJlhklytpwCtHJADCaLCuVwMycURDYK6FAKJEtgCDHQU
	7bATquvIsVoFqoafofl2NPcQ2MJVq34CnxAuOD/wa8s/+V3DjxVQcA01mfamHojYByVRIap48Oh
	F1IF3sLLG7Zp401BraunK7c2g1RwYQQT8NdLoV/a0MH7mMnDZfxeNrTkeyWhsepEIjDYtP9N9Ih
	vRrOeWl1xMoAm6L3l3w1fdm2Lv4PJjtwzV79aoCmoyg1Lyt7/mxb0HkShb9YcJEWDMMjGTsHtz1
	jnLh4Qf+is2t6a55mJAxDgcd6DZUGYIcM2E8wxzds488OI6oyt5dYpo4+HwTdTZe8rj0hq8d
X-Received: by 2002:a05:7300:fd13:b0:386:9b9c:ef1b with SMTP id 5a478bee46e88-38b181e8086mr8934922eec.3.1798035504415;
        Wed, 23 Dec 2026 06:18:24 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a2ffc12sm46016240eec.7.2026.12.23.06.18.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:18:24 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 0/5] Makefile and linker script fixes, part 2
Date: Wed, 23 Dec 2026 06:17:52 -0800
Message-ID: <20261223141823.2507421-1-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_061826_015653_825AFF93 
X-CRM114-Status: UNSURE (   8.21  )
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
X-Spam-Status: No, score=-13.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes some more minor issues with the build system and
linker scripts. I hope at least patch 1 can be included in the v1.10
stable release, since it fixes building the "old" end of a bisection
when a Kconfig file has been added on the branch. The other patches
here should be reasonably safe as well. I will send further section
reorganization (e.g. RELRO) patches separately, targeting review after
the stable release.


Samuel Holland (5):
  Makefile: Fix build after removing Kconfig files
  Makefile: Include from platform_src_dir only when defined
  Makefile: Ensure failed commands stop the build
  Makefile: Explicitly disable the small data sections
  firmware: Fix test payload text output sections

 Makefile                       | 15 +++++++++++----
 firmware/fw_base.ldS           |  8 --------
 firmware/payloads/test.elf.ldS |  5 +----
 3 files changed, 12 insertions(+), 16 deletions(-)

-- 
2.56.1

base-commit: a34d93c3910e884d8d9ac314a264cd3b68158f29
branch: up/build-fixes-2

-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
