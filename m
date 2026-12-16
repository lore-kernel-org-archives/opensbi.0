Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8186E606A31D
	for <opensbi@archiver.kernel.org>; Wed, 16 Dec 2026 14:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FXPAQ/TH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=o5nf87oI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ebJIJ7bG9aTJ7VepSpxnuaSn8cAaPCRc+cDtIxMEBrw=; b=FXPAQ/THhjEPyU8xU74kO01/pK
	myCvyDs+BwHGJTa/1Vj1PApsaJ1bnQ3igNV9QpujTnSWeiF7xdLCFneQP2nUV80T1FoCDUhMEiwlu
	mIy4NCVCZ99AwpmBnnN8enhI+UPSSu0dIP9otpzN0ieEbXmxPazRjsE1/N5BJXBiL/dmkhpCxWHuB
	QqxaQN1RFlteo3Lx3hPnQDLF3ls030fxpXYeh4F7WChtjKfSWn89MRVXrplJmMYSZRfbsrAlszoPZ
	RIdOjx/nfB4S3+gpfoaRbOHaSwtwLAVc+KbeDx0r0+8Q8Gl7fzXhQM3mdFL/rVbaMCKQE8V1kWC3S
	zDgiidZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqAw-0000000E3Is-0clg;
	Wed, 16 Dec 2026 14:40:14 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqAt-0000000E3HK-2gtU
	for opensbi@lists.infradead.org;
	Wed, 16 Dec 2026 14:40:13 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-48e47347279so1491933f8f.1
        for <opensbi@lists.infradead.org>; Wed, 16 Dec 2026 06:40:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797432010; cv=none;
        d=google.com; s=arc-20260327;
        b=EzfoBJCKVA/NwKL9WXYG6Jubq/dPo+dFokxjaygE9Xd35fbpF6Wj3wcvR6ODDAnAsI
         mTlxHwthwS7JH6mF125nXpIWisPNLY6RPeP8JMZsFT7Zj/d9zd05VrjhXnhGn9f+eMm/
         V29wJhvZQ+A/0M0zIWG+4h80vMWM47xLW3rMV+z/OJfrQ1WYbWsf8mzXQ0lk/D6ebMzV
         qoqzidCKULvG2Yni73/zeuXFuOnYoIKZsreZVYsjeW5yHsx1Ka5fhLjr1LdGvT69Kue7
         Mpi0TbUZc88HtynMj9YfDcxfa31TGPB8n23KBZtiEGUmnxaCRyTdPGRum0ruJdGlScWR
         pPcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0nPauZqNaInme/h7+ttCIzNbfdKdqL+Spwduqw8hbr4=;
        fh=THHFZ7t0t+6LhU/sO3nKff3iYL98/sys1983eddrRNI=;
        b=Ad+AK/FJ9xlD7w94NkzMEVi8Um5ogHwm69s7uiTZr3hsTzfHQBkOfzElz6aE5joXsS
         ld/Mny+dzLbDXZhfNU5AoLve55rCzRuWD4yDd/+uAsWU0ylFqSXLzKGCGJB34fnVsSHR
         UdeV87R+LHYOBcaqXE5iPdTqBPTbXcHBZipiPY9cdjsUYSyDIg9IgmaFRKyblJVa8V8B
         Nt73yObYB0TO6hjLtMaUgmr02NPN6DfeJ36eHUfgxm3ZCjym/TNNSSGMnR2DesNkt+CJ
         vl8F98ikBxs8N+BxXCufl5xrFPmfZqYStHvYRyvYzjrggRabW61VCUtsh44/CxtjzjPi
         ON7Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797432010; x=1798036810; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0nPauZqNaInme/h7+ttCIzNbfdKdqL+Spwduqw8hbr4=;
        b=o5nf87oI4NfSKM7vG+u2vEg4YX1MqVyoBzynrEve+XF8XmjvsNDUQ/YiheDEqiiIDR
         B/27Mk3gd/6yMCqht1j2Jyd0dbdDCQRi+eUgMiGeHa3hLLUK/JEtJcqKGd9QLst9RLBM
         yHibfrF1S9xQCn7AJCIQ7VfjiXCd42Lc4bSdYXbuVjHWwFh8Vgz726wwOv7sMdElHw3z
         qRt51wGH0JbMqC96ZPmogsMlCIhoDSYERAY3drGCE7xnUZA9AiQ1bnIedxq4roe1EYRt
         hcegrhC1rsexJV95gOATu1oupbx5RLuuvh9NuPz1dbVuH4BwdXPW2SfGeUGRGPNwO8Oc
         sstA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432010; x=1798036810;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0nPauZqNaInme/h7+ttCIzNbfdKdqL+Spwduqw8hbr4=;
        b=dl/yyQWeU3C4IHhcMmKbnc7uOWi8UP8OVihPuRSj+uV46ybsEM83fwsWx8tDkIRNZo
         BZOdfP0pMSwHjDJoiQbTdqwcF64P8mP+vcLtbLuVsD1jQsSe+eHdBn/GWzA1IdRoWJDK
         EX3SovgVXJSE1Wx6PfYV1jOhP3fZJfBGFYlVHuNbrWEw/OIL9lE0apBXSGLdt/SoOcpD
         IvSjnl9MkUK/cAYU7vICQzveW7m1C1m2XXGuBLf2/PidEUNFQyiU/AHXiY3dpwRQjFuk
         aGxs3JQ11AG1BrKTHC7n5ha+ch0OASufeF/htCPrPPsbG+ahzXdCW/tzRKZvNwvc/+0J
         V1OA==
