Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B48F606A31A
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 05:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nCsElCqn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PQT8VSBu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=idoqdEf3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UqpEzfH+MvZajXtVLI+SbPrYrmrOu2kGp/vGTBUxWSY=; b=nCsElCqn2IZktiRC5rVUPj3F2F
	hrHLkI8ZnaSwHnnVAYTj1n7HHxQ2c954Gc9mHzpDCJREuFrIOgczmzj7L+pd5fYtuhVewV4rIW0B0
	mF4UFqw8NtMCe0z1nBNvagyvB5F/GCHCwky5wakN5fRQQ0Q6AlVZsU50wmpXUs2zWDoudapIv6LN7
	mD8URaHd1nSNE1nhvgvpkI/cDKPDK++3wrL/clxtQkinF3GiJSvmimTPlEUpyyfS+anFzP8vccZ1j
	xcp2D687gyecms++cpeB4hJuEW0u1xP/bmI7lWYyPGz3Fl3xl1xbClrUEbYrvvBjvfwyk4Bpk8Xnz
	Bw11O5PA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfskn-00000009nLS-1oWh;
	Tue, 22 Dec 2026 05:49:41 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfskk-00000009nL7-2nPf
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 05:49:40 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VENi1464918
	for <opensbi@lists.infradead.org>; Tue, 22 Dec 2026 05:49:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=PpzaJNxL5a6Bsum0NXVeQ50j
	5TsH1zY48rw1StqxkXw=; b=PQT8VSBul9Z0LYx3CJw0sQaPlCIbzeNk6maYkyln
	fa12QbS7U2P5XY99zF18p7SK+SmpXBn/KBIIN4uFAfaN/tlTTJKdE0MFze570v8S
	F1O+hwynSiFQ2r7kx4KSIlQc/XcN/mAY6ltvuItAzKImqeOAF41GJJUfEUrM7ftZ
	sIboATnZU1nrdG4NUjAjoXO6iph4u0Z0wyMNxIu2zG4qqpriQ3wB/YY5Ltco5Wjf
	gvInm4syNPLTClbx/Z7kc3F1ZxijzcfKgbspEbBU8F8tY92r/Hb7gKc8/r8IzMhN
	4Ri+IilbPg95enzoQMJ4tUdMlSyQYWuN6chBm1f8F43w+w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq64s2x6u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <opensbi@lists.infradead.org>; Tue, 22 Dec 2026 05:49:37 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38abcd4209eso754329eec.0
        for <opensbi@lists.infradead.org>; Mon, 21 Dec 2026 21:49:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797918577; x=1798523377; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PpzaJNxL5a6Bsum0NXVeQ50j5TsH1zY48rw1StqxkXw=;
        b=idoqdEf3BPEzmt8oAXTPE9IWqJGGbcE4cZMm7eDs8HL3LRfIhLUkIQRk1QOWbsh6r4
         xCxomy/Ir0rN8m+trhAKARrlKRRC91Sd4MJ82v0Z1NARywZrKUBzspeXTL1/EvqmgcUz
         +JwzPQKCosta10CYsN4Mg5d9whd/q/vkbq8TGq6wwuWrUOo3o2UlM6i4NYgijZJuTSFj
         XycO/gkIJDWoq4PA14dcKcV+pfDCNyQrkmU9FwAOOjQ7wOH17aRa6scGDwpLq4Krjnwr
         CZAwqett9uHRpdIL1emLQVmUaQNPZTKeCSm0dAbFnLX/5dWdRnmrlHAiQruyigROwb8v
         eSBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797918577; x=1798523377;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PpzaJNxL5a6Bsum0NXVeQ50j5TsH1zY48rw1StqxkXw=;
        b=ivpPQEeJE090usVBb1GVn/mNEW/z96GT30dEbtL1ZZRFLFw5UGoi135/kbtpiYyN5m
         a2awnUxVPCYOOUJXJl7bsvxfulSs/YP9bJY4HwtHTy6KB2+h0EDErFX52oMsPbaXZpJF
         fcS1ZZ4/viyQAuuqVgNlxHHgvFo5mWvoVse7fTvQMbnUSvhkBoblaT/IiCySz2XZlTk4
         sZTsmrkMhyqaSa7ySbOanZ+Na13RxYSVTGXEfZtwV22MFx0M6pyjYTuGxzG5fLpTNoa+
         cLwaAmluphnjp//Ug0lyomTJ3Ka6tV6YDtu9WWF1l0dYn5/3k+s6tulCftdXA7k8hu/h
         E8vw==
X-Gm-Message-State: AB4q+uEBvrO7r3bezHJlMe9cqkvVcbBz+NKVNLAcIv4ue7MSL7ZEJT7S
	lbag6DHCWNFfTK68w6J+5+KHaf83iuQHdlXfrw5hiZqulqke5gTGWBUpi1U7l9S+SwzRP3YhfjI
	sJdzmFNXlUhR/Z/TRGc6AUUu6iRWNW/Ipp5fIz4jzGcHl3AhE1cXIhpZXwDODrb9bvg==
