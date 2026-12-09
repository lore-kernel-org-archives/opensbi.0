Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 594F1606A333
	for <opensbi@archiver.kernel.org>; Wed,  9 Dec 2026 05:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iSmPkIAy;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nl3JG/RI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=exuNINh9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=reJRixVjUC9YWEXNejdyoARXJxrc4TEygtQZxNnGKAY=; b=iSmPkIAyZn8eWzHcGCv60S02vm
	cHEs++sel2PE4UiiZh3wyf+ONlp1no1eQJqHs01wcoYj+pQVoozb3YRalMNCe6UJ3XFUDm7PQ9C+Z
	X0PO4oeTVFM9hbVulq/3iD7/NkwF/tsZsJXgZ6RO9ALKu+Nd+Rvkj1YxuZMIlqRiGqgpBwb+xnyc7
	29b7X9up3FN5QNlYnhlV0yVRIs/G//951c9nFOVLfNhrKDr92NuHciFtDeOd9TwXkIAsvURR5ZqKd
	c8eEL9pfUrEPsWdfWfjpW2XmwGkCujS3gzi2/mUg/7vJkfNtYrcuZCKq5B7p43VssXecKomQWKVWJ
	qfUmY22Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb9nd-0000000ArBA-2iDk;
	Wed, 09 Dec 2026 05:01:05 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb9nT-0000000ArAH-1Tcu
	for opensbi@lists.infradead.org;
	Wed, 09 Dec 2026 05:01:02 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9206fW3945920
	for <opensbi@lists.infradead.org>; Wed, 9 Dec 2026 05:00:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=M5wGlN3ZWsNqKjW1iUPAdXsP
	NgiqugFAyIxMjBvnT0s=; b=nl3JG/RIc4yzedN+F9hUxEDBQ/PwTyawjgrn5X6n
	/1NunEmf5N/kNxTtJo/OTL0RXrGetdnapAX8qRMPE2pqUJpDNw99Y6nB5tziph8T
	+a8hsFlenT9iOokiG0tdV3xlY1nBVGIkGbJJLlye29TevTGUfA4ZgzrpX5B0N1gv
	tHL8Upei+290oy7v83UiF7KQVqA5IQgFRSWcLfjoM+XP+YCct/wnrVfnKrugHxyE
	5Uf2Fr0xBgqIx2i7zMxH0DTz5ozNxFvIBqn4O1tQeVLox1+n+P9w/Qx9Zg8zT+Y0
	u3DTQPV8Uh8pd7xBNks4yr7ujdyxc/tQ6P9DxV7oKg6y3w==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtmrjpp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <opensbi@lists.infradead.org>; Wed, 09 Dec 2026 05:00:53 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f48795so1677386c88.0
        for <opensbi@lists.infradead.org>; Tue, 08 Dec 2026 21:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796792453; x=1797397253; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M5wGlN3ZWsNqKjW1iUPAdXsPNgiqugFAyIxMjBvnT0s=;
        b=exuNINh90zoE2ZF2Ryej17NGdkPySK3v77CWjY+pWp1PQL2LnHzpQosVnJNIoG+CC/
         usd7MnZo3HgAQJTbVD0UfwpQP9O3GxBdh2tHTrPbcMsOieZWwvS1tJ6w/fmbxXBAFwHb
         V6dHJ3SFoYVlK9rAnojmYyTkcEhoCvJMgc6OXu6WVPBXQ6zxLyX6K8AObcqDTpYtUect
         pRo6pK8BCjTf/0pHAAirJ4oC9412+N2C2VR14ZaVP/redVX7K11OaptpKdrnVv9mt7d8
         CGkSiu4NGt8G9IlMgpRcuX3XY8Oc39w8dY87kqAGAMZ9BO/pZ8fBsAJmBOne3FdC8I2C
         C7CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796792453; x=1797397253;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M5wGlN3ZWsNqKjW1iUPAdXsPNgiqugFAyIxMjBvnT0s=;
        b=p+UCd4f0y3wJpf7A3WUlP6ApBQLCaAvhcqTTMK7sNV98mnLzleP8aIVHmI30G4Hnxd
         vgt7ZIf/iEa1Lxa8cxyV1zBQP3wijAGrzcFauKcL09pCbkTD+KYmdcldYLpZMTKAPZ3D
         QFkOFVRHFa1TJsdHmhvKeZj1rqPkXSDilrhzRG49dhB/Lh1ZQ0I6x4Qnusb0phbhBoke
         SB3J5wP9XlmI54hUkudYbavnObGP6w0vSFxH+qJfDLUJKL99Djln/KyGmk2z7GyE+/Ex
         DmZFBuPFkms8Gr0A4tXMb967/w2SsXnkZMSKHXWAHomqELsZuGxEVraGv8onTJKylwJp
         p4Pw==
