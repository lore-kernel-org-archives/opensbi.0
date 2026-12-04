Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1692F606A322
	for <opensbi@archiver.kernel.org>; Fri,  4 Dec 2026 04:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PHnn6ywi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=dr7pqkLG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+mtNtmecvM4JpXgS1/BXm3glChQ3Iz94nHo1r5/MPZk=; b=PHnn6ywiLZMveNz6YPl5LfOAkX
	DouZiRBK0XHcwHs6ItIHZFR66Xq16c548FkKqKZegEcpvjpSDsGj9v4Bbzg6zFcW/2g9y200O1P+x
	MKdaIoY9tUA6Xdbv99GsjdWuCYqjtkPjgZ9O2hZQ00K60gZbcu3qE/Lg2cr1/nj1NFqTybwz8K1mU
	nt8uVqWXDxNLI3YLJxZwRWGhjuw6ElZl2FXwCp9nc9e2g7wi3r/o/ee0+sVvZ0S3bU9CYV0QYx2WA
	lPRt49CB8kjFDbwl8Qw10Nf59Xq0d6OhIkmnPMagLyWpy4zSbgR1GzHnYFpjck9GouW19tnFuIh9n
	sGVbZtOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL0y-0000000GdXA-1wIM;
	Fri, 04 Dec 2026 04:35:20 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL0m-0000000GdUb-0ilO
	for opensbi@lists.infradead.org;
	Fri, 04 Dec 2026 04:35:12 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-386bd881d39so914790eec.1
        for <opensbi@lists.infradead.org>; Thu, 03 Dec 2026 20:35:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796358907; x=1796963707; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OnZyfF9gEL8waHEOaPgq7/0xuIYqGsRP3YMwlZr/V04=;
        b=dr7pqkLGhvzsclBPirlqI/dPU/AeTyx8cD6bLW37xygMAqdZHtnH4gw44Q0/XsOKEW
         SyLehitNcSjrhuVxWOqcgn0cymdBkpSoP8Q9RbzL1hNrVL7oJCupdPP0Aabz/ujWe9tO
         5ez+/XI34TtLyckX03dEwoaXyVINeWGrxWRiZQ0Q9kLhHQCfV/vIhY9cM66aqJ5SJYZT
         1uTuB+2wL2bIyL+gJOKVvwfaqQNwykLsqwKKiXc5Q+lm76eb6G7+92FvzAvl9NfOsXRc
         fUyjb7YGOkkXRO3mIwpkAn9GhHci8WEwJF7EV7G7zNlEVS9UX7+fCgBWlhAp/sJXZJ2c
         IMLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796358907; x=1796963707;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OnZyfF9gEL8waHEOaPgq7/0xuIYqGsRP3YMwlZr/V04=;
        b=RxkDrXYJdTpNv0ZYs6MYc0aHH5Xcf226273B/kInphf46eog+muLngJm1EAD4BQiH7
         SaQMbprmJsapEqtSV8pUdZOPxtXHov81VbLZA2bx8HlKeu7XYeuc96wocfTK62LS8Ug8
         vRI0zddH8sN5oskK72Uy8msHfWxd/encXa1I8N6PfUshS0/YYF9/ua1H6B/7Y+83xts8
         IaFf2vEBknBP2mNMB5q1QcboDmWU4TU11JELGMrZ+CW9lzfv8d6CWSoJ4fNMdMRw1vuc
         XjHF1mqb/XMliLCFpC6Ndjr42mJUU4qm1r/8CZIvp/gvaJkgd1TXIbjQIToFlWkdQJAo
         oRCg==
X-Gm-Message-State: APuU4Z+92zEAvbUyphiqLGaBCiZQdnvV+qvYJNZjlyuGoY00GsPlvLdJ
	IGUGms1UPMolnpOK1YMNXzXB14IuKQ2CKhBiF1c64ox/u3jZdqay+zoYMo2gv3wSmb9F29vFGv2
	PJkJI3ZhiAO6iYFexD5Nc4wW1qq85Adf5lezAouZmc/c26aCC18VJuW6DHiHr3ZqXQmiNIdIVQF
	BvVy5afJq4nz/1DQAsjIsyz304FAZvt+tg+cd3KXoFYX5SEf6EhVcBe4s=