X-Gm-Gg: AZFdTZedvkDqE2KwVH426cSZxwYAXii5HGV4K5yPcO7MJ/UW5e9++IoO7Y7NVzhJZww
	0KJ0yRxcuS6PT9evI4Q781HSpxY++Zud03/hSn0I5RHeyAoslvthbZrDoLZNiqZc9P83IA9410r
	W3SCgLXvEjeiN0w6PA/JUTGVYg7pyJZXMjDUG6puU/55b2+8lSCL9lQyvm9QSd56S9q2tZ1dey1
	OLl83A5ilU0PdRIKMlo9nM6mG8cSswIDWLBq1W6rYCbjdOm4nSQQXFAEEiL9YNwmCVw4j1I4i7N
	XZo7twkeMf0YoEmIKFxHaod85cNKsNLCI5uhy0muc9FMkoj+DCK4pFe3QQuye9/ib5nNsrxKC+4
	gc+evrKQqWHZwBGnKcupALzXA6+HWERSGYFI7Rem9BMWCBEDnQqOaiJ/Ys+BSNXDkIOOYq4EiMm
	RA+KsCy4gNBYB4U64CCVGO5USnjNgkvd4PWqWBqVPmYlJEl6N5zuviKyEAiJru7Pdol9xOJW5JX
	EQcEsz8shc=
X-Received: by 2002:a05:7300:b58a:b0:38a:24a7:4340 with SMTP id 5a478bee46e88-38b2794c2e7mr1344403eec.28.1797918577080;
        Mon, 21 Dec 2026 21:49:37 -0800 (PST)
X-Received: by 2002:a05:7300:b58a:b0:38a:24a7:4340 with SMTP id 5a478bee46e88-38b2794c2e7mr1344374eec.28.1797918576521;
        Mon, 21 Dec 2026 21:49:36 -0800 (PST)
Received: from hu-himchau-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c46ccsm29829372eec.28.2026.12.21.21.49.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 21:49:36 -0800 (PST)
Date: Tue, 22 Dec 2026 11:19:31 +0530
From: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
To: "David E. Garcia Porras" <david.garcia@aheadcomputing.com>
Cc: opensbi@lists.infradead.org, anup@brainfault.org,
        ramiro.rubio@aheadcomputing.com
Subject: Re: [PATCH] lib: sbi_tlb: Process pending requests on hart warm start
Message-ID: <ayoPa-WdcMpAFIp5@hu-himchau-blr.qualcomm.com>
References: <20261222005655.1710093-1-david.garcia@aheadcomputing.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261222005655.1710093-1-david.garcia@aheadcomputing.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNiBTYWx0ZWRfX24nzy1EbRrCo
 /Ni6Nv/GPx5Hy8OF1PlvVZZsbbF0C0+STjvkmXQqXZCsFrPGz9PkqL8AJnVBgjH/vEXoLaZC8Tk
 P2e1EQReKA0IksY0fMjqX3Et/RGxqewAH2VsXitsILZgYg61dYC0xGaUqojBTT9R5bfgS4KZfXn
 Ho9gLIKmLZlHdiXC2AKUJDCMbLfZV5I3yHgP2Mj+4Uq/wRjFVOhXcdTJdvzlxHV5Gtnl02JmrXz
 V5F6T6LsUlU1My/dvuKC1SxHp5xbRAzU/H2KXQjDqWctJ8h8wWXaJLScw1CXcyAkspU9dKNtN53
 iol82vEFH7YelnB6vhA3hPn1tVpERqQKu6DX7DvvJaH/vweu902vtvdYEekeyrChVj6r2AHteiD
 pR2vBbqTD3iIiurnh/m9l7v/HTfxxxg5n/k8AhlgjzXSES5yrBDRueUbzEfACky0fg92zRVwrP5
 mCDcJR7sDfLJS/HKwqQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNiBTYWx0ZWRfX8HlKGCX+WzF3
 rz2Tq+guzMApV/NEgHaetqCNLljK6X5e4oC8Hsd3HnXNUaJTav4MTvLq2yxKEDWBlfnRHbNZWYZ
 XUinJfu5ruGzPQyUdHAMkjPTREpVvkU=
X-Proofpoint-ORIG-GUID: -Bq7qPEWQHZtK6HmWIgOU-rFqcmih8Dr
X-Proofpoint-GUID: -Bq7qPEWQHZtK6HmWIgOU-rFqcmih8Dr
X-Authority-Analysis: v=2.4 cv=Yb8odARf c=1 sm=1 tr=0 ts=6b2a0f71 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=JfrnYn6hAAAA:8 a=mlbbMAg2AAAA:8 a=b2NmHKHbKaiBIjP0CyYA:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=1CNFftbPRP8L7MoqJWF3:22 a=MVgJjSScqoDYXLft4fpg:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 clxscore=1015 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220016
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_214938_734316_FAD86F07 
X-CRM114-Status: GOOD (  30.27  )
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

On Mon, Dec 21, 2026 at 05:56:55PM -0700, David E. Garcia Porras wrote:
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
> 
> Tested on QEMU virt with 4 harts: two harts send remote_fence_i in a
> loop while a third hart is repeatedly stopped and restarted.
> 
> Fixes: b677a9b8d641 ("lib: Implement hart hotplug")
> Signed-off-by: Ramiro Rubio <ramiro.rubio@aheadcomputing.com>
> Signed-off-by: David E. Garcia Porras <david.garcia@aheadcomputing.com>
> ---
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

Hi Ramiro/David,

This call drains the request but leaves the TLB event bit set. This bit is used by senders to see
if IPI needs to be sent. If this bit is not clear CPU may never send IPI assuming it was sent before
and wait for it forever.

You should clear the TLB event bit also along with drainging the queue.

regards
Himanshu

> -- 
> 2.43.0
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
