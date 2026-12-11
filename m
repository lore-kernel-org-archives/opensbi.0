Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8E5606A31A
	for <opensbi@archiver.kernel.org>; Fri, 11 Dec 2026 16:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PopzYIfh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vJrrbv1r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=G2xS0HMHyh/B9AWg79crauxJrixv0F05UUrUm6iMLGs=; b=PopzYIfhz1xfYRxs3z2/Y7mRlH
	IXhPn0T/u57GmyDBjAcMtoydYqJ8nrjG1RkBwtbmmF9VJQGxZk97tZ1T+aIADPOMJnDvnvFj/UjM1
	mqc/Wfucxj9d8gDMmHDW1yticXrGtqlE8OKmedWwfzRqWt9VPAV//tRApmjceZCWn185iDvr/B9HR
	YNqjyojsWLzzAhwm8Aq9uilNtmJSXUEP/3Y5im8ezRzc2uEmiVWih8Ojy4FzXwsFS+O0fBzV86Su0
	DjxL9bnhFY58sX7cvQm+9skvALUoZAY5LavsH5szTUPqaCNTjIIYqqRzkKXdusGnUXx30ueghT+dz
	qZIUvxnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3SM-00000001JFp-282a;
	Fri, 11 Dec 2026 16:26:50 +0000
Received: from mail-qk1-x729.google.com ([2607:f8b0:4864:20::729])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3SJ-00000001JCQ-2rP6
	for opensbi@lists.infradead.org;
	Fri, 11 Dec 2026 16:26:49 +0000
Received: by mail-qk1-x729.google.com with SMTP id af79cd13be357-93f3c616c84so74057085a.1
        for <opensbi@lists.infradead.org>; Fri, 11 Dec 2026 08:26:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006407; x=1797611207; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J5Us+jAKV9JGrCqfM6Ehn7N7i6Ylp5ByxlqML6+zZZU=;
        b=vJrrbv1rN4Bfa5sRGqGmV7354r6bp/MVXzG21pnrTpWy4rQRXxDth37tF0FIaryMvY
         cyAw7SUKarAMrYmWqFJgci5zhqYzornQd6awnnZ3w19K/+tVQzBXNyqHaqZtm4SkC1hD
         1T7SPzEBG/LGPp8rJf8/kUoZZNfcyJTaaKHggS6YoAiDGnEBtQ1Zvk29MBytdcmfMQTz
         lcwJo52d1JYJ7WJQeDwwRqWZR6uLKuy/tDEMKfcY1aNPydC9DY4mLAv4mR+G6cQmWVtN
         KxE9Q44XBp0br6XKtBxNWAbcWCcbh94ChRxzJ8ri18R52Mp205/e0mdwMHwu5d1XhxI9
         R/qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006407; x=1797611207;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J5Us+jAKV9JGrCqfM6Ehn7N7i6Ylp5ByxlqML6+zZZU=;
        b=iizquKQJPIIIub8/DufanNYHKyuvRBbb5asyvSurlmX1D8Jg5MlXjprN6cA84fQfGK
         3C2RvotF9Il/+agMhRHRnr+Qjit1f2KTs4VZKurDpcKMKVthdtxEsixm6AafhX+zqgb/
         atzmB/5nZRo4GO62Z9Qa4agCeHLj2bknQd3FXdGkowuWNGcH8Gl9CAGEkPTafU7BYjLA
         ICjBFML9Ofxf/fXL17/5mpi9Mw11W8N2sKyeEMbxMtz2jB9/rrmi2EEQJM2EKeRcVBwu
         hvqMzefIgMDMbpepDNDmrum78PAlR/reiBtvA95QuRksDGn0s4Gter3Kb93UGo6aOmbC
         kCVA==
X-Gm-Message-State: APuU4Z/7paMeTWiLbAODZ2WL0mg7KfjUbBzeWmTBKnLrXQ3wCRgCYdw6
	Ng2AUOMjBRU4ZNW/6rAPw8ZcqLqr7EagFITYwX3VKYhsThvXiMZE/vXTAh/MSg==
