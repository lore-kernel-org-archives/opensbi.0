Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08873606A31A
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 19:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MgvYV3Dp;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=SYFNo8FQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jmn/nSK68UxXIiFNmRoAuMOLVdZ91JClmEH9qSAUWRo=; b=MgvYV3DpGdpn+9KLTOy8WzkxJ+
	xCO71UAP+ozhYA/w4xrS0g1L5dWwK2feJlrz2vfzEz/AINA/C484jXA0hLZLNakJD0UgVJVa8ctvI
	fQg5IPSXLpD/xA80b+9DbkDmoLBieqT67bUoT/4+lRGRX3akDUKWD7z4PCcPSncXG6O3B0LQMq7c4
	wkR9t2cHPKkm65dPzooivx4izAnuwnWVw/H4VJu8KgjEJIEjoFtM/y1MUFrtHqGGg+MOpKHL2TXJ4
	Zvxolq8tQKAFbI6/gBIgWWtfCKm6Qsi0vJGH1o5E9Rf+T3acH5kT1XVsimDrZvqQbIcWiPCuUxq43
	NPUsu6Zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Z9-0000000BNPJ-0nSO;
	Tue, 22 Dec 2026 19:30:31 +0000
Received: from mail-qk1-x734.google.com ([2607:f8b0:4864:20::734])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Z5-0000000BNOh-2kTx
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 19:30:28 +0000
Received: by mail-qk1-x734.google.com with SMTP id af79cd13be357-9543c361cb3so118885985a.3
        for <opensbi@lists.infradead.org>; Tue, 22 Dec 2026 11:30:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797967826; x=1798572626; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gcb7vYK96O3TKzgYb1GUuWbeDszei50p1VWXz/BZUUA=;
        b=SYFNo8FQxvDSWHUANKu2hFLEZRuwW4ZkHkJ73rQnWK1gUwfuoOKMDI8oxXg3qP3OFX
         2cJtgVF61plW+jxdk6yXkn9NTUyqtjs//VirjitBPWz/vvsdlp4eyABvlLI8oO9JDikn
         8wb0Ib8+JYxnBY2xDFbNq5sNCSM4uWxCBQnPl4oeFnOA0hJe8l404LtyJF0U17qhCp2u
         GmLspjiBw5oCcIb2XGgasNe5x6i31tFpxviS5W+AsfiXWBmrIi8nZ/lZIUJ93ZbfRlwI
         j2RgmdaOWb09v+0fecoswddZ6n3HqIO9AldfRJA1QSFx6fv+UygmCnOCwmOymjDkQBL2
         OftA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967826; x=1798572626;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gcb7vYK96O3TKzgYb1GUuWbeDszei50p1VWXz/BZUUA=;
        b=nzS386zEMhkVJZBMb4GnXjYKkb5VvWuYLXlo1r6K/EZroLRTVnf4JXN1dhiulZiqgP
         D6yGzaOjx1Vn8zxYCvkCis6kEZhFAKl+f4AV1WO5yd4jyu2+aiPTNfu+yu4RAfRmpTnx
         GMEIsypTaVLN6kNq8yxtC54IC2IYVs5s+V6fzss86rnimYONBUL0SSWSUQXvP9CkjTMR
         pJHyV4hkUniCtcVAAPaRP7du3PK0wVxm65sK1KthD7TGMi7nzcjy3hFJoxJ0OIV5pF+R
         05fpdtkzINBgftjQCTLJmBLYLNO+wMIrF297UNJXvbppAx1v4CwlLazViUpnKB2eD9J5
         gTHA==
X-Forwarded-Encrypted: i=1; AL+hErEchq6/P6VXiAyf8NvSD2Vo/Y7eaopwi3q+Bi8ZVCTs+UH1YIXzqA+oa25unc5QBKgR/nYBOsru@lists.infradead.org
X-Gm-Message-State: AB4q+uGr8QhQcYXARlcPHT+BWvP37LL1jpy7dbMaDno64H7SRG8Vx6o+
	BcbneepC9q6VCXcHOGU+IamjambfK2zI0VlYITYkmL5gewrtcTrV+Q6UV6vj8V2NeRU=
X-Gm-Gg: AZFdTZecdFpRu+Wmzi6RWKIHbbn5sacAmOytcjx8bF/5DdVdUzlJYwKe1wWL3tnfdHm
	tRKBO7zZWDjC7p7wG/2LLBExHt6HD3oKuEOiGHBcGsmW84MgKe+BW7IDbSynntoVGLOZIgn8nPv
	/kmup+XHMuMpCKu8Op6cYhQMNRY0oaqJYiUO0R0ZRznh5EPlE1z/fWcwpWcPDW+RXec+/Dfxsqf
	0kTiePGIQfa2UqVCcDJtrKB0KQrdDiR+AotsxldjNRDbbSuKTlX44gYQ78t07+RH9+S/1bIKFaC
	NXW28UqX6J/Fc4IojXkXaRwzpaFnYDqZ2pkCR9RKjunS9lnUJU61jtM6gbROKtdZWi/bVW41KlY
	3Z2gdrDNh4+0tNVqYpRd308agdMae1k43kBC2EzlBIUpVZOJfJyxTk5BZP/VK6TXkxcK0GcB1Gq
	S4nyzFfouAFgXN6GRf7uojy9M7fw6er5BiEXiV7V0+mX5Iyd9FyeGVZ3e7Mi8y4GRGd9sJMUQyP
	NiKDZ+sRY9Hcx0EN6VZCuQRMQ2dHrd6H0v/OLkBAJH3aMSWZ8RmSoSD2YUi++X9HzssZtwC+Aa4
	dyRZjcBESreX2tSSfInNxlvq2g5Un+V6fbg4NmB3/hbIWG2dTZ+JFRuLkIa9zEupuBVATBca
