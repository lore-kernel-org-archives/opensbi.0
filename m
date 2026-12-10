Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BACAD606A31D
	for <opensbi@archiver.kernel.org>; Thu, 10 Dec 2026 17:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tZhDY+ak;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kmU/xO1l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F70HO6w5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QfzlzyiZiFHIqDleEcgQ7OfRiw6YP05e41mMwofTGB8=; b=tZhDY+akBqenEkVWZoWbqwGOdr
	PIoLJl5FU+vZTa73ncougwTBncUBivywT+wYeAkU1T0L519wQAm1X3vkD0iWoD4XxWI1zCAtKwtk0
	LDKJONFJD9G2jJaXbFMEcTat8s3KUUV0M26pylON5F+sjfcWweIUHTwEZQj4+88PqzgVUD9ckh4j1
	PgYomH67Tj6uWaZ8tHftPLTFHywaMyoLF8Vm+YDRPagG3U6K8LqQWUmikSAjqLnGyMZimMIZy4YfF
	l0NjFrk5wqym99MCYdnH05GPLPxVmEgMq3Bp6aRrUKjMZRYKEiy3ye8iNOXeOum6DqYP0omsNCk5R
	/QvukvBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiOa-0000000GCAj-3Ayy;
	Thu, 10 Dec 2026 17:57:32 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiOY-0000000GC9p-0Znd
	for opensbi@lists.infradead.org;
	Thu, 10 Dec 2026 17:57:31 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACxpSk3900625
	for <opensbi@lists.infradead.org>; Thu, 10 Dec 2026 17:57:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=G7HQBkgY/fE
	kjfYFD7rKCQ0EEJj9mgUJ9XCJebl1ZBE=; b=kmU/xO1lXoYk0SA6aMNBlu0T6Ql
	p67eNTvHqY0e80EhLdIBgHaAUN7x4rWoG/4cE/P0ivaA9XYUCTfK5hNU+jDpGDmj
	oySTZyN5jZH8K2KwaGVrlc//dhQHSRYynl4pmEwwKgTUwzfDUp2geA5EBn+f+cT4
	tBJ8nPgOHWqCQqXtLuJxSsmPFYxHv7gxmmKPTt6Jt8ZHYpmcm1ETo/ZZNd/daM2C
	pJv9v2fcZC8um2VEwcUpEAtnqAI5XtVV/2ac7CppvtVter33FcTGfDVGUWvczKd7
	dddgtH1xlyLBJDFKXerwATlwaK6UsjlZ52y1XrGufQWNMrVyuLDUIK0ABZw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjjtt5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <opensbi@lists.infradead.org>; Thu, 10 Dec 2026 17:57:28 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso4062016eec.1
        for <opensbi@lists.infradead.org>; Thu, 10 Dec 2026 09:57:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925448; x=1797530248; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G7HQBkgY/fEkjfYFD7rKCQ0EEJj9mgUJ9XCJebl1ZBE=;
        b=F70HO6w5N6+9Y18/Bh7lcPaxALY2xxzzc0MOVe5BPnkXaqFFmOv/CbtZOLXEVA08Zi
         KifdgW5dLpCPz+4bV1E/M0R2y7Adx1ATAFQusJfkMfCo1VwXU9QbVBNfAdORWleRBis5
         iv3LQMr4VUeUpBILgRlxyb5GhQDIIPtkrng5FI+RsJiN8oWLKg+yBuV+IifhA9z0TL2v
         e/lqJ28Yms1TLxub1I/mvGjzRkOLZOnyQ6Cwq25AOLKMaPekfOrbqFGvPj1mXWB/nzyv
         a7iPJIEsNEwnNaDKUBU1E7ioKawGKm3Dn8uNGxyqAx8jELpK/j5IA3psBkQnqSIZN3UQ
         Z3pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925448; x=1797530248;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G7HQBkgY/fEkjfYFD7rKCQ0EEJj9mgUJ9XCJebl1ZBE=;
        b=ofBh9nYpacTXL/xi7+XHb0DlFq9RFN2xoIRwr/ZZK+vpqlzgSNqfZWxZyHApN61owo
         16LmtY8erV0xgAPIMcrWT96ug8QyyXDtmwZQcT3rHfB1HhuY58TMDMc3KpE1/2ReTZst
         4NsLQ8m92qa1Qkqe60gPM59usSZP3sZHxlrwW0YUvojieCWElM7giTtyL0p0/C982HcW
         0MOHlElQOTZ4DFEYa5ZN//IzLx7IJ7JMXh+mbeXOE3eP0Mrybk9g21T9UTyFsoo/kxio
         WB8pWTsL5/AxapUmdyb8jlUqOKYKo07lMZtClMUODYJn5pXmQm9aSGTPbNIjQPoEJB0I
         eyCQ==
