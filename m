Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D26606A33A
	for <opensbi@archiver.kernel.org>; Tue,  1 Dec 2026 03:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ttn8fpWN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LY8tiJ2A;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iMbrCSqd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=c6PWp7aBbr+nCXPDF2u69dKmZjFHDSA/GaIg98Edeh4=; b=ttn8fpWNEoGFtAwAXvIc6ishBS
	yIcCxNC+2iRb3/FSa1wDN3nh99U08jklh3mFo1gZOMk2javC54KjCvASYmb0s+NkqIoCE32qIelkd
	M3wKumbFCGid5Cwd4odFmxDF2H6uA4M/V8RZJnWlo6kWzOB33czNtXSanIRRbOE5CILBfEAxpJKdE
	pcAivUFf+5eOW+EnKBXvPS/LkuCY5BBV/M97l/F4T4n4J/ESKp12Z5SdjHS7vx8hO8k55vRAm9QUY
	5iaCGxw68NWTZvUKKJmzqsOMGAYcyZblVgJCYyorAPVgjpgJjO1vZfLK6ipTyWdaaUGF41JabY9Du
	U59IzmmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYEVO-00000006S7W-338r;
	Tue, 01 Dec 2026 03:26:10 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYEVJ-00000006S6b-3Jsf
	for opensbi@lists.infradead.org;
	Tue, 01 Dec 2026 03:26:09 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12LSKb399624
	for <opensbi@lists.infradead.org>; Tue, 1 Dec 2026 03:11:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=hWnkGY4h2UpYJoEiP2ijRvYt
	XfSYk6lzW3TWWsNFPAM=; b=LY8tiJ2AZ394RHdnJ9iyQqx2kUYJBZMVY2C+fl8C
	Lo4gZDsc2JK7DFt8agCe0vYXo49NH6jjfU/xStXjSmbJkiQ3g9ze+EGX0xcSFTE9
	ETYFD/F8YiUJgRuEY5HyhrQFJh8HwI4KGVXpKH5xaNgSDkqk9DwgVZh1ur8ntSCe
	3g08MoDFOEUUbrlyiluQS6DkzBheAb50kGWFb2gN5jBBIjJFAn5y+nOb46cme3CP
	4WVbCuG5L12jD5spj4Z3shTh7xqGwx2eLGf3myoG0+ahPaxCvZh5zLmtlNl2ludy
	8WYL3ErUtWqnfU3WU0Rv0xKgN/N0Dmsa+0THe6p9mYL4Bw==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0ux1j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <opensbi@lists.infradead.org>; Tue, 01 Dec 2026 03:11:16 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-139b62317d0so14476960c88.0
        for <opensbi@lists.infradead.org>; Mon, 30 Nov 2026 19:11:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796094675; x=1796699475; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hWnkGY4h2UpYJoEiP2ijRvYtXfSYk6lzW3TWWsNFPAM=;
        b=iMbrCSqdEtP7QQM4hRv16TGRVjgA0yLd90sKU1+/ALwLWuZMjgs605PBJo0+PPASov
         lxAu9m96P61/K2i8vaW6jkCRESrFSnrOL/35dUdNpnH7fT0Ygy9h1uwHxqtr3pCuEXu/
         /sY6TwBVp+fZGStL9zkV3eH6DhuPIrgljPZ1ZaRBuJNvQXaMiCqs4TghUDmQIs/ZnR8q
         9zwFpVKAkHkGi6OoYx0hxBwJhO4N9l9hVKkjd/POlbvioit0T/rqIdKebpN2zqOnuac5
         mPtKSL5xZdS0tH2cYMyajy1jUrtVaTjLr/DEfkNvh0OeNT6CEC5kScuVK9z7NX0DoC3b
         0osQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796094675; x=1796699475;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hWnkGY4h2UpYJoEiP2ijRvYtXfSYk6lzW3TWWsNFPAM=;
        b=ZfbFGH1yxNnDkhLgkG+43qwMq/hVSfXCE24cc44UnQHH57GdRpT/4lnQV0d2jrp1ox
         g8Y3+m3SIMKSA0dDb6u2Wubz3n4A8/o+lH5qcV6xmS33gU8wJh7UnfLdvUqu8Jnpijb1
         ppbOGk1V9WyfSM5HSEj2/DpYUD6cYlZXF/ilvDmyZv7GYGNwCqhRlWlyLIetYCBvpUVf
         x67Uuye+HyVenGNXlNOdGoV2oxhpruL1JDXyWzXp+Of10it710zFnjwSJhACbjPWKngK
         3zwfyDdAuCqthz/nDJLsJII037pXb6lC0HFCNUYt3Oc1kt12G3p3JlA8MDNsOWhHK+/7
         OW8Q==
