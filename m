Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5836606A69E
	for <opensbi@archiver.kernel.org>; Wed, 16 Dec 2026 10:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fpn4Qos+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FEMFpvC7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BkMRs51IxUn0EzlH6RZZR747TVxLq3K4r/t+PUA60lM=; b=Fpn4Qos+8pAe+CZS/MbEvq2AVz
	VDRfBg7wVELhfslO2usIDOb3yR4pUCip4Lx78p9jHItu9rtPAPfihw7+nQAEV9hWFgXGxp40fpQ00
	xugR2LjWEAtLuZ20j6Nj0+FNzN8S546Ez1bZSEUprSToOrc2ZZ01D/IRmTNvZFeIjuqaeT8BPNz9A
	ZfTHxjOEGNrP4BpVlLZCaJiRdVp+JVMvxN+ESuoV78NLqYKTQ3AQWsy3FyrsYXFqkYohl5oO3uKFa
	dGSjdOB/qiwISJ6JY5pP4iAcTmTguMsP4xkWlpLUVRegY9cJolIyHyBKHMibR8wh66Q3loIzm6b6l
	G3nnI5fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlsX-0000000DJBk-1zWr;
	Wed, 16 Dec 2026 10:04:57 +0000
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlsV-0000000DJAY-0EBV
	for opensbi@lists.infradead.org;
	Wed, 16 Dec 2026 10:04:56 +0000
Received: by mail-pj1-x102b.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso926160a91.1
        for <opensbi@lists.infradead.org>; Wed, 16 Dec 2026 02:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797415494; x=1798020294; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=za2zRnnD3DHDxL/iV+JnNP7nv/pd6aPWrjiaHAreDPo=;
        b=FEMFpvC7NruipcyEpu9xoin35LBzPjye3QFDaz/o4y3EDCdQW5f6Rz7WbU4kbapYUJ
         XzrDN2+Wp4KoHq0+7n73BfOWLuNj2mnyWCxlRHgF+uvm36nDXl0gtJUJA2Sat/8uwGzl
         iwHyzDpX7U9oCOMqOFp6vBvPUW1fuGHFUQ1LAr4a+x0EC57pMK4H7SPd+M2FlwmVWvlB
         gMwFdA9UM1CdoLGgUneSRt5yhTPq4ucm5DLd0CuHufDZRmHoyBG4LGgva7R4MQ3MPCQA
         iz0QFi9bF2yIyebPv1B/gQF57cdLUZ1X5Fc8/ESGT/7SK3m8f1AVJHTwkkoj/ZjpyMGI
         rHMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415494; x=1798020294;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=za2zRnnD3DHDxL/iV+JnNP7nv/pd6aPWrjiaHAreDPo=;
        b=OMZsKzEZJ5EImkiXwqyOkGkJ9wQG5DE8COdLcIJ4dYekpjT0vjoQSXiMH9NSRPcn0u
         BQ7entqlHVubOJfZd8f6amLDpL2MItTcGt+hmNk6pkHLt9ZaDs2bf7Z+MjdYt0DyVO8e
         3RmAuWx5u4nuOJoaeu8ippjvBNB3iYa6AEnBasZJXLx8yy2rXRVpt5D3UAvulrByrolm
         tcuoLRN03r6y2JMowLd8bLyVtTtQ3OzmcGyuSEStED6FZheaDE7gUqqZbN9ScWv2fhz0
         vVV+LLatY4WAfmvuMVnt4PHYoHr+OPM6/Cmle1f27hMthhxIhLb+8NPiKbvVdd+SUQ8O
         oTcg==
X-Gm-Message-State: AB4q+uHtT6gqq6KRj6dOAF/eEgugKdLaRohLbTvExIk5GtvCxYx24PLr
	ST80QqQI7tmzU4j5U8QdpK1MddnUjAR2hzxQkmamO7NNKxzfT8H2xWBv2KU6rzdUjl/M5A==
