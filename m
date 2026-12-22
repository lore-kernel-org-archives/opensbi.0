Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8766606A687
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 04:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AG35I0Ee;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IWQrxbs1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dkjRZrz/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9Qs7QdypQBae9zPTck7IgUHBsDjueGQbDsMK2/HpMiM=; b=AG35I0EeWIoM3zH6UTClqE5ZWL
	M05riidSPqVyS9nOTRZSlqkWHG85uHTQ/0VL5MCnzlEQ3hFF6kgZ7kJARRKzJ5BmYXUaIf/MfhkH/
	l74Team0dKSz1SZpVuF8OiyYnwvsaHbQ3TPpcmwKEooMYzGtona3Hm1Y4w4iKJLaB+ZLKxvJlPq6S
	r2MdE7hiWiZSDCdtffmlDQUr8juMDWLKrbpCrOh65Qm0NJprl4BD4zpfAp6nZqZtENnms7EEdfvOc
	W1UV+5wDSIe+4535i/gGrYDHYvyd+HvPZiwl7HN/gaLPNjnZeE8lPLbpI6Yxj3BxC12UFIuxvGdTr
	7dS5/eaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfr4k-00000009dZg-0Gpm;
	Tue, 22 Dec 2026 04:02:10 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfr4g-00000009dYn-2q6n
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 04:02:07 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0k5P92183715
	for <opensbi@lists.infradead.org>; Tue, 22 Dec 2026 04:02:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=b4/pl0KF6KhMA27gLOc7otGZ
	ebftCxFeAWW2/ZBm8QU=; b=IWQrxbs1eZFMP1GaPsAqBlQKDDLatlGYYemhBrNI
	AtsBm/CXgmWXP9zdRo0xDgvaa680y7XGmE6Za3DQ2bYz+06o1AV4+PRbimh+KW39
	z/Xod2dpkjFgNhPpL0cDsEmEyG/Z6ZM4u565JSPgWRD8lyJnUoKFT8reW0D9pHuR
	M6WHKEInHjtVFuwHeVAN5vKWJzv5FWG6FMbphUYJl51+aL+xQK7nLqEIWds2nsh5
	zf7V/ve/8VplBhtIUn1x5pAp+ZMQNX5Nie7OY00ZpeuM5t595oIHkOrAA4wpclWn
	xl3GjyQJ+zvQWtmUjtZDPu2COmqbdXrxr/zOpRlOxLGb/g==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3geb5da-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <opensbi@lists.infradead.org>; Tue, 22 Dec 2026 04:02:04 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38ab6e9c69bso719482eec.0
        for <opensbi@lists.infradead.org>; Mon, 21 Dec 2026 20:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797912124; x=1798516924; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b4/pl0KF6KhMA27gLOc7otGZebftCxFeAWW2/ZBm8QU=;
        b=dkjRZrz/dozm7Qxt781pWuTB+TlygBsszFNDwNMW1D3jokvLoSIW4Tav/6jJeYfMTt
         sKQVBWwxy3b7RqjW/5PhUFuRutq5vywr8ouNAexfQ9/jVuIsQmGPTb41H8rXmYq8yGwJ
         9y5ZqP6AAfegp/YdgLhwd2Q5knLzmDhKrBKxjaVbHqVOon+nIOQVBJI88ERCNI1EKJWP
         DVYRjMdRSbYW4yw/gL6CuLicCQyfMwVyC+vCcpE8w6P29pechoJeW3Z7unlC1Owd9CFW
         BGb38YKEYMl8PSQZtGDClD/zFc9kOa8NKN6MWsEBogGMCuU0SnFdK5pfnZ2/ysqKzLqq
         iFSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797912124; x=1798516924;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b4/pl0KF6KhMA27gLOc7otGZebftCxFeAWW2/ZBm8QU=;
        b=2Yst8zvBNuyxjJI51dKakyEea6fqiodfjz5Nz9d/dvY67AGyyNbtCo9r/AelXuSv9r
         3yPZYGdTRqlAvDJOvllCh0gyO7F3B7xu4bPVLjTBsZ6i6neRPZ4nF6j11m2+X0aMtVa1
         xcBon8a22hH3RT8yi0DYPhMejoUhJ5psPGnFuwguROW21SIb8qWDrnTbMkKDwX4KyuxI
         SsLQWEYlwudUJ5e/A9+m9/sL62ifobsPPVI9k2+TeB2f9jMo99JPRQTeEbJb/9P9m2vL
         33VgkV0JZuD/JxOHMd23r04dKQbk4w793GGkjMyxyPQFtuHsvDzSOdt1MLaoCfpunsyN
         Aszg==
X-Gm-Message-State: AB4q+uEl+o+8trlvBe/WFAspY7zgL08lGcsKgkEXTaxXtEtVoLaSdA14
	fcFajxDeyDePBAcWTtwgDvpq1/SYASuOSSrqo+DtEpGnQtYYVJf38tijMmpWzsgYPnmQ3gtBnnO
	Yxu8xXt2bDo9Bg5WoKEzyAPQVjMbLpzmom1VjOGca5HPvUPAalCskJjML3fTsK8R1pw==