X-Gm-Message-State: APuU4Z/SCNdayHL1dULaEbqyrGZq3wQ+4FjVsl2UWTz+ruGhTilCf2BL
	7I7IJlxiWQyWI0+X1t3r1rSSRfZn2X6BykjmcicN9kdOqy224ASuLSlYF5aFjCpU1nBe88Q2mMo
	VpccJ6SpoQkt6Q9X6oL0nNRqGTXaENOizvkdo+4W6FkD7tLydN4zb8fHDHxLfDI4q5Q==
X-Gm-Gg: AZFdTZcSoourO32xT7NJ3w+ZN7Fm1j7Oqj6figb/m+/IBLOg8fz+Ghc9hBi/PErhGaE
	LlXpAoE41jpF1c5KQOUwqHBHWx8YoiDd2HMdGD8hiqWv2mX4RjGFL1QzqtHQIWoK+p/ampKLqLW
	X6KjyotYc0NCDLylqIf4rz/FOdd2kkbPCSyhnmbb+ZXrL0cZ0hSqp3yssKm0RRlSVmkQoknVMik
	m0hiuGYt+r3TwkGN6T6eztFRKQQFI1mLMLAKP0vt9ERoLXYMeSUSi/XlvgnOtVzidXuCpNbnDTA
	bouOAd1WXMAQzp5u2/r1N1iXfRTa9pZQtruV1G4kOg0HKJbB/8JgzB8MEgF6DeZ+apyd3U1ufv3
	qfy79SJeylnGSObLmZVWzD0KzjT07SyaboAqeYmiiat0rT4q6ElsJM5zIjGudsM9XuLI6h1Fs1v
	rHwnQB8fdPvegJWAzxOjQG7WMYdtMphmpx5/2Y70CR3zxIAq5mGx3jyv1q0tHFfia8cqN0FKNg
X-Received: by 2002:a05:7022:285:20b0:1a9:f97a:34d with SMTP id a92af1059eb24-1b5763bcdc0mr25337347c88.13.1796094675440;
        Mon, 30 Nov 2026 19:11:15 -0800 (PST)
X-Received: by 2002:a05:7022:285:20b0:1a9:f97a:34d with SMTP id a92af1059eb24-1b5763bcdc0mr25337318c88.13.1796094674706;
        Mon, 30 Nov 2026 19:11:14 -0800 (PST)
Received: from hu-himchau-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm81843223c88.8.2026.11.30.19.11.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:11:14 -0800 (PST)
Date: Tue, 1 Dec 2026 08:41:09 +0530
From: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
To: liutong <liutong@iscas.ac.cn>
Cc: opensbi@lists.infradead.org, hchauhan@ventanamicro.com,
        apatel@ventanamicro.com, npiggin@gmail.com, xypron.glpk@gmx.de
Subject: Re: [PATCH] lib: sbi: dbtr: validate trigger configuration before
 writing CSR
Message-ID: <aw46zcDMQvRJouZR@hu-himchau-blr.qualcomm.com>
References: <20261125030930.3743680-1-liutong@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261125030930.3743680-1-liutong@iscas.ac.cn>
X-Proofpoint-GUID: NVuI97ppMgNfoO0NvcUWL8eMsN0lSNtL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAxMSBTYWx0ZWRfX55NixvULBFM/
 JmMLK5LtpKDRRB/Htt9on9xwEqw50xK5i1JTGfbUqJE0e/YuY2tQ9CWqFzq56Z+pCVKFjwpbVNB
 3ISLi+Ffo7jTrs0mntyya3wuydoV0Ew=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0e3ad4 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=JfrnYn6hAAAA:8 a=pGLkceISAAAA:8 a=oE77J_OKoJruhAgkEqwA:9 a=CjuIK1q_8ugA:10
 a=Fk4IpSoW4aLDllm1B1p-:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAxMSBTYWx0ZWRfX6keR5yoSNGvE
 tnCk4sgLHHThG+5PplRZv9M4XXeFyhHCxlp26xaFlwWdnk46qmf2w12bjuub7RSBikmlk+xDWJg
 e0i/Xhjo7T1vfA+4Z0AGCU6I359qI85f63M3dKC0+UtwXu8/TWkq0e6i0wLLWxGDz/2hmnuCpAG
 nSpEFQFStSGskVuSnzCtm4pvzMLdTRMgnJcP0C5lKkrUCU4oJU9ksxASiKyTbG4+EHn/tP9E7FM
 5qWJF/PgCARq7OChdz2HY+xqG4hzJF3hXS9alE07KSjkUhrbbuR0hr2pIpqZwWpvxN/ZvWz45/4
 hd3yaS/u8rU4cb024meOBiLOFPwb9IMIoiG2jemcSOZVd8YpKxbaSEZ0KH1LrX+5/8tyWaWV9qm
 Hc7eYXQAATvIZ4QgddWcejYyhxfki998ls+6w+BmcEUVAqdrKSlo5ubsGTjz45AaJ8c2T9iWa+w
 C5iSi4La8fdPj+BPC4w==
