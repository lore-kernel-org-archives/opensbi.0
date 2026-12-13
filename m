Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F037606A31D
	for <opensbi@archiver.kernel.org>; Sun, 13 Dec 2026 11:37:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vWrC0JkP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=J5ShxGpS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A/X8Pt8X;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FGhi3gbb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jJ+C1sH4118GFWQIIWBGl1JC9vxa0JQmH9CHFx7E4tA=; b=vWrC0JkPtcyh1vzRQllJ1D51It
	6Q90ppJrLR6rq5bkPaxc5GxSWY9Ri1x/nmeJXN/T8atCVzVXZXaKC2iltMBQqaqZmknsJ5nCwrsYY
	18pwTjR3Rn9WIwLfgW4iDGAxfgeAwqAkFPd3RXwwkjV+sORa1K6Org/0E248hBZLN6F+xNLS/1/ab
	hTauq7FQAu8QfoJG3h5L+QnQ3SXsPpgZFx13jSKfRPTiPUzOzfP+zmlJmm5co0LXCEkv7rpD1NX4/
	7c3ClQ9RvGHgwYHYX16ewKW6DvWTft1NDuHt36PZvpkx1vZY1AO3Jqw7i7OFGrwSBEw4lHFGBXk1t
	PSINLiuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcht4-00000004lQu-3tp2;
	Sun, 13 Dec 2026 11:37:06 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcht1-00000004lOt-3hJI
	for opensbi@bombadil.infradead.org;
	Sun, 13 Dec 2026 11:37:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=6E8vTGPVoM0/KMmahD4f+ORRfEpavHHsO5veJ5u3fH0=; b=J5ShxGpSk4oHH69XZUJG5uhQpa
	jE7/b1Hy0c0kb+sJqFsaGBsmfxzEa1vk+x3W7hI9j4+/MlHR18Ybf2GbXbKW3gMvOsUrhqOweV6xR
	Dj2d94158nVdmfs23RX7zdiy9DwJIt+o9xpQzdZG92PCecerola/gNCrEAZ5vPUI2TTLdUp5wvxra
	t4+AaZ+UyhzBH2eVQ/uYOKThKlse7tVpFO4zunmFPBbNpk+IdeFro5IYEx+HxYgTFm0SuuANlcRuG
	QSquOuI/d6QQR3in07WBqjQQhrK+TP92iJtGhcNIzSta8QOGclXGkbuS4+zR8fCLwJZSA5O4im1Jk
	4Q1PMx2w==;
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchsu-00000003tQM-29mE
	for opensbi@lists.infradead.org;
	Sun, 13 Dec 2026 11:37:02 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaQ0O069163
	for <opensbi@lists.infradead.org>; Sun, 13 Dec 2026 11:36:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=6E8vTGPVoM0
	/KMmahD4f+ORRfEpavHHsO5veJ5u3fH0=; b=A/X8Pt8X7KG9ZrvrC7FcOEBTyxl
	AUoZT6gSQGJB1Qe6931hKnCvaTDwhJHm2hLGR/mDDapUZAkpSY65+wNDCjBavNf9
	mR7Lhhn2XumLLf7o94uZRluTbwDPmF0Iop8Uj31Y+4RwSlJErgH4xthtnxg+xlf7
	G8H3L870MO15p9YR4+muEWSuoyOv7cVLshtGTkZOnd153Di00LNBWYEprDN8Ahtv
	lSJzlGtovAFLePQTQqf6rcFeBqBF5arqxfnIMuw9OUTLVbJz7Ab6l/TdDN3IHhL9
	q2larEfU6V5M4QMyctew/a0DkQrOAmccGmNuRETqcLOq3k30hOdk2ZToTTg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhktjbc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <opensbi@lists.infradead.org>; Sun, 13 Dec 2026 11:36:52 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b6202bd4a2so3612177c88.0
        for <opensbi@lists.infradead.org>; Sun, 13 Dec 2026 03:36:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797161811; x=1797766611; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6E8vTGPVoM0/KMmahD4f+ORRfEpavHHsO5veJ5u3fH0=;
        b=FGhi3gbbl0JSy5JB3T5Ki6Q7ZI3dk0T0IBWojpAPqmB0PSvFqEw7vgPGxWRXuJyE1d
         BW9M8Gfv20LIHr10AU/RkErG9dmG7w5Tj1tl484+fw1+gXJr+BSi+YhgfH7gKar8JcRU
         8kJ0giJ5l1x3LiGC7I7eBhT1Bh6S9KtZlxpIh8yod9Fj5AXh0dVxQirmoSGEic2FQtbF
         08dlyPbYTNM06twkjGmHn5CApHZdNXZblL97pSxqTXh/UghES/jxoHT/U3Q7UScFIU3T
         AYih89cVT0riQZO73vRJ1FihY6pnOm/0pj2Hv0yMwA4POWqNQP5vtkryzvKVvGGyQTj1
         J4Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161811; x=1797766611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6E8vTGPVoM0/KMmahD4f+ORRfEpavHHsO5veJ5u3fH0=;
        b=lMBEd4jwbXJPnzadz5CJBOGAiyo1csf6pUm3lssWiyfbuh5yy9E19ZWr9M6Wju71Bw
         PU8mXCl0kXlnnvtN6qphx6HobmhvcAD1zwlgFzUz8RHWZgrSO3xPu7VimPoJdKPdKpNP
         xNHeU1/LsWEZXJhsOZSkg+rT3vIzxSwNgNJwzI6MyjQSipC57VY1/FJuYhD4lgsN8xqL
         T/BH1TajVQwPFuppzpEo2Hy5jjDy1iOKGRdhMD+5KfKOMjjTJzpIxch83g2jNK0VC7eb
         I0SXZAV7ogCdNcUYr5obxmyeK//wExYQ9P4G4oblkIa4y6uJcMa6JOWVVeMRKgxdkOxf
         72/Q==