X-Gm-Gg: AZFdTZdBi5W3UbbCaUyGJvI0AGQ3pmJgqtlfkL98blnyoA4VVIdaXpl5q1ZoEMiqc6B
	vVN8HuphjS+7LFMjoqXax3DcQs/pw42LX7CbKOllolZuej44a9kzPSepJSmVsPiJBLmDwLwyvjH
	rIqEH8SDfEht+3DPmP/wm2d24vL5fPXvj0X5SlzQ8rgIh3vd4GDPxJo0bMddf07hDAZMforIkD2
	w/2dpNVvzEIN0GGQpvOVmk7ZEBIqFwBG3HaZUzOta/p+r6tB9htD9TTZfXAtOZPKhMogghC2J1f
	IcG3FLQ9DfUecAUOfsweifaZbMkN9JEcDk8FXUu0IV4B+cZrjJbVq3d23QxG+f/U2PwV39G3G0/
	1NJN1W1/5qd2GzdObvE2blrDmabsaoWb69O8RN0TnRzIeloXIZcB47ZKQB87DD5u2YvIMqGTAE5
	QnVYUuPAPiS8s21+axb/98wus3RHQ80oK0lPBYnga8E9b5rnzFKETCY6NWxs1bxMZ4uazVsPgk6
	GVTwisuF2T/+hY5rx3tJy7EUct8DP8GDM6l50CG0Nu1F19UDEJn9gV5qP0dTvMiJgqzCDKnMk7A
	E0jeApLY1SzSMbxe3aqZioj7S7JiO4Vx1AdDtLBPzF7IKO3gre6zqtbWcQyumue+sK3SzEyPK+M
	+PL0=
X-Received: by 2002:a17:90b:2e46:b0:3b0:a3eb:759d with SMTP id 98e67ed59e1d1-3b94c94e86fmr1371608a91.10.1797415493676;
        Wed, 16 Dec 2026 02:04:53 -0800 (PST)
Received: from alice-synthesis ([42.247.58.53])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd5csm9387641a91.8.2026.12.16.02.04.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:04:53 -0800 (PST)
From: Rui Liu <liuruibb0811@gmail.com>
To: Pawandeep Oza <pawandeep.oza@oss.qualcomm.com>
Cc: opensbi@lists.infradead.org
Subject: Re: [PATCH] lib: utils/mpxy: Fix RPMI bridge source driver matching
Date: Wed, 16 Dec 2026 17:57:56 +0800
Message-ID: <20261216100414.170208-1-liuruibb0811@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAAVgOkJR3yYRN_Bqo2jaQAAATQBEQxBbQL3YHY6nUaDV56abUQ@mail.gmail.com>
References: <20261215005833.33421-1-liuruibb0811@gmail.com> <CAAVgOkJR3yYRN_Bqo2jaQAAATQBEQxBbQL3YHY6nUaDV56abUQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_020455_094813_80A91B94 
X-CRM114-Status: UNSURE (   9.64  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Oza,

Thanks for the feedback. I agree that only the bridge should
probe its sources.

I applied v6 and v7 of the original "MPXY interdomain bridge
driver" series separately on top of f6abdaf2, using the same
DTB on QEMU sifive_u (RV64), with two domains sharing hart 1.

With v6, mpxy_rpmi_mm_probe() was called. With v7, I got:

    bridge_find_source_driver: no source driver matched node 'source0'

In v7, the generated carray uses struct sbi_rpmi_bridge_src,
while the MM driver still uses struct mpxy_bridge_source_driver.
The bridge therefore interprets the match table pointer as
a compatible string, leaving the MM source channel unregistered.

I reproduced this on 157b2a429811 on both RV32 and RV64 with
the generic defconfig. Both bridge options were enabled and
the MM driver was present in the generated array.

With the posted patch, the source channel became visible and
two consecutive MM COMMUNICATE requests succeeded on both
RV32 and RV64 on QEMU virt.

The posted patch still leaves probing under the control of
the bridge. I also tried changing only the MM driver to use
struct sbi_rpmi_bridge_src with a two-argument probe. This
restored MM probing on sifive_u on both architectures without
changing the bridge or its carray.

I'm happy to take this smaller approach in the next revision
of my patch.

Could you share which revision you tested and whether your
setup differed from the generic defconfig or the DT example
in your v7 cover letter?

Regards,
Rui

-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