X-Gm-Gg: AZFdTZcApqwshyJ5i+At4cLRbK3JTLrpZ/LrZfZzoPfHj1BkLxFM0iG7+lqgo3hlDys
	flyqDCv+hz8moXauE+KU4u0giPesuaeomzWT/f3HSz6pOvQzpB5eiNt9hxOck4zG1rz9Fho7SZ1
	nQA+Nw+Lgrylc9+E4DW0MrKKOmCSuA1/qLX+NADTo9cDDr50o/6LidgZ5Vue7kL6ENq/qwiZNBK
	WIogcMAdIgJPVrzet+6eHpmyYVVZqD8hGyuKAI48VANVqmwOoNw1Q+1L8JFd8mS7VbIfSnmjrRe
	ICwWWxumR2gcXgbbz2phh4Smz4krImlwxR7Gk4Cp+vWouFphI8hHsAY8jTOSq9h1GgHLg7r5x9Q
	oNVswafLhtgsYdsZgXdL+IxD+yB22oTmATML/SlVS0E+eIc/9GFud05hFAmjrVmxJQCBZPlCNO9
	6PqY6oQBrkfUrGO6gEc5p0/uV8X5soR2NBV+NOdq8lYeTaZi27EiSI/GCODT1Ba97psfeRYv9CN
	fRJuLGDphuFupRibeL2y+h+qz3bJ4DGXUOeiyUarTyagbcdhQwfDCuGswo1bRZMPgst0YJFWO+K
	wzfmoA7qssKTXXf1EWGx00j8tt0bSADBfLYmpKccCpXyl1LCCYkmc+LzK9zL9Bo+jDhHHN8OWtY
	VfnVvA5p0tGUkzrJLxGfG6V8dIjii1YXh2tn3DSpVxnUFrSGuBZHpuMiH
X-Received: by 2002:a05:620a:1a20:b0:93e:7192:191c with SMTP id af79cd13be357-94ae6ca1a35mr484260385a.17.1797006406651;
        Fri, 11 Dec 2026 08:26:46 -0800 (PST)
Received: from ubuntu.localdomain (bras-base-mankon0407w-grc-23-65-95-109-35.dsl.bell.ca. [65.95.109.35])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be1aafsm267141885a.9.2026.12.11.08.26.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:26:46 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org,
	anup.patel@oss.qualcomm.com,
	scott@riscstar.com,
	raymond.mao@riscstar.com,
	robin.randhawa@sifive.com,
	samuel.holland@sifive.com,
	peter.lin@sifive.com
Subject: [PATCH v4 5/7] docs: platform: document QEMU virt WorldGuard testing
Date: Fri, 11 Dec 2026 11:26:23 -0500
Message-Id: <20261211162625.47298-6-raymondmaoca@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211162625.47298-1-raymondmaoca@gmail.com>
References: <20261211162625.47298-1-raymondmaoca@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_082648_036746_6BEA4698 
X-CRM114-Status: UNSURE (   9.08  )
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

Describe how OpenSBI programs checker slots from provider partition
nodes. Explain the slot usage dump, boot memory checks and handling
of the single-slot UART on QEMU virt.

Signed-off-by: Raymond Mao <raymond.mao@riscstar.com>
---
 docs/platform/qemu_virt.md | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/docs/platform/qemu_virt.md b/docs/platform/qemu_virt.md
index 4513df8b..29f46116 100644
--- a/docs/platform/qemu_virt.md
+++ b/docs/platform/qemu_virt.md
@@ -155,6 +155,37 @@ qemu-system-riscv32 -M virt -m 256M -nographic \
 	-append "root=/dev/vda rw console=ttyS0"
 ```
 
+WorldGuard on QEMU virt
+-----------------------
+
+The WorldGuard-enabled QEMU virt machine supplies checker and per-hart Worlds
+properties in its base device tree. A test configuration must supply checker
+partitions, OpenSBI domain `wid` and `widdeleg` properties, and references
+to the harts assigned to each domain.
+
+The checker is programmed once during cold boot. OpenSBI reads regions,
+permissions and policy from each checker provider's `partition@N` children.
+The current driver does not cross-check consumer `access-controllers`
+references against these partitions. It rejects overlapping partitions
+before programming any checker. For multi-slot checkers it prefers NAPOT
+for naturally aligned power-of-two regions and shares TOR boundaries where
+possible. If the layout reaches the fixed final slot, the driver can use
+that slot for a TOR rule ending at its fixed upper bound.
+
+After programming, OpenSBI prints the decoded slot registers and slot usage.
+Usage includes active rule slots and OFF slots used as TOR boundaries, but
+excludes the fixed initial slot. The driver disables the QEMU reset bypass
+slot unless the layout uses it as a final rule. For this QEMU configuration,
+the driver checks that the M-mode WID has read and write permission in every
+described partition and that the DRAM rules cover the boot firmware, current
+scratch area and FDT.
+
+The QEMU virt UART checker has one rule slot whose hardware address bounds are
+wider than its sole downstream UART. The implementation recognizes the fixed
+QEMU virt UART topology and applies the UART partition to that subordinate
+device. Other single-slot checkers require the partition to match their fixed
+slot bounds. This exception is specific to the current QEMU model.
+
 Debugging with GDB
 ------------------
 
-- 
2.25.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
