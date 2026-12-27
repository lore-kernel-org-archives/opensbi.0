Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC945606A31A
	for <opensbi@archiver.kernel.org>; Sun, 27 Dec 2026 13:02:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ckY3VJIq;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=gTYZTeFr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KlFny0fgJHCJIteVfv+IrLvqA0bD22d2V5vQ4L37zXU=; b=ckY3VJIqE9qVDqZlVIwuhloEFs
	v0XlraYW7kG2uQpYYdyoq1LVGyWd0/0p9lSuZQkVGm2Rxt5HM8dwOwQV+GhhGBObV4PuwPdidwA+9
	EURGvwn+OvQ0Hn8tb4yC5gm2nZY98OR26HEZHT2csz+DNF5s+1TAYy/xg+57zBIOpASVa5vT/Q4vF
	xLxS/RLOP0J0Ju/Jg24ALCZbFDFQW31CRzg6xULenWpd9panO/46vzTsy9Q8lBm3fKa/IZ9hxCHo0
	mzBew47Dtn0kp4riTN3C5r5/TV9twKeP6u84VKgqk6zGOXVJvKrTpKOPTI1Kt2bLBrAvTocHs+r58
	GmyzLkLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhnt7-00000000fVx-2osZ;
	Sun, 27 Dec 2026 13:02:13 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhnt4-00000000fVd-3PNO
	for opensbi@lists.infradead.org;
	Sun, 27 Dec 2026 13:02:12 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4f1579078b9so1424983f8f.1
        for <opensbi@lists.infradead.org>; Sun, 27 Dec 2026 05:02:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798376528; cv=none;
        d=google.com; s=arc-20260327;
        b=NnkCb2iC1D3k8tgqKJS0b8bYkLKUHa9gmTyzh1E5nstqHi6LI4Sf/339o6JxDhHikK
         SV1a90CXnsYXy48cBOujMkDqJG7xBNZQHb5BfBTxAlFhts1QVQXJIBErdt1geXq9NJjR
         rKLRc3lNNvsv2oFHVqoukVq6eywCr37eHYy7VPNQM9Jr9PDiaz3tlwTXpoHYPFr2ydZk
         yk2xuO8jJEJxPAOTs7g62zhIwVbWljxk2yFAMkzZi4YUgMQdJBXxcBCAHVn5eu0mRMKr
         eMhersxLVkjndJN0xY8RvKQsGS7d8KOqce6naqstZQAYPVQIyrz+CYDzfkFQuHLL0D3U
         YNCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DVu0m9Wyfjil/n7YVbG4gPc0M2nXJa6qR8cIC75ZjfI=;
        fh=UJgQsARQ3NOv2q1eNnKgzcbkvwXuNrdOmpF08gzG70Q=;
        b=INSqA7W3OEd9yxEkb2cEuG3iVKoA1EKZKTXMZQxFAc0MJ1n2/v3dpUeSYKynf8f2jx
         AfwYyxFI6J0k/wEtkbLRFvyFgg9n3rk0CFH01zbcOp2ep8M5YnvJfgRFnWpTAtbLztVM
         +p2GbhqkeExlKoFXGKAazvFFetrMRH1nsUMhIYZzNiKk5/HNJ9M0c9tdr/TG5A0pcWfM
         YPyHJO2pH3lT19KuqEErWeAEuVHEAJem5guepPbR0eYIr8pH+8UHhMBg8hACKgnyaZyC
         AiofmtsjU+ZV8KcrhsJgdDmKTAWT735XRiNgGD8fEXs76qe/1aIDhdbz+/SCpOIjUz2Z
         kETg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798376528; x=1798981328; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DVu0m9Wyfjil/n7YVbG4gPc0M2nXJa6qR8cIC75ZjfI=;
        b=gTYZTeFrtrfRVMqYfGW8/zyMf55Uw77m8jcmA6qGhjBIzGfZTEitP9AgvUmzOctVSy
         jjB8t7ThYlFvba3KWunvLGnmDcvvA4+KLzCMFWh+KVGyufInJW7D2CPAZPz/VuE/lAEO
         FQl7a5Lq5geNAZ25+/Y7KvOUzPmzAB2ykWQQSueC9cenhB++2CLUL9X7d6PWOvnAWOo8
         Uo9Xst+xw6OwagsIRY3g0NbMWkqNlBPFqae4UaVErNJNednZO5CVwsEpXdDOXXqFPRBW
         2WcxlDKRwyQa+l2ZUvPl/HTL9o1nA0j6em1iapIT6qLpCMcBJcf7vBt6MpT6/7g58C0v
         qXvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798376528; x=1798981328;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DVu0m9Wyfjil/n7YVbG4gPc0M2nXJa6qR8cIC75ZjfI=;
        b=1tIVcux+N53Gr13HrsBoUrbb90JT0jl8Ku8BOp8KCs4hhz6zfHQNUmRx6I0K4VnEYF
         OqfViDOdbB4hqVQwgGkEq+9gu1bKLJQF8GNScM1MRJDkKr+RqLN2LQtTDIFfthqpSuBQ
         1iy59rb07z0x+iBioq8QmYXLCiVUSGyWPwCJp8DJhgJ6HjqenNtnCBPsQ3EIBu4xQ6Od
         yBSL7urLweEMiv91YtdCmB1Vq7OhGOS6o9ZoSpX4RIJNKY8tpwiu8ClJAdlTZtP0GIqS
         9LINLR1U1xoW1Pr0AnXcSgzH8AlZzx6xTeg0m8wXYnF0ByCsN0wLZrZ1XbondxwrsV5l
         Gxow==