X-Gm-Message-State: APuU4Z+PRr6Yt7N6Jbdob9BFXMuHdPJ71m4yZ1Z3JFDmZiifXBFhpgLF
	1/IHiJhd4hKWduNrhNmswLuYTfxMF9/eU0ayiMcgiBwaqYW5c/4uZfgiY6Ae+TYCdS8AHEB42GL
	jXNjbTFhLHvBljgVbvHqWtH0xYn0MioDXmyYcGtXMpZ4fF5N4NEOMv/NviKwqytxUMQ==
X-Gm-Gg: AZFdTZd8Lt72TrH8bLuB+oVW7eKDkepDBPye1qhsH5GqZhNiYepynG3mmu7fqq6nsh6
	PB4nQGPZFepxWknd25qGkzah2km3xA+22/G8aZ6axrn/I5QeLiqqoBABk0boXKmhlP7FYhd8oCk
	wgBETBtzKyPKwhQYm0BPx7FXhomNm1WnOZO62zWXY3l7WX2peyHD5SuKU5/2aRVwafD/VENzx6i
	F1H4dNfONoW4uRiZKQhXxLlUJ+cMRkKucKUhmiUswtXZ+zZr0hupeVOots6vsGTKoGD9Y0AwOuL
	aRpSvCbAPOH08hGTAMYewxPkicpjSsAzq68oZ9ACIYf11Lb9oiJviVC37ppN+TAr5mNs0U89RmU
	w2elCd9VxHdoafRDh1wBo2kFNsBd9SyEYpPoyNCtPis66NFkOXGipQgHx326CnWNH40MMZtSPEr
	VAlqFQuRiE2hODU9zddkxIHr4HFIO7m4xVcBEtGzl6Lr7vV5RyvPA6XH2KVZyc
X-Received: by 2002:a05:701a:c9e0:20b0:1b5:a8b5:34f with SMTP id a92af1059eb24-1b614dcc041mr295508c88.15.1796925447631;
        Thu, 10 Dec 2026 09:57:27 -0800 (PST)
X-Received: by 2002:a05:701a:c9e0:20b0:1b5:a8b5:34f with SMTP id a92af1059eb24-1b614dcc041mr295479c88.15.1796925447012;
        Thu, 10 Dec 2026 09:57:27 -0800 (PST)
Received: from hu-prajn-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61570253csm101588c88.7.2026.12.10.09.57.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:57:26 -0800 (PST)
From: Prajwal N <prajwal.n@oss.qualcomm.com>
To: anup@brainfault.org
Cc: opensbi@lists.infradead.org, prajwal.n.oss@gmail.com,
        anup.patel@oss.qualcomm.com, Prajwal N <prajwal.n@oss.qualcomm.com>