X-Gm-Message-State: APuU4Z/ZXX58jZ58Poq5eCXnXPdhABN5Y9upAexAwlPhr/Z0OwDj1+9o
	36/COkd0sa88R8ahD8CFObS+h9aXpvhN4fYRTQOUh9483IrAWJEoK1kN1wgh5O2UjJX2ZAUqM/Z
	T1ZBtOa7rmd+6DB58bIpo6HsXHvFwjc44RkY0L39pLumFolcO7E/NAfVDzLGhEK/hDURGXe0UwQ
	==
X-Gm-Gg: AZFdTZcxgKaAoi4eUEI2/AW+k+oMbFr0NAsZ5+iwSq0uIN9c2OlLbMsa79GGC39WClM
	YFPAj6bfe5wlzkcwlouUqvlPYiSC6PATI0tqGaj1r3No3e8jDdWk+0eNszBzLVSnE69CDjznFDA
	j4bacRFCSyo0p/qgVVcRwFTqkVa11bT+LfP7+wXey6eeWixYZ868qlX/aj/W5EQ6wpAjQlUA15R
	o9dEt4c7m/+nbmPqOsBdHTX2OdArwDWsz8YMTQLxSlrNiQCAhcqKvMds8MIwK6as4cbHy2oiUXP
	KYfnBmOQaIDJepA4VSN4xF+2kk1QXOszv9bu0e6CLKyLmb/Yj0EIycIu/dgM2s6+kE44VyfzARR
	TYrIV9mnrEqHQa8kei6W2W3Tv0PETTzyqsLtcYw5eEXvkZv4LurVCdOhKHgCpAjm8JfEMx0Y7ie
	U3RrUlb3szCDLRWbcP6i3eLZBf7sn7rAux/QXnQ5v9jx6aFld6EJyxjKzqzotwRDP+9oR0
X-Received: by 2002:a05:701a:cc41:20b0:1b2:6d5b:36bc with SMTP id a92af1059eb24-1b621bc9c5fmr3022983c88.23.1797161811451;
        Sun, 13 Dec 2026 03:36:51 -0800 (PST)
X-Received: by 2002:a05:701a:cc41:20b0:1b2:6d5b:36bc with SMTP id a92af1059eb24-1b621bc9c5fmr3022970c88.23.1797161810883;
        Sun, 13 Dec 2026 03:36:50 -0800 (PST)