X-Gm-Message-State: AB4q+uEzpwjZcxJGv9hcolbpWu76wN7EkewVDr/GR67nlucYxGvj4txp
	1vbAOWuiYW7RsqyGFdbrs92M2ydzj3TMrc7OPTn/qwzuhrmLXru+5rGiVRMJt9veOOMLDApa5mi
	kjhiyjZsE5ABuuhaANs3hpIWt0pDVeodOknA1iFphw5U23nJMDSWCHWVJXQ==
X-Gm-Gg: AZFdTZeUDVd5sD/Q10LpSh+jqkde7R+sFUQqFY2P+utnuFR6kM+E5PMSwR/XtOwEKn2
	0ulIlTeJVKuLmQfFqA0O9WmBH0N2UJNoTzgtPdmR6t16WwG8T1r9BrbtDpbV4ljo1IYIXyjKrqF
	x3jSuH5EzAv/S1jwRDl2wf4Tfq6BeoryMizhp03W2f5XRl//HZmIKPJNEaJbYQiLigL+CBCHJI9
	3buKq1ztBWdMGZ60mKBvXreWGQMn+vJaOUqxbpZgujgYDrIk4rOx82796LtXaFjzm2KRbyrw4uU
	A1VqGa63dBaWssS10HBAsxcnG6JuyLAl0nyAbbvB2aEWypr+4X+v+62vem4cfnoXQi1i+ScqiZ7
	qecW8YQFwPxv5cgu+9q8VmAhnR4BmNfUKrzK49H/eZh/Gm3Rxb4eQOum/C4ZyM9SehoV+b5OlOa
	PjZlK1BunmM5uRUWlTM6aEdXxO5KADaDkI323+i2/fZ1DfD2YuOYRJQlZNjNdzw8L2oI851duIG
	JPqaA==
X-Received: by 2002:a05:6000:1845:b0:4f1:6272:44cc with SMTP id
 ffacd0b85a97d-4f162724512mr6703647f8f.7.1798376528117; Sun, 27 Dec 2026
 05:02:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261223061526.2957840-1-joshua.yeong@starfivetech.com>