X-Gm-Gg: AZFdTZfUGysgwrzI6vhoRAkdU5StcKq00PrLClcYEuwBQfmOMAXvQR49cA6EaNpsi+M
	mwPfdenwvLIOrkT8rvGVi6MiyAzshu5qR+mJ0TO4MUdSDPSkJsmQ6EPbOtadD+pY/MDKjKgjfXY
	vwUf0FJgD0IkiFVvF9XlSCIMXwzDMRqpcONvQd1jpIoO+eqao66PW8T0mb49U4gJUEDA2OR0fde
	0SqWYKWuIcc55Jp+rgve+1FpBLZEh47vvIvMWnPsBDIFHd9SScKtm+c40ueZnRT7haMYK9P8vyM
	AfTy0+TG5NdyH934KKPFwAcr8e0db/8l2znimW4KjoCope6MlkaYjoAExDB8pZIe0zYfu8+y9om
	1I7yXrF3ytp4UwGI5lXygiBLYP3gtMAYBdnbV91Ndr0fjVCU6degG/4KbOTPTRDc7mwDiVHfZBr
	00mVCPJxcfbml4Xh1AfZtBqM/L9OSYlnPVy3JWTJJzO4WgA84kIy44hWNvRogTzO1+dYTPFTKCB
	gPzosVeepIU0FICW57bIAn/ELEgVMwjUMf7pPatBpAZkVcVuRngMZDKGmshMqX1KHr/72jSjvAq
	CVYowamUU18dgTR3Mxy/RpzrXnI0JlNmio/5uBddINjC1cmxiK4=
X-Received: by 2002:a05:693c:65d1:b0:384:8f9:bbf6 with SMTP id 5a478bee46e88-3875218caccmr884553eec.38.1796358907139;
        Thu, 03 Dec 2026 20:35:07 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm4248795eec.7.2026.12.03.20.35.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 20:35:06 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 0/8] firmware: Linker script cleanup
Date: Thu,  3 Dec 2026 20:34:45 -0800
Message-ID: <20261204043505.2947233-1-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_203510_719043_0D13C3DC 
X-CRM114-Status: UNSURE (   7.28  )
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series includes several changes that clean up the linker scripts,
mostly with the goal of reducing the memory footprint of the OpenSBI
firmware. After this series, the reported "Firmware Size" decreases by
240 KiB, and depending on the number of harts, the actual PMP-reserved
memory footprint drops by 256 KiB (4 harts: 640 KiB -> 384 KiB; 8 harts:
768 KiB -> 512 KiB).

The changes to the test payload linker script are not really
significant, but it seemed best to keep the linker scripts consistent.

The series was tested with both GCC/binutils and clang/LLD.


Samuel Holland (8):
  Makefile: Generate a map file when linking ELFs
  firmware: Remove old _fw_reloc_end linker symbol
  firmware: Avoid GOT/PLT indirection for .Lstack_corrupt_msg
  firmware: Catch future GOT indirection at build time
  firmware: Explicitly provide the .htif output section
  firmware: Discard sections used only for dynamic linking
  firmware: Drop extra page alignment between sections
  firmware: Move .rela.dyn to the RW PMP region

 Makefile                       |  2 +-
 firmware/fw_base.S             |  2 +-
 firmware/fw_base.ldS           | 44 +++++++++++++++++-----------------
 firmware/fw_dynamic.elf.ldS    |  2 --
 firmware/fw_jump.elf.ldS       |  2 --
 firmware/fw_payload.elf.ldS    |  2 --
 firmware/payloads/test.elf.ldS | 23 +++++++++++-------
 7 files changed, 38 insertions(+), 39 deletions(-)

-- 
2.56.1

base-commit: d0139edf3168bb63df9b2a499e9031a1a8edd65e
branch: up/linker-cleanup

-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
