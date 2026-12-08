Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1840E606A33B
	for <opensbi@archiver.kernel.org>; Tue,  8 Dec 2026 00:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DyqoWYC9;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=TQ9jAfsv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WooCGNGVVadS07PCffPo7Ev64dKYWDwP0B7eiRKqaPY=; b=DyqoWYC9xkwW7GN/Af52xe9jBS
	0TCo1wIUpCk50o2nEz6h8AGRLPISGp/gwPHLGbr9LQ5bpZEOtNl452VHNBIYosEfBYfExUkLSOY/O
	9oXfgsK70PxP3s5yFk8wHtgNkckQiTwQSBAhQhOX35BKu9lL+IivLkeYgQSrcpcJSs0jQCsvlhZMh
	499rdHNEIQwKRGsZuJfpUg/0tIZ/gnBeFfjYMF17tmhRBCMwDRHRIyrM+6PsoMIPWTHR0L6VtGqae
	myAm+JrX5UKXTZ2UUDpxg1JwbPb3xcoN5VkAdKYfgUpM4g+I3dF51+P07rCuweVNxeZLJDMWaBCUV
	SesqL/iw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaj4l-00000007p43-1VX3;
	Tue, 08 Dec 2026 00:28:59 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaj4k-00000007p3U-0L6D
	for opensbi@lists.infradead.org;
	Tue, 08 Dec 2026 00:28:59 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-3874cf36e63so6077639eec.0
        for <opensbi@lists.infradead.org>; Mon, 07 Dec 2026 16:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796689737; x=1797294537; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jK6OUWv4WTh4kBrQyEA3kDoE6EU94xV4MxNtzRv0ta0=;
        b=TQ9jAfsvG50aL0b03/WMmv0gFcfrgYWTDCJe67BEPnv1Ops5hMqYYR9WA8b9xQBtaz
         w2vpz4p/m5l++ZUWg0wdg+fec0wbR2k3VQmyHksClDHJ1VMI63w54RpENhXZIwvbcZAT
         IA/HmKsmgi9QlM9IiwTpjOmib/ME3nIZ5yV+1APIHPpZlU/vPXaYHUHLEJsWf2+HnDOm
         h4FcfQyl4q4fEfxZkY4xyea74Lw6eMu11e18NzNnhcx/4/C9N9mdZvJXVC0wjG6Hcs4U
         1FT9wWoigRdOq2wfA8g6fawfybFyY2M77+we2zyuOK7WrFF2ZQikD1I63GWsEgFl9j0f
         RxHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689737; x=1797294537;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jK6OUWv4WTh4kBrQyEA3kDoE6EU94xV4MxNtzRv0ta0=;
        b=z2uYe2ssQXN2j0HShImWD4bNX66yew2EzvJ14fAJjwB3214Yb9150EQ7P5Uzb3+S4O
         cy+U2UMisZQz57ElZwq4RMa94Acv5uUBiEn85hGxSt0vJMwvfKD0A2quPjSauCe0In0P
         CMbo4WeefMSXVb2LFKGYKuoAmNxCi9kSNM38XkI7AG3UkpOduqGhxiYxTP6uskH2ntUE
         riazG9lllCAqoPMiB72t8GIkY1gVjIH9ZByu2i3+QsfiNmxqsLS/1HPOONdL/oMWqARr
         1sNCRpoUUGz8jKMhIms5u+ps76JRmzMNeSJNJitrgEhR2Kt5QTO8abwxFSQlA5dSLUvO
         NatA==
X-Gm-Message-State: AB4q+uE1e+4+s1GP5gM1gC3GZ1FXURsLaMyyVGg8K4YslDbHHEJApPLD
	pMjtvKTworLKEmXSC9c4i8sYm9lW5rI2xphqdoPlI1TLFdevAWny5cJuDzqiKh3rCpqTLYS+kM3
	PsMfC/9mBd1Hl3Avx47GarINf7o6PZ2QYbmNsII34VJ901JFKpheJAGBk7u3KZToHlWPuqYc8AR
	RIs71EwOTqOxT4LE87I9A1xMibwbgnCH8UiBMMeVbW0ATzweBNtUCsW20=
X-Gm-Gg: AZFdTZc3TK9wKJnU7Qaf03LaCSHBLdeaP21UnWA061R6/8D4bP+c7RkRD2x6Zgs2jzj
	1NHI7VhqRDctSYPc27mXKG3s2ZotZmUXWRK521wPtksgFjbMIAM4f1uplJb7SkQRxk2uPgVmC+2
	eqXKPSClhRf10xM7iOjbxInUEQsY2v7LgkRKRj0IWUAD8zwmOSJkjGGt4naTG5F0etDwRZV9iB5
	UQQPwMqH860el/J1aWN+g2yJek4/fFFRHJeO7k4xVCHi0pyzFGdMK6qslGsAwxHkDKOElu0PWuj
	f9QSMTx6xn0lJd85NW23hqaJc5QLa0hxIzMHD6f2gWtT3IiOCxn0OVm5kWCz56Wt/LptprjJLZE
	V994fyK5Md+j5OKeswTGFK5cu4ExJU3GWOWB5/9CMOEh3wllQMuE2Np4z3eZGFFIGmG6URsxvY0
	o7rtlvYdyeV5vY1KYjG4+EiTlWwDsXNitzXUpvM9HgqyWrBJb7Vsb13MDD0vL23DfbF3fC8o1Ev
	gjhEf58UbGLERmbAztvwsWHd/HZe5FoedAMUrr8lAq4d7xuPkvtQAGnG7UW2g5dkpjYrKgup/tX
	ZgqM4lzZ/yNtOa+jbYIruMphzZeMtHrwL/uiVcUcrEZ1TfFzC/s=
X-Received: by 2002:a05:693c:4150:20b0:386:a0d1:1b41 with SMTP id 5a478bee46e88-38752199c53mr13722385eec.34.1796689736477;
        Mon, 07 Dec 2026 16:28:56 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm53795680eec.21.2026.12.07.16.28.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:28:56 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 0/5] lib: sbi_heap: Fixes and support for growing heaps
Date: Mon,  7 Dec 2026 16:28:46 -0800
Message-ID: <20261208002855.4002960-1-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_162858_129434_624E1E23 
X-CRM114-Status: UNSURE (   8.69  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The main motivation here is to support reclaiming memory used during
cold boot as heap memory, but the patches here should be worth
considering even if we do not do that. Smmpt is another motivation for
dynamically sized heaps. Patch 1 fixes an existing data race. Patch 2
keeps sbi_heap_init_new() from breaking the assumptions of the heap
algorithm (but nothing calls this function yet). The rest are cleanup
and new functionality.


Samuel Holland (5):
  lib: sbi_heap: Read all information with the heap locked
  lib: sbi_heap: Ensure backing memory is always aligned
  lib: sbi_heap: Remove sbi_heap_control::base
  lib: sbi_heap: Handle sbi_heap_alloc_new() allocation failure
  lib: sbi_heap: Add support for growing heaps

 include/sbi/sbi_heap.h      |  40 +++++--------
 lib/sbi/sbi_heap.c          | 113 ++++++++++++++++++++++--------------
 lib/sbi/sbi_init.c          |  10 ++--
 platform/generic/platform.c |   5 +-
 4 files changed, 91 insertions(+), 77 deletions(-)

-- 
2.56.1

base-commit: d0139edf3168bb63df9b2a499e9031a1a8edd65e
branch: up/heap-dynamic

-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