In-Reply-To: <20261223061526.2957840-1-joshua.yeong@starfivetech.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 27 Dec 2026 18:31:55 +0530
X-Gm-Features: Aa3M54r7Z-49ljTIvFt1UDJplx3H3QglcEUcB52N4KfVUIMuNtJsLlqANZzycvA
Message-ID: <CAAhSdy2jcQrQiyS+MW+LveBEXph+C79g4z4EJ85WMq=iQNPb=A@mail.gmail.com>
Subject: Re: [PATCH] lib: utils/mailbox: Make the RPMI message timeout configurable
To: Joshua Yeong <joshua.yeong@starfivetech.com>
Cc: opensbi@lists.infradead.org, rahul.pathak@oss.qualcomm.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_050210_909437_2151AEF4 
X-CRM114-Status: GOOD (  18.32  )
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMjMsIDIwMjYgYXQgMTE6NDXigK9BTSBKb3NodWEgWWVvbmcKPGpvc2h1YS55
ZW9uZ0BzdGFyZml2ZXRlY2guY29tPiB3cm90ZToKPgo+IEFuIFJQTUkgbWVzc2FnZSBmYWlscyB3
aGVuIHRoZSBwbGF0Zm9ybSBtaWNyb2NvbnRyb2xsZXIgZG9lcyBub3QgcmVzcG9uZAo+IHdpdGhp
biAyMCBtcy4gVGhhdCBpcyB0b28gc2hvcnQgZm9yIHBsYXRmb3JtcyB3aGVyZSB0aGUgY29tbXVu
aWNhdGlvbiBjYW4KPiBiZSBzbG93Lgo+Cj4gQWRkIFJQTUlfTUFJTEJPWF9USU1FT1VUX01TLCB3
aXRoIHRoZSBjdXJyZW50IHZhbHVlIGFzIGl0cyBkZWZhdWx0Lgo+Cj4gU2lnbmVkLW9mZi1ieTog
Sm9zaHVhIFllb25nIDxqb3NodWEueWVvbmdAc3RhcmZpdmV0ZWNoLmNvbT4KPiAtLS0KPiAgaW5j
bHVkZS9zYmlfdXRpbHMvbWFpbGJveC9ycG1pX21zZ3Byb3QuaCB8IDQgKystLQo+ICBsaWIvdXRp
bHMvbWFpbGJveC9LY29uZmlnICAgICAgICAgICAgICAgIHwgOSArKysrKysrKysKPiAgMiBmaWxl
cyBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdp
dCBhL2luY2x1ZGUvc2JpX3V0aWxzL21haWxib3gvcnBtaV9tc2dwcm90LmggYi9pbmNsdWRlL3Ni
aV91dGlscy9tYWlsYm94L3JwbWlfbXNncHJvdC5oCj4gaW5kZXggOTg3NjY0YzAuLjVhYjE3N2Nm
IDEwMDY0NAo+IC0tLSBhL2luY2x1ZGUvc2JpX3V0aWxzL21haWxib3gvcnBtaV9tc2dwcm90LmgK
PiArKysgYi9pbmNsdWRlL3NiaV91dGlscy9tYWlsYm94L3JwbWlfbXNncHJvdC5oCj4gQEAgLTg0
LDggKzg0LDggQEAKPiAgI2RlZmluZSBSUE1JX1FVRVVFX0hFQURFUl9TTE9UUyAgICAgICAgICAg
ICAgICAyCj4KPiAgLyoqIERlZmF1bHQgdGltZW91dCB2YWx1ZXMgKi8KPiAtI2RlZmluZSBSUE1J
X0RFRl9UWF9USU1FT1VUICAgICAgICAgICAgICAgICAgICAyMAo+IC0jZGVmaW5lIFJQTUlfREVG
X1JYX1RJTUVPVVQgICAgICAgICAgICAgICAgICAgIDIwCj4gKyNkZWZpbmUgUlBNSV9ERUZfVFhf
VElNRU9VVCAgICAgICAgICAgICAgICAgICAgQ09ORklHX1JQTUlfTUFJTEJPWF9USU1FT1VUX01T
Cj4gKyNkZWZpbmUgUlBNSV9ERUZfUlhfVElNRU9VVCAgICAgICAgICAgICAgICAgICAgQ09ORklH
X1JQTUlfTUFJTEJPWF9USU1FT1VUX01TCj4KPiAgLyoqIFJQTUkgTm90aWZpY2F0aW9uIGV2ZW50
IGhlYWRlciBjb25zdHJ1Y3RvciAqLwo+ICAjZGVmaW5lIFJQTUlfTk9USUZfRVZFTlRfSERSKGVp
ZCwgZGxlbikgICAgICAgICAgICAgICAgKCh1MzIpKGVpZCkgPDwgMTYpIHwgXAo+IGRpZmYgLS1n
aXQgYS9saWIvdXRpbHMvbWFpbGJveC9LY29uZmlnIGIvbGliL3V0aWxzL21haWxib3gvS2NvbmZp
Zwo+IGluZGV4IDZlN2YyY2RkLi43ODg2NjNmYyAxMDA2NDQKPiAtLS0gYS9saWIvdXRpbHMvbWFp
bGJveC9LY29uZmlnCj4gKysrIGIvbGliL3V0aWxzL21haWxib3gvS2NvbmZpZwo+IEBAIC0yNiw0
ICsyNiwxMyBAQCBjb25maWcgRkRUX01BSUxCT1hfUlBNSV9TSE1FTQo+Cj4gIGVuZGlmCj4KPiAr
Y29uZmlnIFJQTUlfTUFJTEJPWF9USU1FT1VUX01TCgpUaGlzIGNvbmZpZyBvcHRpb24gc2hvdWxk
IGJlIHBsYWNlZCByaWdodCBhZnRlciAiY29uZmlnIFJQTUlfTUFJTEJPWCIgYW5kCml0IHNob3Vs
ZCBkZXBlbmQgdXBvbiBSUE1JX01BSUxCT1guIEkgd2lsbCB0YWtlIG9mIHRoaXMgYW5kIFJhaHVs
J3MKY29tbWVudCBhdCB0aGUgdGltZSBvZiBtZXJnaW5nLgoKPiArICAgICAgIGludCAiUlBNSSBt
ZXNzYWdlIHRpbWVvdXQgKG1pbGxpc2Vjb25kcykiCj4gKyAgICAgICBkZXBlbmRzIG9uIE1BSUxC
T1gKPiArICAgICAgIGRlZmF1bHQgMjAKPiArICAgICAgIGhlbHAKPiArICAgICAgICAgSG93IGxv
bmcgdG8gd2FpdCBmb3IgdGhlIHBsYXRmb3JtIG1pY3JvY29udHJvbGxlciB0byBhY2NlcHQgYW4K
PiArICAgICAgICAgUlBNSSBtZXNzYWdlLCBhbmQgdGhlbiB0byByZXNwb25kIHRvIGl0LiBJbmNy
ZWFzZSBpdCBmb3IgcGxhdGZvcm1zCj4gKyAgICAgICAgIHdoZXJlIHRoZSBjb21tdW5pY2F0aW9u
IGNhbiBiZSBzbG93Lgo+ICsKPiAgZW5kbWVudQo+IC0tCj4gMi40My4wCj4KClJldmlld2VkLWJ5
OiBBbnVwIFBhdGVsIDxhbnVwQGJyYWluZmF1bHQub3JnPgoKQXBwbGllZCB0aGlzIHBhdGNoIHRv
IHRoZSByaXNjdi9vcGVuc2JpIHJlcG8uCgpUaGFua3MsCkFudXAKCi0tIApvcGVuc2JpIG1haWxp
bmcgbGlzdApvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVh
ZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCg==