X-Gm-Gg: AZFdTZc5JvYDN022h+jlyuRK21k6oTwUU6zUmD8/rqzNci+JJlIzOL1oh8ber/joxd5
	IPDGG3Y5MeH8/48TkIzeLaR9LjNGoTmFQZ6vspQeAnvMSzYrdFXy06BdQD11Yg3DS6AduRtIxOw
	RjChMIicmmAEHmlINhoBTLVdIcm5DWe94fYqpDprF995OF38CVJsv+UB3tqDAQdK9aJsfzfB/BE
	CgzpN0SamihluhW/oS/u2l7GZ2KTpaBovy8ZdcZzb++j7X0mirkGroJn2Vzug3DL8k18X5kkQqH
	tbCwlf+m1TdgaN3Rwb9/zjRUC4Gbf9PfbzZgBTv9HLUD+uee5kbTFJFbwRtxnttFLW4BT7hhBOL
	rXtQjkDvSKbn6NhtRq019VOH9OTDwv5+voQRtMxrBNcc1V9To2ITIr4m7lEJJ/DzCuwEbqoyvlx
	0RgTkKiu6DLJ+SF2A5sMpKiKdlRYw9j28JJtTQ0WOTta3H4XyOw8ZMWl1WnuvRa5LE0Lb/CN3QE
	21mjO8tBiIC
X-Received: by 2002:a05:701b:4506:20b0:1b7:7c3d:5521 with SMTP id a92af1059eb24-1c9b7f9c489mr777864c88.15.1797912123574;
        Mon, 21 Dec 2026 20:02:03 -0800 (PST)
X-Received: by 2002:a05:701b:4506:20b0:1b7:7c3d:5521 with SMTP id a92af1059eb24-1c9b7f9c489mr777841c88.15.1797912122962;
        Mon, 21 Dec 2026 20:02:02 -0800 (PST)
