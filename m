Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E04606A31A
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 19:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4AImcdt8;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=kVPYqYkS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XTe7SZwXBkzu7rQne/hNJjZH6pN7XKfobMnvhSeK3Tc=; b=4AImcdt85EwnAOFO1thUsj6j5T
	2QrZVnb6lsonBSym58CKQfzUV98EcAQMribgQQl1hpxYh2mfLScYtzZO8xSWvXkWvunWWz5ziRzqB
	bcIyOPQLAwF3eCjFbevO9rGw9qlAcmIO4uCumJanGUbGjpFa5yeRg52mgzl9NAzpxODu1xU3ta2H3
	g5IlQFwGZjvbbLP8YRvrsuI5cuZjgo99db0mTK5MdxHra/Qm33RIl/tc8oZWM22a6UOAEoJhjJSkg
	KGGq+IDD3QVK4W5AiJ0SMtSSSW6r55DCi0zFcP1Spf701E8g2Kes82/JJuu5IDWxzD5hSG7+p5Aau
	OTC/EXiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5q7-0000000BOnn-0Geu;
	Tue, 22 Dec 2026 19:48:03 +0000
Received: from mail-qt1-x832.google.com ([2607:f8b0:4864:20::832])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5q3-0000000BOnH-1Uid
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 19:48:01 +0000
Received: by mail-qt1-x832.google.com with SMTP id d75a77b69052e-56081eabcefso9132631cf.0
        for <opensbi@lists.infradead.org>; Tue, 22 Dec 2026 11:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797968878; x=1798573678; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TptGFfSIhdl8qjBYCAF1H7El5zQpEsaMbVyc/fWCvdM=;
        b=kVPYqYkSmKHYrb1TUOUo3dQ6B8XBAiNeDmn+48l+pw29YdeAgc74Cab12koctMPKPT
         4sg4Q6QWcPz5nDbF79eNNkyKhWXZUGHrDGYFqDA9G+6WhOx0Qr8wNqxe+AJbnUhiJp/m
         vpNVIo/LpowouPSdqptwJiYaYliHGmkwAqbZbXQ75EONMByDExi1BJggsiE7oieVVcqw
         ofCIMYrUthwR2XqqFmzkkHuvdLhWSNgve8z6pTipxRsGJWxL2odqHz2Dc44x3MrQBIz2
         6uolS1ykwNXtBlHBaoQgzIV/b0xCoUG/esBnyMaNCr+WHs5kSQHsAOyHdvhtTiWeAKAX
         lGAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797968878; x=1798573678;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TptGFfSIhdl8qjBYCAF1H7El5zQpEsaMbVyc/fWCvdM=;
        b=xa4seafelO6YOF1OwpfcizdZaGyuRiSId1PxcxX/m5lS7FMF6wdteXvJOAfe3WTUgg
         koVuq1ZtJSjDdbHWXT3SiL7tRpLYMwABkjwk6C+hB+ZvpVv0H1hdtJU5XA2l20Msvffa
         d9WvHMLZEcpnU5g5VmDGI+RwCzF82NIIBE4+f8goOpdHjCFJk5gi48BFOn7qz5uDMZ/9
         kE5u2/7gpLKVsTs5BQCRD0j2w6RrjCvk+glK7Cmda1XN0ltudNUoFS2rjlt+R7UiHpua
         wpXTsO5ttxuM6+qdbw71NF4AsmYnYkmr7MfsUjB8Lh2P9YY9lu4cWbqjRZd2wOMhOCAi
         HFkQ==
X-Forwarded-Encrypted: i=1; AL+hErFHTrCDBa0IvraxS8s6aFZSFDD/4cTP0eG0uthUuquPJG6SGPnATLxE4DBxy+7aoWuFzVF26mnN@lists.infradead.org
X-Gm-Message-State: AB4q+uHCObtMNrGTpptO+SRHaHKtf8DMLPkbB8qikkvyY9CKCg8pIZf6
	RcT8VbHeKMDKbiPPpYoTJp6d76FS8QnLeovvN6Uya5pLuRcfLIudptkYb2lBRVwd4qP3r8puRbE
	9oRYtxuo=
X-Gm-Gg: AZFdTZfYRdqMyScYkJT8/Q3rTDUZh/zCueXQvyzHx44QHCrMGQI3qPvWJfBI9OECE+C
	B9S9oUHRWcmPD7oU3ELsQuJ6EkzijnNke4dns/LlOtG51I02CpEn25PJC0ZjlaiBXm/Kloun9t6
	lU/E59i8R17jJab1Sf6wrgbyw2fkt85ZXZTC7RlpoKv5VRV/ZkAmIqEJXd/fPTy7KKTViOzmdEf
	SQcRkzEqBrBtlqQ5pwwhUxxVzkk1WVGYEzraA7FaW4vQJiWFDuTuAntXYIiGCBLW7YCmYX+czuJ
	KlTw5ndsjPLQJK2IM07Q8NExoiLEYLNYOKpyKuYyu/Hq8Ng/oj55ehxQ/9xYG54R6ULj5k4mZjS
	fYTf22wYMhZv8zYfSq6yH74imqfQaAYetMh0eA+U8kDIeZdK6C33oknxbLV4tfQKt4qNpOmgdvj
	9RoAOoa6uuyw1/RUBFVV2w+Rmk+aXEWBShLf/0N3DJfLKN10yUMA+4k9zLse116vvCVE76udmmb
	RWyuURwQTwtWP2D8Olw8ZH/q9zopdY1Fi81Z14QMBWMFJ1oCVl5BszMezTtp0OISPXTllUr9KZ5
	A2iPnRC4pZhnm8TedJOhYGq7E7tueZYY/wLN2O50eHlQNZuCEcd0dyquBcTIbR4PaD9vgbzV