Received: from hu-rahupath-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm14070864c88.15.2026.12.13.03.36.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:36:50 -0800 (PST)
From: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
To: opensbi@lists.infradead.org
Cc: rahul.pathak@oss.qualcomm.com, rahul@summations.net
Subject: [PATCH 2/3] lib: sbi: evaluate fault_only_first once in vector load emulator
Date: Sun, 13 Dec 2026 17:06:39 +0530
Message-ID: <20261213113640.828894-2-rahul.pathak@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213113640.828894-1-rahul.pathak@oss.qualcomm.com>
References: <20261213113640.828894-1-rahul.pathak@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA0NSBTYWx0ZWRfX2NmlN3UrvV9j
 cyUT7lIMbQeL23EmCb03HrOwM3jJdodFLqqv+IpukQ6CHvet2nTDSYqMsnwq/ogsy0XeoMZBzSH
 KeMTN1O+oGt96Na8Ih03e3OS+uBBV+8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA0NSBTYWx0ZWRfX82uIQxQvmilm
 KtiuvZuBmGIgW2l/novWQQHpLWuBi9wpCPNeWxoa2eehWYYAoxsDz1en1vm6hhNRVTRabx/yjQZ
 9eugC9P7kqG/r+sO2Ew34ll+0VoDdb+Gm7l8gz6+nOKQWYp6zT0OXl+4HbE2/I2Y+mMeGyPKiA2
 L9HUhPlBUUn6H+WwGH3gebvqfh+JR+TM9kaQbatJT6S2YVBjzYy2qr+FAC2TiehAbh8LKbnTsMg
 EyH6AXDuonlSSwJHZeoW+jviF7lgm0a6fTbh9m86MxJcb4OR37KUzcvuXeUC3HgunkvJ+coVCeL
 380AVJRQrIyucS6Vh68Mxb7Y+q2piWSM4jZPM3XIKglKvfuWBmXlM5Z/+8BvIcqPbTD1lgiz8s3
 rBJ37gL/XaUuzwxlaeWJ9g/Twn8gmetSSHhtRkIQX2GnmYdqPEVmj6StF8TZ6ehdgzoUs+xhtrD
 crl+ABXHlzAfAo6lvrg==
X-Proofpoint-GUID: twCUaTm3jjud07JemDdHlWkm6tro1_7W
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1e8354 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=fOmH_3nM0TPMt1Af74kA:9 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: twCUaTm3jjud07JemDdHlWkm6tro1_7W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_113659_062412_0B94D3FE 
X-CRM114-Status: GOOD (  14.67  )
X-Spam-Score: -0.9 (/)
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

The sbi_misaligned_v_ld_emulator calls
IS_FAULT_ONLY_FIRST_LOAD(insn) for the fault instruction
which is always the rvalue and never mofified by the function.
This function when built with LLVM=1 and -Og causes stack frame
to exceed the limit of 1024.

error: stack frame size (1136) exceeds limit (1024) in
      'sbi_misaligned_v_ld_emulator' [-Werror,-Wframe-larger-than]
int sbi_misaligned_v_ld_emulator(ulong insn, struct sbi_trap_context *tcntx)

Evaluate this macro once to reduce the stack frame size.

Signed-off-by: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
---
 lib/sbi/sbi_trap_v_ldst.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/sbi/sbi_trap_v_ldst.c b/lib/sbi/sbi_trap_v_ldst.c
index 9f1c312a..c0e72803 100644
--- a/lib/sbi/sbi_trap_v_ldst.c
+++ b/lib/sbi/sbi_trap_v_ldst.c
@@ -185,8 +185,9 @@ int sbi_misaligned_v_ld_emulator(ulong insn, struct sbi_trap_context *tcntx)
 	ulong nf = GET_NF(insn);
 	ulong vemul = GET_VEMUL(vlmul, view, vsew);
 	ulong emul = GET_EMUL(vemul);
+	bool is_fault_firstload = IS_FAULT_ONLY_FIRST_LOAD(insn);
 
-	if (IS_UNIT_STRIDE_LOAD(insn) || IS_FAULT_ONLY_FIRST_LOAD(insn)) {
+	if (IS_UNIT_STRIDE_LOAD(insn) || is_fault_firstload) {
 		stride = nf * len;
 	} else if (IS_WHOLE_REG_LOAD(insn)) {
 		vl = (nf * vlenb) >> view;
@@ -241,7 +242,7 @@ int sbi_misaligned_v_ld_emulator(ulong insn, struct sbi_trap_context *tcntx)
 			if (!uptrap.cause)
 				continue;
 
-			if (IS_FAULT_ONLY_FIRST_LOAD(insn) && vstart != 0) {
+			if (is_fault_firstload && vstart != 0) {
 				vl = vstart;
 				goto done;
 			}
-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