Received: from hu-himchau-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm28606666c88.15.2026.12.21.20.02.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 20:02:02 -0800 (PST)
Date: Tue, 22 Dec 2026 09:31:58 +0530
From: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
To: "David E. Garcia Porras" <david.garcia@aheadcomputing.com>
Cc: opensbi@lists.infradead.org, Anup Patel <anup@brainfault.org>
Subject: Re: [PATCH] lib: sbi: dbtr: release all triggers on hart warm start
Message-ID: <ayn2NuFhOTtsYeDs@hu-himchau-blr.qualcomm.com>
References: <20261204232538.736152-1-david.garcia@aheadcomputing.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261204232538.736152-1-david.garcia@aheadcomputing.com>
X-Proofpoint-ORIG-GUID: 5Mdvhvsj2V-I4JcDssVeVDBSG4dd_y_0
X-Proofpoint-GUID: 5Mdvhvsj2V-I4JcDssVeVDBSG4dd_y_0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxMSBTYWx0ZWRfX2DohWsZSIuMw
 J6+chVjtAsBtuKdDP1zQNvBBVhTMdVd597xJYt5zE6tTYJACzBN/U/ibqwPVgf/MHfCIxmrbhVI
 2/KV4wz6OPqyUtWYSyIYrD7+cPjqmjMIyz/u814akoFn61UVnN7oCA+JGKm8LNTUuO3C9wKsulm
 9hhx1KnLJw8xF1XXN11FM+bWqFpH1EN3KNzjBvWCpE1nmhp46Fmb//sm81hKc/271muO+MoB8RN
 199s/vRBrQafW5Z2TmV85h8ysJUhF3BB+ucKA+TzZ6RHkHoPF+kyLjS6voBZDDLf8T1Y7GsiXma
 rEEUZOzkXEh4tbKCvruCL+GRjcZP4orM2unche9h3TI31xa0koQ0ywqymIA8HZJJTlmwRn0YQIZ
 rxoKl8IiRoYtE3dNmZCxEONf1BAWmw9akHfMh2EDXVUze1ID0EUtaj2xVSlJjLzANuiLZDTyeOA
 pkm2MSXvEhotTWhtlBw==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b29f63c cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=mlbbMAg2AAAA:8 a=EUspDBNiAAAA:8 a=4Odzc2nYKDZtwTEIxlsA:9
 a=+jEqtf1s3R9VXZ0wqowq2kgwd+I=:19 a=CjuIK1q_8ugA:10 a=PxkB5W3o20Ba91AHUih5:22
 a=MVgJjSScqoDYXLft4fpg:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxMSBTYWx0ZWRfX2hsUM60Nwndj
 8W21wUsGH/VD3EzplIrSvuoC9QV0c4gqAk9t8/SuC9r2dq1CmjHQf8OAee+oS3QnT7mJzG1uv9T
 0enMVt/FY1V+250C6OGmOcEvSB0ZRLU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220011
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_200206_866088_50B15124 
X-CRM114-Status: GOOD (  30.46  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 04:25:38PM -0700, David E. Garcia Porras wrote:
> On a hart warm start (HSM HART_STOP followed by HART_START),
> sbi_dbtr_init() skips the trigger probe. It disables the shared
> memory and sets available_trigs back to total_trigs, but it keeps
> every trigger of the previous supervisor instance MAPPED in the
> trigger state and armed in tdata1/tdata2/tdata3.
> 
> The new supervisor instance did not install these triggers and does
> not know about them, but they still fire. Also, available_trigs no
> longer matches the MAPPED triggers:
> - TRIGGER_INSTALL of total_trigs triggers passes the count check
>   and then fails with SBI_ERR_FAILED.
> - TRIGGER_UNINSTALL of a stale trigger raises available_trigs above
>   total_trigs.
> 
> Release all triggers of the hart on a warm start: clear the hardware
> trigger with dbtr_trigger_clear() and reset the software state with
> sbi_trigger_init(), keeping the probed type mask and index. This
> matches other per-hart extensions (for example PMU), which also drop
> their configuration on a warm start.
> 
> Move dbtr_trigger_clear() above sbi_dbtr_init() so that the new
> helper can use it.
> 
> Fixes: 97f234f15c96 ("lib: sbi: Introduce the SBI debug triggers extension support")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: David E. Garcia Porras <david.garcia@aheadcomputing.com>
> ---
>  lib/sbi/sbi_dbtr.c | 43 +++++++++++++++++++++++++++++++------------
>  1 file changed, 31 insertions(+), 12 deletions(-)
> 
> diff --git a/lib/sbi/sbi_dbtr.c b/lib/sbi/sbi_dbtr.c
> index c97e625f..63721bb1 100644
> --- a/lib/sbi/sbi_dbtr.c
> +++ b/lib/sbi/sbi_dbtr.c
> @@ -229,6 +229,33 @@ static inline void sbi_free_trigger(struct sbi_dbtr_trigger *trig)
>  	hart_state->available_trigs++;
>  }
>  
> +static void dbtr_trigger_clear(struct sbi_dbtr_trigger *trig)
> +{
> +	if (!trig || !(trig->state & RV_DBTR_BIT_MASK(TS, MAPPED)))
> +		return;
> +
> +	csr_write(CSR_TSELECT, trig->index);
> +	csr_write(CSR_TDATA1, 0x0);
> +	tdata_write_safe(CSR_TDATA2, 0x0);
> +	tdata_write_safe(CSR_TDATA3, 0x0);
> +}
> +
> +/*
> + * Release all triggers of the hart, in software and in hardware. Used on
> + * a warm start, where the new supervisor instance did not install them.
> + */
> +static void dbtr_hart_triggers_reset(struct sbi_dbtr_hart_triggers_state *hs)
> +{
> +	struct sbi_dbtr_trigger *trig;
> +	u32 i;
> +
> +	for (i = 0; i < hs->total_trigs; i++) {
> +		trig = &hs->triggers[i];
> +		dbtr_trigger_clear(trig);
> +		sbi_trigger_init(trig, trig->type_mask, trig->index);
> +	}
> +}
> +
>  int sbi_dbtr_init(struct sbi_scratch *scratch, bool coldboot)
>  {
>  	struct sbi_trap_info trap = {0};
> @@ -259,8 +286,11 @@ int sbi_dbtr_init(struct sbi_scratch *scratch, bool coldboot)
>  	sbi_dbtr_disable_shmem(hart_state);
>  
>  	/* Skip probing triggers if already probed */
> -	if (hart_state->probed)
> +	if (hart_state->probed) {
> +		/* Warm start: do not keep triggers of the previous instance */
> +		dbtr_hart_triggers_reset(hart_state);
>  		goto _probed;
> +	}
>  
>  	for (i = 0; i < RV_MAX_TRIGGERS; i++) {
>  		csr_write_allowed(CSR_TSELECT, &trap, i);
> @@ -552,17 +582,6 @@ static void dbtr_trigger_disable(struct sbi_dbtr_trigger *trig)
>  	csr_write(CSR_TDATA1, trig->tdata1);
>  }
>  
> -static void dbtr_trigger_clear(struct sbi_dbtr_trigger *trig)
> -{
> -	if (!trig || !(trig->state & RV_DBTR_BIT_MASK(TS, MAPPED)))
> -		return;
> -
> -	csr_write(CSR_TSELECT, trig->index);
> -	csr_write(CSR_TDATA1, 0x0);
> -	tdata_write_safe(CSR_TDATA2, 0x0);
> -	tdata_write_safe(CSR_TDATA3, 0x0);
> -}
> -
>  static int dbtr_trigger_supported(unsigned long type)
>  {
>  	switch (type) {
Looks good.

Reviewed-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>

> --
> 2.43.0

-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
