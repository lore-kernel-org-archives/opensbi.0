Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11759606A32F
	for <opensbi@archiver.kernel.org>; Tue,  8 Dec 2026 00:29:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kk/B/Aiu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=fAyi0N1g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FKqhuP+NQT2RHzBYjnuETx8Ym24bz/jYpmRXcjjIT8w=; b=kk/B/AiuJeL/3AKPUb9dCnu6KX
	JASa4ZX1VWucbasIXCnYpmB5Vb/ajqkTAoYNR9dmn5g9TeCkiCW3KeaXu/uh9PpfTquwFxoIqX8Ik
	pLobwOqfDJzvy9kh5v91XjsCQ86gflfu5xh63xuOR5svNPbuaZcMHi9yEZheDIh2+H/2KfYoKOvN8
	NiWnS6vsCW69AGsGY37kAPVV+x1Twj2QYVw5plrZMJWSGeaDpcw6E1/4S+afVffZA4QpuYA/ubcFp
	zNIxAHGuXPkYgKDrBenXx8KokQ1HLCfLWNxmIQNyQmCQ28snDcN06K5vcOg2aC3uvXHe4nxaaiPn7
	dHSPMniw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaj4q-00000007p7M-1mL6;
	Tue, 08 Dec 2026 00:29:04 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaj4n-00000007p4y-2AHn
	for opensbi@lists.infradead.org;
	Tue, 08 Dec 2026 00:29:02 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-38190551625so5221996eec.1
        for <opensbi@lists.infradead.org>; Mon, 07 Dec 2026 16:29:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796689741; x=1797294541; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UA9xZDUFhKxrJdSvnGPee+bS1itRJwMZrz4o0bk5RnM=;
        b=fAyi0N1gOfiEdWGyoY9jhmj3o2eqjZVP29QmYo/9d3lyQQpCB2/fA0S7fjIgQgTDTT
         VNtc+uyyETmQe5z1BUdXPuPsqaIWODClCfrDFj3mZQg1prL/RyqeN1gNeEiXpPWsqRd4
         kZFODVvyNuIEEGrd+ehes15o6Mj3CYmpoxc8qOq0Q1Yw9Xn3rKyXYATFdGOTAQnZQBFh
         eAJsDN0zw6ifcnjA0O9qvWnyAR6Elj1eDaKz74h7GGmvHAiQeVTKZVXOIScOMfpKzLK4
         XrK64whza2tMh88eJ0rYJ9QvCbam+GpPAT3LI61KyU1YJLYKZs5k4nrG64WePVShfQCt
         R2Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689741; x=1797294541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UA9xZDUFhKxrJdSvnGPee+bS1itRJwMZrz4o0bk5RnM=;
        b=c2fZ4ERubb3iwMOTyGQFt1iYf7U3BTLI6kR9FnVAz/Mq7boxre0d2F8wpLIzbVLZrn
         FAVYeRO/m9JHnWuS1q7Z91aJu+lFnp2UiwL0zVdL81bF+qGMTdEahYTZrgScN9CXlzqA
         w6UhcKVXddHRs0Z6GcdUufDsmdzi8/GlP0phsohtso4NapHvTr0W6FIKN4Tnp1oAS/Zw
         2K8MlDny0bwTOJ9evSCYj3TqnZHTL8Lus0q+Y0NKdta1hS8Ux0wHN44mFIaIXH2fl9vc
         X/tucB91o8KGlP6DXG8QV10Gi/VD8KoviTZowA2aCmI+UoyDVPn6XWIO02h4pZCxbdYK
         EsbA==
X-Gm-Message-State: AB4q+uGovDa3iyfkYEezFSh1yNGcngzLsEVSx68tWpr8xPXrNp17u18b
	fvmsLjvNTT27F4pnQOuxiUqqlJlX9FxoXtDvFYvwcurNrWVxKZcrZ7BO0muf7FsgYq3qzn6Qri3
	NJi4YhRVpIFAN3JJO6gDmr36McqGNShu+xF1Ch9qEZrIAjSOMfo8bOHvHz2/N0pkO2DKKvD4yjx
	V4GBZX3jiAlE1oLkw9BeqHHZb7tjBvUIPqKyqimgYobWBWfX3NnCqDl1o=
X-Gm-Gg: AZFdTZcy/cKB7MVYbPkDT5I/lHLoP7rkMHoJJUOmj+aB5EYCq5pv6itcWZ/wsZ6geUm
	OaUnM2pluNJ2pyBHH/pVOnnJwby03cMNFKF+jRezH/qrQsPZgoS0ZxZDmWfPuMZO/E7KyE5Blix
	mWmzqQMvkXS2vTsLszxKrJm3eM5xh1dCmfHZq+qwc4pynPPmSCcZJQ4EuN2VndLSQ4Xd+ZnZbZP
	czDtSgdnN6EnfBfF2BldBFBtnEpuV2l++1G/rgMkQMdw3P2eCctApzEoAEmSDmbjcBqzgdGrVIv
	MVeXf88t+i4cBjXwToEa7lYmhkSDPFC2YzcIHKfi5flfjySgRoiBVqRGq+qvexCQHcXH0GXU2as
	muecwZiThnbZNDD5qxDNMoENjYc/HuBAwU50nisFahK3jYc1FW46aI5PEYEKDk3/0piKtjI/bWG
	Qg/dwonpxCpaAgJFemPMUZaHDpxcpWu6bjnVbyP+b/QmpS2o+DuIPB7uWWkShlgGVwHMo3WtgRq
	XDvZoY7bC3qRvssgo4XB5ts+tIQkSbVh2+LbXY3uOwd7hScSfaXs3iCxLJ5AKcNT/mx3YXCa+Vj
	9zgg84WhQ/7soBVgFaOq3BetnSoynuKXOFyk6y83Qnx9xuhwS2XKJD7kBlkq3iVUSSSSm9C+
X-Received: by 2002:a05:7300:802:b0:386:b745:ac60 with SMTP id 5a478bee46e88-3875218d975mr14025611eec.18.1796689740260;
        Mon, 07 Dec 2026 16:29:00 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm53795680eec.21.2026.12.07.16.28.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:28:59 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 4/5] lib: sbi_heap: Handle sbi_heap_alloc_new() allocation failure
Date: Mon,  7 Dec 2026 16:28:50 -0800
Message-ID: <20261208002855.4002960-5-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208002855.4002960-1-samuel.holland@sifive.com>
References: <20261208002855.4002960-1-samuel.holland@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_162901_563894_8F0DB18A 
X-CRM114-Status: UNSURE (   8.89  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Return SBI_ENOMEM if allocation fails. While here, simplify the
unnecessarily complex sbi_calloc() call to sbi_zalloc().

Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 lib/sbi/sbi_heap.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/lib/sbi/sbi_heap.c b/lib/sbi/sbi_heap.c
index a64b8591..5b0f808d 100644
--- a/lib/sbi/sbi_heap.c
+++ b/lib/sbi/sbi_heap.c
@@ -285,6 +285,13 @@ int sbi_heap_init(struct sbi_scratch *scratch)
 
 int sbi_heap_alloc_new(struct sbi_heap_control **hpctrl)
 {
-	*hpctrl = sbi_calloc(1, sizeof(struct sbi_heap_control));
-	return 0;
+	struct sbi_heap_control *heap;
+
+	heap = sbi_zalloc(sizeof(*heap));
+	if (!heap)
+		return SBI_ENOMEM;
+
+	*hpctrl = heap;
+
+	return SBI_OK;
 }
-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