X-Proofpoint-ORIG-GUID: NVuI97ppMgNfoO0NvcUWL8eMsN0lSNtL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010011
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_192605_957128_EE776694 
X-CRM114-Status: GOOD (  26.11  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Liutong,

On Wed, Nov 25, 2026 at 03:09:30AM +0000, liutong wrote:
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
>  lib/sbi/sbi_dbtr.c | 37 +++++++++++++++++++++++++++++++++----
>  1 file changed, 33 insertions(+), 4 deletions(-)
> 
> diff --git a/lib/sbi/sbi_dbtr.c b/lib/sbi/sbi_dbtr.c
> index 9b5d25617194..fa75ee356632 100644
> --- a/lib/sbi/sbi_dbtr.c
> +++ b/lib/sbi/sbi_dbtr.c
> @@ -460,17 +460,25 @@ static inline void update_bit(unsigned long new, int nr, volatile unsigned long
>  		__clear_bit(nr, addr);
>  }
>  
> -static void dbtr_trigger_enable(struct sbi_dbtr_trigger *trig)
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
> +	 * memory between validation pass and install pass, allowing an invalid
> +	 * configuration (with DMODE or M bit set) to reach CSR_TDATA1. Reject it here.
> +	 */
> +	if (!dbtr_trigger_valid(TDATA1_GET_TYPE(tdata1), tdata1))
> +		return SBI_ERR_INVALID_PARAM;
> +
>  	switch (TDATA1_GET_TYPE(tdata1)) {
>  	case RISCV_DBTR_TRIG_MCONTROL:
>  		update_bit(state & RV_DBTR_BIT_MASK(TS, U),
> @@ -516,6 +524,8 @@ static void dbtr_trigger_enable(struct sbi_dbtr_trigger *trig)
>  	tdata_write_safe(CSR_TDATA2, trig->tdata2);
>  	tdata_write_safe(CSR_TDATA3, trig->tdata3);
>  	csr_write(CSR_TDATA1, trig->tdata1);
> +
> +	return SBI_SUCCESS;
>  }
>  
>  static void dbtr_trigger_disable(struct sbi_dbtr_trigger *trig)
> @@ -785,6 +795,7 @@ int sbi_dbtr_install_trig(unsigned long smode,
>  	for_each_trig_entry(shmem_base, trig_count, typeof(*entry), entry) {
>  		recv = (struct sbi_dbtr_data_msg *)(&entry->data);
>  		xmit = (struct sbi_dbtr_id_msg *)(&entry->id);
> +		int ret;
>  
>  		/*
>  		 * The dry-run above matched every requested configuration
> @@ -796,7 +807,13 @@ int sbi_dbtr_install_trig(unsigned long smode,
>  					 lle_to_cpu(recv->tdata3));
>  
>  		dbtr_trigger_setup(trig,  recv);
> -		dbtr_trigger_enable(trig);
> +		ret = dbtr_trigger_enable(trig);
> +		if (ret != SBI_SUCCESS) {
> +			*out = _idx;
> +			sbi_hart_protection_temp_unmap_range((unsigned long)shmem_base,
> +							     trig_count * sizeof(*entry));
> +			return ret;
> +		}
>  		xmit->idx = cpu_to_lle(trig->index);
>  
>  	}
> @@ -847,7 +864,9 @@ int sbi_dbtr_enable_trig(unsigned long trig_idx_base,
>  	for_each_set_bit_from(idx, &trig_mask, hs->total_trigs) {
>  		trig = INDEX_TO_TRIGGER(idx);
>  		sbi_dprintf("%s: enable trigger %lu\n", __func__, idx);
> -		dbtr_trigger_enable(trig);
> +		int ret = dbtr_trigger_enable(trig);
> +		if (ret != SBI_SUCCESS)
> +			return ret;
>  	}
>  
>  	return SBI_SUCCESS;
> @@ -921,8 +940,18 @@ int sbi_dbtr_update_trig(unsigned long smode,
>  					       lle_to_cpu(local.data.tdata3)))
>  			return SBI_ERR_NOT_SUPPORTED;
>  
> +<<<<<<< Updated upstream
>  		dbtr_trigger_setup(trig, &local.data);
>  		dbtr_trigger_enable(trig);
> +=======
> +		dbtr_trigger_setup(trig, &entry->data);
> +		sbi_hart_protection_temp_unmap_range((unsigned long)entry, sizeof(*entry));
> +		{
> +			int ret = dbtr_trigger_enable(trig);
> +			if (ret != SBI_SUCCESS)
> +				return ret;
> +		}
> +>>>>>>> Stashed changes
>  	}
>

You need to fix merge conflicts before sending the patch out.

Regards
Chauhan
  
>  	return SBI_SUCCESS;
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