X-Forwarded-Encrypted: i=1; AL+hErH/a4aaSScdAB9MTCuMaQgXalAWMEqoxqhpV7lU6+kmmTNoTg8SkkAuRnXmBsLhYri5ihQXyu9j@lists.infradead.org
X-Gm-Message-State: AB4q+uFzHjWk4wi3WKO1jLgu5lXr1QiSMxCSjCi130Y6VZrKXx4wOHBq
	igE9CXsYfoFSwL1MZt64VzkcossEKmxTgawNab4oLScNH7grWkiExlwQS3C2V6X5N5nf5ISeFkt
	PVn5rOcE16viQSdPbBlcb7JOuZYmsTKyCU1WfTgHl4Q==
X-Gm-Gg: AZFdTZcCleIgqI7ryR54oduimVUZcJqYMsKBIZBhI5xrOtSolcZTldGe1GFGe8p8bmt
	Ss+QDLIPIknhuk0jeZ/jOjik8DkE3fnoK6+WI0oXxTj6cBOau3pcf3dY62O4uMavAP0U9srOiDg
	joidsf896Q3RSuXKPtFflPXXuPwOIDt0sBGsQ/JIiyEJ9kyb7/uYgDsbnLpnlaLCUN83QO6l1bK
	QteISSyupV+u7On7BXIUE8Y3LdMrys4QFM09hahQfxMjcCwPrkE/3PxSeAcMnnRuDSrpfjuVD2A
	nisGXg0eX8mYSp7xs/uVxb4z8lY1yT0zZrjnuC7/G00qIjyL0nbIScb+c0LndqljP9LOtzVDu/3
	UM+TJWTj93JlRghhj9aPSWvz/3P92AP3SdkBfN2bkjNCKFeF5KZc/nO2tG3EFlItF1tpoEaDhTV
	7NwCLmSuUdWXYzYKc0EgH2lqJix2ZQOms2zULWtYk0guzM03yrq9PvYgG+HadVZVGXwtZX6KEMU
	CZn
X-Received: by 2002:a05:6000:e51:b0:4cb:7c18:892f with SMTP id
 ffacd0b85a97d-4ea7c851508mr3750691f8f.15.1797432009601; Wed, 16 Dec 2026
 06:40:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120231119.90214-1-heinrich.schuchardt@canonical.com> <20261120231119.90214-8-heinrich.schuchardt@canonical.com>