X-Gm-Message-State: APuU4Z/rw2pIs5cpYTHXLmlRAbPZSwF2nYPYoUFvGgnxlUtZR1h6H/aa
	q3WOdV0yfcVlziQ6gTztq029wiTVnrXpbjoFnRp6rLz7PBUYn2/1t53IohXujE35Tv3d99fRcYo
	cjaVsu9i9J4sLw4KxY0NjSOQQyEWVC668yPbqOrDNPkUifOKKh16GO58sWPnmx/EWAA==
X-Gm-Gg: AZFdTZfFsmKvPrI2u86xbIoPM/ybUGT/ObQ1mm0XmtyeHgutj2zrMLBz+25vkJ/S+bR
	jDtJqQAX6uCjKJrwVQtOCFMOnpFTrmxaEwGAcmLHihDFwrgKC648luWHeaBdi/typj299WMTJes
	smOKOL3RUWjTbufVwSMgJNQWGqKFgftcN1bcoPjrSX5S9Jyy+si5GCem79JikSC8hkmqlnbffI2
	H3ayZS98EkZlZ18ujFu5bx1LYCpVbpCeyyFwsLCKllo8cx2Z1HHnrLL0lyh1VgCVbT7bBSD11bD
	zIUao+88PbeXhAPnDBk62nkFUVXr67YxXvRwFNqZmVpTCyaY0OquoR9JWZFZ9wY+DmatX58G4ss
	eV4u0pSyQhVVqa6T/SwaOI39ybQifmh0DAf7X73YFQvJ+Qg+3r8SQyAta01a53M6jP38Ukm025V
	lutjP3DVOW5RCWfNtVM84qWyPK5vm2J64th5EkgMKyF/HVxL4nZgmQIchq7Yy23W2zXLis3H2S
X-Received: by 2002:a05:701a:c9cb:20b0:1b5:283:79c8 with SMTP id a92af1059eb24-1b5fe6fe2e5mr1189815c88.4.1796792452959;
        Tue, 08 Dec 2026 21:00:52 -0800 (PST)
X-Received: by 2002:a05:701a:c9cb:20b0:1b5:283:79c8 with SMTP id a92af1059eb24-1b5fe6fe2e5mr1189787c88.4.1796792452245;
        Tue, 08 Dec 2026 21:00:52 -0800 (PST)
Received: from hu-himchau-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe689c7esm5140977c88.10.2026.12.08.21.00.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:00:51 -0800 (PST)
Date: Wed, 9 Dec 2026 10:30:46 +0530
From: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
To: liutong <liutong@iscas.ac.cn>
Cc: opensbi@lists.infradead.org, hchauhan@ventanamicro.com,
        apatel@ventanamicro.com, npiggin@gmail.com, xypron.glpk@gmx.de
Subject: Re: [PATCH v2] lib: sbi: dbtr: validate trigger configuration before
 writing CSR
Message-ID: <axjgfiv-98RaP1wb@hu-himchau-blr.qualcomm.com>
References: <20261125030930.3743680-1-liutong@iscas.ac.cn>
 <20261126024519.251642-1-liutong@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261126024519.251642-1-liutong@iscas.ac.cn>
X-Authority-Analysis: v=2.4 cv=EvZHPicA c=1 sm=1 tr=0 ts=6b18e085 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=JfrnYn6hAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=mL4b7JFJUZSt2_XLssMA:9 a=CjuIK1q_8ugA:10 a=Fk4IpSoW4aLDllm1B1p-:22
 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-ORIG-GUID: zJyx24N4S9Fs5y64QBUL6DPNq7MR8FDa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAxNiBTYWx0ZWRfX6hhznC6mPPmX
 P+OsGyJJPdyRIQ70X5S/OFPPS70tHGp7YXepEUtiHKz4tMm6D+uY19UTxAf4Cc36QEZZzGPKJv5
 tZOKXjhs04dRa9We2jHjILSFdt7GbnE=