X-Received: by 2002:a05:622a:34d:b0:55c:5ebd:8824 with SMTP id d75a77b69052e-5608f4a1b0bmr56512441cf.71.1797968877823;
        Tue, 22 Dec 2026 11:47:57 -0800 (PST)
Received: from [100.64.0.1] ([198.14.81.20])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63b11dsm97681211cf.7.2026.12.22.11.47.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 11:47:57 -0800 (PST)
Message-ID: <b7fa1eee-a8aa-482b-bbfe-563dfff2a2cd@sifive.com>
Date: Tue, 22 Dec 2026 13:47:56 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] lib: sbi_tlb: Process pending requests on hart
 warm start
To: "David E. Garcia Porras" <david.garcia@aheadcomputing.com>,
 opensbi@lists.infradead.org
Cc: anup@brainfault.org, himanshu.chauhan@oss.qualcomm.com,
 ramiro.rubio@aheadcomputing.com
References: <20261222183642.2006248-1-david.garcia@aheadcomputing.com>
 <20261222183642.2006248-2-david.garcia@aheadcomputing.com>
Content-Language: en-US
From: Samuel Holland <samuel.holland@sifive.com>
In-Reply-To: <20261222183642.2006248-2-david.garcia@aheadcomputing.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_114759_422209_0A306CC3 
X-CRM114-Status: GOOD (  23.95  )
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

On 2026-12-22 12:36 PM, David E. Garcia Porras wrote:
> From: Ramiro Rubio <ramiro.rubio@aheadcomputing.com>
> 
> sbi_ipi_send_many() reads the state of the target harts only once. If a
> target hart does HART_STOP after that read, the sender can queue its TLB
> request after the target ran its pending IPIs for the last time in
> sbi_ipi_exit().
> 
> On the next HART_START, sbi_tlb_init() re-initializes the FIFO of the
> target hart and drops the request. The tlb_sync counter of the sender is
> never decremented, so the sender spins in tlb_sync() forever. The
> re-init can also reset the FIFO lock while a late sender holds it.
> 
> Fix this by keeping the FIFO on a warm start and processing the queued
> requests. A sender still waits until the target hart is started again if
> the platform does not process IPIs while the hart is stopped.

This means sbi_hsm_hart_stop() can still race with tlb_update() and cause
another hart to hang in M-mode forever. We cannot assume that the stopped hart
will be started again within a reasonable time frame, if ever. Therefore, we
must guarantee that its queue remains empty while it is stopped. That means
either avoiding the call to ipi_ops->update() or providing some way to roll back
if sbi_ipi_send() loses the race.

Regards,
Samuel

> Tested on QEMU virt with 4 harts: two harts send remote_fence_i in a
> loop while a third hart is repeatedly stopped and restarted.
> 
> Fixes: b677a9b8d641 ("lib: Implement hart hotplug")
> Signed-off-by: Ramiro Rubio <ramiro.rubio@aheadcomputing.com>
> Signed-off-by: David E. Garcia Porras <david.garcia@aheadcomputing.com>
> ---
> Changes in v2:
>  - No code change, bundled with associated patch.
> 
>  lib/sbi/sbi_tlb.c |   19 +++++++++++++------
>  1 file changed, 13 insertions(+), 6 deletions(-)
> 
> diff --git a/lib/sbi/sbi_tlb.c b/lib/sbi/sbi_tlb.c
> index ab1e3a9..9890bf5 100644
> --- a/lib/sbi/sbi_tlb.c
> +++ b/lib/sbi/sbi_tlb.c
> @@ -488,14 +488,21 @@ int sbi_tlb_init(struct sbi_scratch *scratch, bool cold_boot)
>  	tlb_sync = sbi_scratch_offset_ptr(scratch, tlb_sync_off);
>  	tlb_q = sbi_scratch_offset_ptr(scratch, tlb_fifo_off);
>  	tlb_mem = sbi_scratch_read_type(scratch, void *, tlb_fifo_mem_off);
> -	if (!tlb_mem) {
> -		tlb_mem = sbi_malloc(
> -				sbi_platform_tlb_fifo_num_entries(plat) * SBI_TLB_INFO_SIZE);
> -		if (!tlb_mem)
> -			return SBI_ENOMEM;
> -		sbi_scratch_write_type(scratch, void *, tlb_fifo_mem_off, tlb_mem);
> +	if (tlb_mem) {
> +		/*
> +		 * Warm start: run the requests queued after the last IPI
> +		 * drain of the stop path, their senders wait in tlb_sync().
> +		 */
> +		tlb_process(scratch);
> +		return 0;
>  	}
>  
> +	tlb_mem = sbi_malloc(
> +			sbi_platform_tlb_fifo_num_entries(plat) * SBI_TLB_INFO_SIZE);
> +	if (!tlb_mem)
> +		return SBI_ENOMEM;
> +	sbi_scratch_write_type(scratch, void *, tlb_fifo_mem_off, tlb_mem);
> +
>  	ATOMIC_INIT(tlb_sync, 0);
>  
>  	sbi_fifo_init(tlb_q, tlb_mem,


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