In-Reply-To: <20261120231119.90214-8-heinrich.schuchardt@canonical.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 16 Dec 2026 20:09:55 +0530
X-Gm-Features: Aa3M54qEFJ2SO5v1WRxkIrxXfPPJg9_Rjvf7DDcGT9ZHl1ccTN1kXXjDJdX462Y
Message-ID: <CAAhSdy2YPYX=S7bDkdzaFDK4NCwdagGNfjAQVMUp3gbQAyTwRg@mail.gmail.com>
Subject: Re: [PATCH 7/7] lib: sbi: dbtr: reject a chain in the last entry of INSTALL
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Atish Patra <atishp@atishpatra.org>, opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_064011_702228_F09BCDA5 
X-CRM114-Status: GOOD (  18.68  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "opensbi" <opensbi-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU2F0LCBOb3YgMjEsIDIwMjYgYXQgNDo0MeKAr0FNIEhlaW5yaWNoIFNjaHVjaGFyZHQKPGhl
aW5yaWNoLnNjaHVjaGFyZHRAY2Fub25pY2FsLmNvbT4gd3JvdGU6Cj4KPiBUaGUgc3BlY2lmaWNh
dGlvbiBzYXlzIHRoYXQgdGhlIGxhc3QgdHJpZ2dlciBjb25maWd1cmF0aW9uIGluIHRoZSBzaGFy
ZWQKPiBtZW1vcnkgbXVzdCBub3QgaGF2ZSB0cmlnX3RkYXRhMS5jaGFpbiA9PSAxIGZvciB0aGUg
dHlwZXMgbWNvbnRyb2wgYW5kCj4gbWNvbnRyb2w2LCB0byBwcmV2ZW50IGFuIGluY29tcGxldGUg
dHJpZ2dlciBjb25maWd1cmF0aW9uIGNoYWluLiBJdCBuYW1lcwo+IG5vIGVycm9yIGNvZGUuIFNC
SV9FUlJfSU5WQUxJRF9QQVJBTSBpcyB0aGUgb25lIGZvciBhbiBpbnZhbGlkCj4gdHJpZ190ZGF0
YTEuCj4KPiBzYmlfZGJ0cl9pbnN0YWxsX3RyaWcoKSBhY2NlcHRlZCBzdWNoIGEgY29uZmlndXJh
dGlvbiBhbmQgaW5zdGFsbGVkIGEKPiBjaGFpbiB3aG9zZSBsYXN0IHRyaWdnZXIgcG9pbnRzIHRv
IGEgdHJpZ2dlciB0aGF0IGlzIG5vdCBwYXJ0IG9mIGl0Lgo+Cj4gQ2hlY2sgdGhlIGxhc3QgZW50
cnkgdG9nZXRoZXIgd2l0aCB0aGUgb3RoZXIgY29uZmlndXJhdGlvbiBjaGVja3MuIFRoZQo+IGNo
ZWNrIHJ1bnMgYmVmb3JlIGFueSB0cmlnZ2VyIGlzIGluc3RhbGxlZCwgc28gYSByZWplY3RlZCBy
ZXF1ZXN0IGluc3RhbGxzCj4gbm90aGluZywgYW5kIHNiaXJldC52YWx1ZSBpcyB0aGUgYXJyYXkg
aW5kZXggb2YgdGhlIGxhc3QgZW50cnkuCj4KPiBUaGUgY2hhaW4gZmllbGQgaXMgb25seSByZWFk
IGZvciBtY29udHJvbCBhbmQgbWNvbnRyb2w2LCBhcyBmb3IgdGhlIHVwZGF0ZQo+IGZ1bmN0aW9u
LiBPdGhlciB0eXBlcyB1c2UgdGhlIGJpdCBmb3Igc29tZXRoaW5nIGVsc2UuCj4KPiBTaWduZWQt
b2ZmLWJ5OiBIZWlucmljaCBTY2h1Y2hhcmR0IDxoZWlucmljaC5zY2h1Y2hhcmR0QGNhbm9uaWNh
bC5jb20+CgpBcHBsaWVkIHRoaXMgcGF0Y2ggdG8gdGhlIHJpc2N2L29wZW5zYmkgcmVwby4KClRo
YW5rcywKQW51cAoKPiAtLS0KPiAgbGliL3NiaS9zYmlfZGJ0ci5jIHwgNyArKysrKysrCj4gIDEg
ZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKykKPgo+IGRpZmYgLS1naXQgYS9saWIvc2JpL3Ni
aV9kYnRyLmMgYi9saWIvc2JpL3NiaV9kYnRyLmMKPiBpbmRleCBhNmI4NjBkYS4uZjYwY2NlN2Ig
MTAwNjQ0Cj4gLS0tIGEvbGliL3NiaS9zYmlfZGJ0ci5jCj4gKysrIGIvbGliL3NiaS9zYmlfZGJ0
ci5jCj4gQEAgLTgwNSw2ICs4MDUsMTMgQEAgaW50IHNiaV9kYnRyX2luc3RhbGxfdHJpZyh1bnNp
Z25lZCBsb25nIHNtb2RlLAo+Cj4gICAgICAgICAgICAgICAgIHJjID0gZGJ0cl9jaGVja190cmln
Z2VyX2NvbmZpZyhocywgTlVMTCwgcmVjdiwKPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIHRkYXRhMl9pbXBsLCB0ZGF0YTNfaW1wbCk7Cj4gKyAgICAgICAg
ICAgICAgIC8qCj4gKyAgICAgICAgICAgICAgICAqIEEgY2hhaW4gaGFzIHRvIGJlIGNvbXBsZXRl
ZCBieSB0aGUgbmV4dCBjb25maWd1cmF0aW9uLCBzbwo+ICsgICAgICAgICAgICAgICAgKiB0aGUg
bGFzdCBjb25maWd1cmF0aW9uIG11c3Qgbm90IGNvbnRpbnVlIGl0Lgo+ICsgICAgICAgICAgICAg
ICAgKi8KPiArICAgICAgICAgICAgICAgaWYgKCFyYyAmJiBfaWR4ICsgMSA9PSB0cmlnX2NvdW50
ICYmCj4gKyAgICAgICAgICAgICAgICAgICBkYnRyX3RkYXRhMV9jaGFpbihsbGVfdG9fY3B1KHJl
Y3YtPnRkYXRhMSkpKQo+ICsgICAgICAgICAgICAgICAgICAgICAgIHJjID0gU0JJX0VSUl9JTlZB
TElEX1BBUkFNOwo+ICAgICAgICAgICAgICAgICBpZiAocmMpIHsKPiAgICAgICAgICAgICAgICAg
ICAgICAgICAqb3V0ID0gX2lkeDsKPiAgICAgICAgICAgICAgICAgICAgICAgICBzYmlfaGFydF9w
cm90ZWN0aW9uX3RlbXBfdW5tYXBfcmFuZ2UoKHVuc2lnbmVkIGxvbmcpc2htZW1fYmFzZSwKPiAt
LQo+IDIuNTMuMAo+CgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3Bl
bnNiaQo=
