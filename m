Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B133C606A31A
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 14:18:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ov9GVoY1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Ehk3cg26
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HGkFaMcaCBOrD0NyznQJoDEW7muLsMPwB4rs51CH3G4=; b=Ov9GVoY1xE17ZcrSc6V8zXyC1V
	W8UXY64B1hSlubffVXisG0NWyZJEfCVO+KoVlt2+TGAxEuFrdaGb0aXdt0eC5h5bM7VtMbusLGTuM
	3tQjBbNI+NAp4eAXvV+LjdrSipN+IsU3DuhpPxlYbgdWY0E/5enACN620j55zk1j/13p5W13UQghV
	Ip1dnDwuk9bu3kKeCJoXgQ/YvS8bWsRHOJNpJNUHodw84PVsHaz38lxFjODTJYkVCVKzBlEdqCh9e
	/tj6opAcJ1PgYrAIFbvdUyTqzavm8ul/TLYH095xUS9WvfPwdHbighvA9ij4HGwj+pPFBX7rZzWKv
	ril851Zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNAm-0000000DcFr-0rJg;
	Wed, 23 Dec 2026 14:18:32 +0000
Received: from mail-dl1-x1233.google.com ([2607:f8b0:4864:20::1233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNAj-0000000DcDu-46Mu
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 14:18:31 +0000
Received: by mail-dl1-x1233.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so1273986c88.0
        for <opensbi@lists.infradead.org>; Wed, 23 Dec 2026 06:18:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798035509; x=1798640309; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s6INAjCp5EtJkQ3EOrE9zFAP/Bv9RLX6HPQLldHp1DU=;
        b=Ehk3cg26y7/a4xHx+SsHze/UCAErVw468cmNk+xY7YzfYw2nC/c2R6/PMsModLsIf5
         EjaTxQ09lUV2FN1ZpKEHt7RBQqBWsGlNRWmaK1+pM7M6r0dDzssPl4NcFPjQCMuzGqsU
         sIMG9xqDDMNQHdWWoBhzGNJgZlel4VFI/exBA9gy+88lQRZp65pzQX7JgTwjYL7ZwVSc
         k12Ah84hPHI61V7E6YSm2E7fCy/ih5k2CO0+0Z6Ae8ZzEeY4cF085BdKGcq0RU4PnSvP
         TTf+uS4uKrYvuG3hvoo0/0oIHe113Qi8RQr0dD7PG2zce2d3dj5EQ776/6ZexB292lYS
         XV/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035509; x=1798640309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s6INAjCp5EtJkQ3EOrE9zFAP/Bv9RLX6HPQLldHp1DU=;
        b=OpBJTLHpw6jDS1ufrfiuoGtf61i9KZQ6aV3xxpY5cur9feEHpwgWLiCaREgixfSynE
         39F00xDVVVr5yZ+ZlYXH+8tYXxcf9PN2gM0RY7MXs2Pkud7GHfeVkVwie9rQCrERrD6S
         CnQVIGrwpSFsHoTSuN6uBXEYKFhr56ag9wlXFGE5qOMtbNXNUy8IElGrqM0rZOdkTsID
         qbv1U6xo7d3N/pt+186CLpUTqNAa/9d4IUYCOlT1kFMFzyNkH+759D3+1KM+sjWikTa5
         gH2vP5qZrrqm5FgSxraF5GBaRcHoniYurrkvn9iglaqS61QslZoN6rs83VyQjaHzYybJ
         HQyg==
X-Gm-Message-State: AB4q+uE7Xg7BUfks8+rFtRhEsKbawO4z8foL8skkwPzP6U06aN8kmka4
	EI9f50O4Z0MyXqQf3pX0BibMPfp94jbVhRMY874A40ObHX8kVcdIQ/3/ULU7GlPCSXryR1JciIa
	+ZgRueQWfJ3suSYyGIIJxwki7vx/BCQ2zdooTajI/XiSYtTjh7lDGxr/uglVAA0mvYLL3hANll3
	5C1ELojDRX7EAvfTQSqdeLH3F8/kthOECibU1J5Gjs/KRbP6SoVK0991Q=
X-Gm-Gg: AZFdTZcoiSBmPCe85FLEBTKcA07Tx1BzsD06rIS666VGcWkW51/BOgKvlbhMjtqMvel
	ZX8m4u4QE8WxlDQAFZUW7/iB2ZEwU03akPCiRnXwX2Iq8mL5dA+5u1wkrIxbLH9gL+02B++gVGL
	Ct7lV1t5O3dPyg7d8KdpN4L4/VWuexeq/I/C+qlFTV80FIYT0sFwrErEJraDixdtDzAccBImGgm
	WiedO7Ec0m3qr8XhaHQVJtupntQ/iIRPTweak9Gx5ihzFwIpf5yW0pLlJrwpYiQiltoJGt2g1yz
	gtkipOKQMWElkvFcrvaGpQ/TI+hsovWU4Aj60gb1NGeRwkTPnAkGlUD6ph4zV70YjNi9zo/NrhF
	dRMc0gnjm1T+1UkdWEh8TIDOQLD1+Q8zLwUVCA+P3xnFZ+6PgjrMPmBWfbNJMBjotzFxBLN0ulS
	a9lUzrDZiLbM6EV48OsiTFGslQljCWbb02k3Gq2Cn8MTyAje4AOYrCCTMBYem+Cii6Zrj6VELru
	aeBZfcEFNhT3c4v37UK6xXaRUHPznSgjYqMYNgP74E25hSZ9IaLhzoBCXC3+ajIeQQ23IhndRk3
	2qzCBI1pFUoICwm+/piPptFjQBSUdFyIFvzhmSR+AXXbUzJB3vY3VLCnwh77dmGG9BtJKyRtlg=
	=
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61a with SMTP id 5a478bee46e88-38b180cde8fmr7476434eec.4.1798035508816;
        Wed, 23 Dec 2026 06:18:28 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a2ffc12sm46016240eec.7.2026.12.23.06.18.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:18:28 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 5/5] firmware: Fix test payload text output sections
Date: Wed, 23 Dec 2026 06:17:57 -0800
Message-ID: <20261223141823.2507421-6-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223141823.2507421-1-samuel.holland@sifive.com>
References: <20261223141823.2507421-1-samuel.holland@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_061830_216898_98C1218B 
X-CRM114-Status: UNSURE (   7.45  )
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The linker script for the test payload is missing a rule for .text.*, so
currently each function is placed in a separate output section by the
linker's heuristics:

  [ 1] .text             PROGBITS        0000000000000000 001000 0000d0 00  AX  0   0  8
  [ 2] .text.test_main   PROGBITS        00000000000000d0 0010d0 000074 00  AX  0   0  2
  [ 3] .text.sbi_strlen  PROGBITS        0000000000000144 001144 000026 00  AX  0   0  2

Add the missing rule so everything goes in .text in the linked binary.

Fixes: 0171cfcc7010 ("Makefile: enable --gc-sections")
Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 firmware/payloads/test.elf.ldS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/firmware/payloads/test.elf.ldS b/firmware/payloads/test.elf.ldS
index 152001d6..39945dd5 100644
--- a/firmware/payloads/test.elf.ldS
+++ b/firmware/payloads/test.elf.ldS
@@ -29,6 +29,7 @@ SECTIONS
 		PROVIDE(_text_start = .);
 		*(.entry)
 		*(.text)
+		*(.text.*)
 		. = ALIGN(8);
 		PROVIDE(_text_end = .);
 	}
-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