X-Received: by 2002:a05:620a:6786:b0:94c:b159:dd2b with SMTP id af79cd13be357-9562d467ec8mr397568685a.78.1797967825792;
        Tue, 22 Dec 2026 11:30:25 -0800 (PST)
Received: from [100.64.0.1] ([198.14.81.20])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-954c98c3c34sm459366485a.0.2026.12.22.11.30.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 11:30:25 -0800 (PST)
Message-ID: <1daf6744-29fa-483c-bcc9-a0caa045a5b0@sifive.com>
Date: Tue, 22 Dec 2026 13:30:23 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] lib: sbi_ipi: Clear the interrupt before ipi_type
 in sbi_ipi_init()
To: "David E. Garcia Porras" <david.garcia@aheadcomputing.com>,
 opensbi@lists.infradead.org
Cc: anup@brainfault.org, himanshu.chauhan@oss.qualcomm.com,
 ramiro.rubio@aheadcomputing.com
References: <20261222183642.2006248-1-david.garcia@aheadcomputing.com>
Content-Language: en-US
From: Samuel Holland <samuel.holland@sifive.com>
In-Reply-To: <20261222183642.2006248-1-david.garcia@aheadcomputing.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_113027_718062_E0F43AFF 
X-CRM114-Status: GOOD (  20.73  )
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
> sbi_ipi_init() clears ipi_type first and the pending interrupt second. If
> another hart sets a bit in ipi_type and raises the IPI in between, the
> interrupt is lost but the bit stays set.
> 
> sbi_ipi_send() raises an IPI only when ipi_type was zero, so later
> senders never raise a new one. A remote fence sender then spins in
> tlb_sync() until the target hart is stopped again.
> 
> Clear the interrupt first and then ipi_type, the same order that
> sbi_ipi_process() uses. An IPI sent after the exchange keeps its
> interrupt pending.

This changes a partially-lost IPI into a completely-lost IPI, but it is still a
bug. A hart should never receive a (non-raw) IPI while it is executing
sbi_ipi_init(), because harts in SBI_HSM_STATE_START_PENDING are excluded from
sbi_hsm_hart_interruptible_mask().

In fact, ipi_type should always be zero at the start of sbi_ipi_init() because:
 * Scratch space is memset to zero during cold boot, or
 * ipi_type was cleared in sbi_ipi_exit() during the last hart stop.
So there should be no reason to clear ipi_type here at all.

The underlying bug is the lack of synchronization between sbi_ipi_send() and
sbi_ipi_exit() to maintain the invariant that no IPIs are pending after
sbi_ipi_exit() returns. This could be done with spinlocks, though maybe a more
efficient way is to reserve a bit in ipi_type for "this hart is ready to receive
IPIs" and check that in sbi_ipi_send() (i.e. cmpxchg).

Regards,
Samuel

> 
> Tested on QEMU virt with 4 harts and debug delays to widen error window
> 
> Fixes: 07419ec84bc3 ("lib: sbi: Prevent redundant sbi_ipi_process")
> Reported-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
> Signed-off-by: David E. Garcia Porras <david.garcia@aheadcomputing.com>
> ---
> Changes in v2:
>  - New patch.
> 
>  lib/sbi/sbi_ipi.c |    8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/lib/sbi/sbi_ipi.c b/lib/sbi/sbi_ipi.c
> index b04a587..48b2630 100644
> --- a/lib/sbi/sbi_ipi.c
> +++ b/lib/sbi/sbi_ipi.c
> @@ -383,10 +383,14 @@ int sbi_ipi_init(struct sbi_scratch *scratch, bool cold_boot)
>  	}
>  
>  	ipi_data = sbi_scratch_offset_ptr(scratch, ipi_data_off);
> -	ipi_data->ipi_type = 0x00;
>  
> -	/* Clear any pending IPIs for the current hart */
> +	/*
> +	 * Clear any pending IPIs for the current hart. Clear the interrupt
> +	 * before ipi_type: an IPI sent in between must not leave ipi_type
> +	 * set without a pending interrupt.
> +	 */
>  	sbi_ipi_raw_clear(true);
> +	atomic_raw_xchg_ulong(&ipi_data->ipi_type, 0);
>  
>  	/* Enable software interrupts */
>  	csr_set(CSR_MIE, MIP_MSIP);


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