Subject: [PATCH v2 1/4] lib: sbi: Add timer tick to time conversion helper
Date: Thu, 10 Dec 2026 23:27:10 +0530
Message-ID: <20261210175713.2777590-2-prajwal.n@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210175713.2777590-1-prajwal.n@oss.qualcomm.com>
References: <20261210175713.2777590-1-prajwal.n@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-GUID: XuvBll81yrPz2YvHlZ9-GvNOKqZyDBE7
X-Proofpoint-ORIG-GUID: XuvBll81yrPz2YvHlZ9-GvNOKqZyDBE7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX9OKIIFuS9zS0
 i7la3MPJ2O386j5PFWvfbMqHd3d+MH1F/B8uEtL9V5OX3lxOvHt16QvND7y11pCai1TcEujG8gS
 ql79Aeo6rF3sJyoGxSEvaXKrA3R/gME=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX88r2eTp3+IeL
 RcJZ6e0Tyvl49G9tfvYxmqdgOaPDGg//MUXM7xzG1RN57Wq0WY3RHorjfdb81cpmv42IejFrAqJ
 EVu4MeszbzKxEG/jBImkSYcinCwHsXSd7wrEhNoCkQRNUWm1gGHAdvj9B9N6sZT3uq58s89Q6/2
 tfpwNhXk1LV2Ku+eQJ/OQZPYKPv9dAM+o63uzAhGhhFtkvXEr8PDF5oIpTJSBPMR03B8wYCiJtH
 Xt2/hjeipqIvvGGfLVgIhUGIaeFXi3vosUjqk8+J1VlRNOLrDQlAP2jwkrxgou9qwTGh+HHQZR3
 7kPHJ2ZR7g//sMjs9DlP1RSB2vC3/1P++dR07dDe8ttN0oco58Iq1VW56iOBDhY7UlNa8d0uppm
 ZGrhqGZugR6EoA3OyFakKH9DnYGIqdI30fFIgNtRKEiKAl4+YWLzl9o+FQRGGaPlSBgAUY1Z9FF
 //vUaWm8iPMNtNZJU3g==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1ae808 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=Ndiehmx6BMdluV5mVIwA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_095730_286754_26565B41 
X-CRM114-Status: GOOD (  12.42  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add helper function to convert timer tick delta to a specified time
unit using the corresponding unit frequency.
Add a wrapper to convert the timer ticks to microsecond.

The generic helper allows the SBI watchdog and other timer users to
share the same conversion logic and can be extended to support
additional time units.

Signed-off-by: Prajwal N <prajwal.n@oss.qualcomm.com>
---
 include/sbi/sbi_timer.h | 12 ++++++++++++
 lib/sbi/sbi_timer.c     |  5 +++++
 2 files changed, 17 insertions(+)

diff --git a/include/sbi/sbi_timer.h b/include/sbi/sbi_timer.h
index 17d6c1dc..3e1243b2 100644
--- a/include/sbi/sbi_timer.h
+++ b/include/sbi/sbi_timer.h
@@ -12,6 +12,9 @@
 
 #include <sbi/sbi_list.h>
 
+/** Macro for seconds to microseconds conversion */
+#define SEC_TO_MICROSEC		1000000ULL
+
 /** Timer event re-start details */
 struct sbi_timer_event_restart {
 	/** Flag indicating whether event re-start is required */
@@ -88,6 +91,15 @@ struct sbi_timer_device {
 
 struct sbi_scratch;
 
+/** Compute timer value in given unit sec from timer tick delta */
+u64 sbi_timer_convert_ticks(ulong from_ticks, u64 unit_freq);
+
+/** Compute microseconds from timer tick delta */
+static inline u64 sbi_timer_ticks_to_usec(ulong ticks)
+{
+	return sbi_timer_convert_ticks(ticks, SEC_TO_MICROSEC);
+}
+
 /** Compute timer value delta based on arbitary units */
 u64 sbi_timer_compute_delta(ulong units, u64 unit_freq);
 
diff --git a/lib/sbi/sbi_timer.c b/lib/sbi/sbi_timer.c
index 8b0fe02a..c760a8ef 100644
--- a/lib/sbi/sbi_timer.c
+++ b/lib/sbi/sbi_timer.c
@@ -58,6 +58,11 @@ static void nop_delay_fn(void *opaque)
 	cpu_relax();
 }
 
+u64 sbi_timer_convert_ticks(ulong from_ticks, u64 unit_freq)
+{
+	return (from_ticks * unit_freq) / ((u64)timer_dev->timer_freq);
+}
+
 u64 sbi_timer_compute_delta(ulong units, u64 unit_freq)
 {
 	u64 delta;
-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