X-Proofpoint-GUID: zJyx24N4S9Fs5y64QBUL6DPNq7MR8FDa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAxNiBTYWx0ZWRfXy42z8WgeWIFn
 vKCm2HlIxYB0hgFjLBKsQRUBfKATK7ysWL/28WskToIOdVss4q9nWToaI2yShWS7a5iDuTsU+oT
 ItgnepLowL0i390Qcim+Twc+sEdPnaN696ziFu7zLykR6fGgYgp3HR2RdnYXCzLhGFgS2aSRdwa
 SPz7Ls+nuFPeu5cwivtkR/xnv60Yhq+lJgTSj9SxhCtFY0BIWp8tBMrG23tfFfqb1AAgap9x0pJ
 AzlUVsC3bChFwl6/rqf6txWW2kmc8pAMB/66um4onYMM51JmGN2Qnq5YNk0cjAuA1aDFgWHJwyV
 UeYltquuHBihQfItNCm7v03N52Tr1JazRxip98J2O/WePKHGSBfZHMFIh6Bh0wTfFsdNjJTTaKu
 rt04VXW3bUoVKz3lWIymtBjOHfUZBLm6kHwcQwxMm71F5oBx3I7FocRbWPdWkJnrr1fyHkUdM0B
 RN4t+/gaFbtcg2Kw6wg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015
 lowpriorityscore=0 adultscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090016
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_210059_316761_CAD6CDB2 
X-CRM114-Status: GOOD (  27.74  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 02:45:19AM +0000, liutong wrote:
> Move the validation of tdata1 to dbtr_trigger_enable(), where it is
> written to CSR_TDATA1. This prevents S-mode from modifying the trigger
> configuration between the validation pass and the install/enable pass,
> allowing an invalid configuration (with DMODE or M bit set) to reach
> the CSR.
> 
> The install pass reads the shared memory twice: once in the dry-run to
> allocate slots, and again during install to program them. S-mode can
> rewrite the entry in between. Validating at the CSR write point closes
> this window and covers all three callers: install_trig, enable_trig,
> and update_trig.
> 
> Fixes: 97f234f15c96 ("lib: sbi: Introduce the SBI debug triggers extension support")
> Reported-by: Nicholas Piggin <npiggin@gmail.com>
> Signed-off-by: liutong <liutong@iscas.ac.cn>
> ---
> v1: https://lore.kernel.org/opensbi/20261125030930.3743680-1-liutong@iscas.ac.cn/
> v2: resolve the unresolved conflict markers accidentally included in v1's
>     update_trig hunk, add the missing forward declaration for
>     dbtr_trigger_valid(), and free the trigger allocated in install_trig
>     when the new check fails.
> 
> Applies on top of
> 
>   [PATCH v2] lib: sbi: dbtr: validate trigger configuration in update_trig
>   https://lore.kernel.org/opensbi/20261115163732.746589-1-liutong@iscas.ac.cn/
> 
> Build-tested with PLATFORM=generic for RV64 and RV32.
> 
>  lib/sbi/sbi_dbtr.c | 36 +++++++++++++++++++++++++++++++-----
>  1 file changed, 31 insertions(+), 5 deletions(-)
> 
> diff --git a/lib/sbi/sbi_dbtr.c b/lib/sbi/sbi_dbtr.c
> index 9b5d25617194..d2617252f305 100644
> --- a/lib/sbi/sbi_dbtr.c
> +++ b/lib/sbi/sbi_dbtr.c
> @@ -460,17 +460,27 @@ static inline void update_bit(unsigned long new, int nr, volatile unsigned long
>  		__clear_bit(nr, addr);
>  }
>  
> -static void dbtr_trigger_enable(struct sbi_dbtr_trigger *trig)
> +static int dbtr_trigger_valid(unsigned long type, unsigned long tdata);
> +
> +static int dbtr_trigger_enable(struct sbi_dbtr_trigger *trig)
>  {
>  	unsigned long state;
>  	unsigned long tdata1;
>  
>  	if (!trig || !(trig->state & RV_DBTR_BIT_MASK(TS, MAPPED)))
> -		return;
> +		return SBI_ERR_FAILED;
>  
>  	state = trig->state;
>  	tdata1 = trig->tdata1;
>  
> +	/*
> +	 * Validate tdata1 before programming CSR. S-mode can modify the shared
> +	 * memory between the validation pass and the install pass, allowing an
> +	 * invalid configuration (with DMODE or M bit set) to reach CSR_TDATA1.
> +	 */
> +	if (!dbtr_trigger_valid(TDATA1_GET_TYPE(tdata1), tdata1))
> +		return SBI_ERR_INVALID_PARAM;
> +
>  	switch (TDATA1_GET_TYPE(tdata1)) {
>  	case RISCV_DBTR_TRIG_MCONTROL:
>  		update_bit(state & RV_DBTR_BIT_MASK(TS, U),
> @@ -516,6 +526,8 @@ static void dbtr_trigger_enable(struct sbi_dbtr_trigger *trig)
>  	tdata_write_safe(CSR_TDATA2, trig->tdata2);
>  	tdata_write_safe(CSR_TDATA3, trig->tdata3);
>  	csr_write(CSR_TDATA1, trig->tdata1);
> +
> +	return SBI_SUCCESS;
>  }
>  
>  static void dbtr_trigger_disable(struct sbi_dbtr_trigger *trig)
> @@ -687,6 +699,7 @@ int sbi_dbtr_install_trig(unsigned long smode,
>  	unsigned long ctrl;
>  	u32 claimed = 0;
>  	int slot;
> +	int ret;
>  	struct sbi_dbtr_trigger *trig;
>  	struct sbi_dbtr_hart_triggers_state *hs = NULL;
>  	bool tdata2_impl, tdata3_impl;
> @@ -796,7 +809,14 @@ int sbi_dbtr_install_trig(unsigned long smode,
>  					 lle_to_cpu(recv->tdata3));
>  
>  		dbtr_trigger_setup(trig,  recv);
> -		dbtr_trigger_enable(trig);
> +		ret = dbtr_trigger_enable(trig);
> +		if (ret != SBI_SUCCESS) {
> +			sbi_free_trigger(trig);
> +			*out = _idx;
> +			sbi_hart_protection_temp_unmap_range((unsigned long)shmem_base,
> +							     trig_count * sizeof(*entry));
> +			return ret;
> +		}
>  		xmit->idx = cpu_to_lle(trig->index);
>  
>  	}
> @@ -839,6 +859,7 @@ int sbi_dbtr_enable_trig(unsigned long trig_idx_base,
>  	unsigned long idx = trig_idx_base;
>  	struct sbi_dbtr_trigger *trig;
>  	struct sbi_dbtr_hart_triggers_state *hs;
> +	int ret;
>  
>  	hs = dbtr_thishart_state_ptr();
>  	if (!hs)
> @@ -847,7 +868,9 @@ int sbi_dbtr_enable_trig(unsigned long trig_idx_base,
>  	for_each_set_bit_from(idx, &trig_mask, hs->total_trigs) {
>  		trig = INDEX_TO_TRIGGER(idx);
>  		sbi_dprintf("%s: enable trigger %lu\n", __func__, idx);
> -		dbtr_trigger_enable(trig);
> +		ret = dbtr_trigger_enable(trig);
> +		if (ret != SBI_SUCCESS)
> +			return ret;
>  	}
>  
>  	return SBI_SUCCESS;
> @@ -857,6 +880,7 @@ int sbi_dbtr_update_trig(unsigned long smode,
>  			 unsigned long trig_count)
>  {
>  	unsigned long trig_idx, tdata1;
> +	int ret;
>  	union sbi_dbtr_shmem_entry local;
>  	struct sbi_dbtr_trigger *trig;
>  	union sbi_dbtr_shmem_entry *entry;
> @@ -922,7 +946,9 @@ int sbi_dbtr_update_trig(unsigned long smode,
>  			return SBI_ERR_NOT_SUPPORTED;
>  
>  		dbtr_trigger_setup(trig, &local.data);
> -		dbtr_trigger_enable(trig);
> +		ret = dbtr_trigger_enable(trig);
> +		if (ret != SBI_SUCCESS)
> +			return ret;
>  	}
>  
>  	return SBI_SUCCESS;
LGTM

Reviewed-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>

> -- 
> 2.34.1
> 
> 
> -- 
> opensbi mailing list
> opensbi@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/opensbi

-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
