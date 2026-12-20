Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46410606A31A
	for <opensbi@archiver.kernel.org>; Sun, 20 Dec 2026 12:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hefn3Keq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=ta0HGzNL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dx9C0zylGwxW6nAJFMeLhsj6KcFeRC9i950651xH9bk=; b=hefn3KeqQcfDAw+8Rt+9jk/3Wn
	IzGkaqb116gszitQlLuTUecvkco7mWYpMUchmyFQgNF+eAsK7f40v/XLPgFPpDilRIfhMg6ZI11oa
	EBwg1LOdsi/5qqiAS3AulMcWn6IkCCQcN3LEwgbGpbu2CcrPUtoBdtLfVWHrKHJkNX61FQVYaRUVq
	PD2Xa/Zjo3r9IkCIJ92qmaZx9IjN/U2cQYk40Y1dbI4Lf3U4RfvefgcP887xD10kQpEj8aEsL0Orl
	aGvOrnbYn3+DRIQrq+mecfCCepfpF/af/gYnUfVeF9812ECtb+Jzcres6GhKAMp0bSydqlY+j71nQ
	cSvKPVWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGJ4-00000006C6e-3hsh;
	Sun, 20 Dec 2026 12:46:30 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGJ1-00000006C6E-3buJ
	for opensbi@lists.infradead.org;
	Sun, 20 Dec 2026 12:46:29 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bd84544573so24952165e9.0
        for <opensbi@lists.infradead.org>; Sun, 20 Dec 2026 04:46:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797770786; cv=none;
        d=google.com; s=arc-20260327;
        b=rNeW5JRG2rTLS2bh83hziH702PFCu3UHWhxpFhbGF7mh4QUqMZw/DMdWBCMo3dJcAw
         I4U4nKpqy0DWkmpSOP52BPEbvu0hGcEe0XPlI7OAXHdYMZ9bw+z39xHZxarDarUBZZkA
         cEH0TGGFx831y6bc3qhX0RH7eFtNpsV80yRxfcDDa4kVO/17GW5E4AGIp4ug3N/LAAhT
         V3TYrp4DW2P0VdHd/YPOu8KbTfAd7WLA8lbv8ZdG1Kff3ftNNNrGV0YWugD7vhAr4AZW
         YlF+D7H2IBEQWAvvD3OjP1C/FuXFOmmDu50/1VYHENudgkadFQnnwsW1TrPp+FZQ6m5b
         NneQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OzII8cfKej69VEOvMKvFEA2MJn1tawtbFHCzn5eZ2BE=;
        fh=L8zGqxltFerJ+03VxMXgiUkd+YxO1cqjggrGOLAi2J8=;
        b=ZKlCzXqF8Lvim7WCulIhe7k4pFqnzWiC7AH2PM+7hUYAyqzoYFVai/D9K0JoFK3tim
         c1jODsBTIS25h1HHZVMIPB5xIbJhQkDQ3y7Ph7NRkBIsyYI4Dg7RF7aWz/05pAKo/9F7
         fuee4xJ0iaSKtANdIG3hqpqGcdm+KS14GeRs6rFj38CBS/HV+vjci3OaAJScylhaLJ/V
         9He7kgJM3T0De7bs2RKlQhYyrtdcuBrANjfSDe09zejDF5lr86sJ8zH8sL3xFqxro1LH
         sGTkPBA8B9vki24jvajCoeMn8PBzIupPZyk72ozdFhQN+7adeCR3qFgsNjsDOO8dRcDW
         8LjQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797770786; x=1798375586; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OzII8cfKej69VEOvMKvFEA2MJn1tawtbFHCzn5eZ2BE=;
        b=ta0HGzNLyp5ras/RX4AQ0Zew57LXMZQxhEBS00kZ+VHl+Zhd/RdujIpbIonGG/WgIa
         WeZtmN03aDSk/Fw2OA/XKhREfKw+Sea0r6S9Dzavj9dmhH2lQImDCtslZX3KBW0Zk4j2
         +lGCrC+d0h6TXtQEEDZw0PJEeW9mya+w430q/scQh0yNbsmymOm/0mSCBv2EN+T1+OdG
         mXNkDwH9i3AVtELk1ABP65q98Codc1cllZaSFDgC+ZccJYYcQQJYpBrCMdR8qGpHlZ0r
         fybnCXVvvcRN/asPkGO/k/hxzh7W/p6kr4iNBvq/MgZUPqVYrJTA7+8WbEPcQeJU8Pn2
         WulA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797770786; x=1798375586;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OzII8cfKej69VEOvMKvFEA2MJn1tawtbFHCzn5eZ2BE=;
        b=Vz7CDPwg6nag5LVK8M4hcjwKPa6ettuPN7GUk35GT2KGSfJ4e3vzRZzP2bykOK6lZu
         wFvlIcNNPBjmdAfM0Qu8a8MvZinE9ftwh5EEYO/joyCFlQD7expwLHX99GH41aXFnW2K
         hvFPJ4HPwDa7nwiV6ZIpSgP4mHWCzxzUFxuwajb1zZZZLi5Gfp4pPXWb/O6GmoB/C/XY
         Oqse1XlXRY6MOdi7pLXgzqsH59N9cWkI3xJAJDGYw1+CVnL0KDMa5Ke6AFzrxkVBhSZW
         0J5LJcCqrUG2NoOvSJ1gxjw3VyKaivhhU08HjLVgLbXwKhcyW1EKpcmuchoYmMVyuVxn
         wTmw==
X-Gm-Message-State: AB4q+uGRCxMeqbM+HDFfh0ENhaYpJtQPy6VtDwZTtDLux3IeI7LwtHj4
	3IM7uwO1vWy2ZCbidTIFVb+atukfIJQ1qtWEFMiOpGKO66wQZvkXpGihVTjeaqvciGpjSKLqPva
	/cO+YiMnDAPw2O/dVRaDC6YmUKfzgurk/JyFlrDZ+AuO0ur8NqftsHq0=
X-Gm-Gg: AZFdTZcp/E86bzC93vjTOlsJ/UGCiP/2qsHfJvx8CJ7l3we8FKko8D063ftfh6uN2eT
	1bSws1hdvAMRU3ucVVr3BM0hWnYz3M3ZkfvETff9vSvX843ocQBEiULEpZMucIwSgEgpuy3x8rc
	3ojni/jGNDv1YoStL6YCDLCdqbW2hqzqn82USxtZf14RRlOEVaYi/eX/LP/5Qx4pZLvKsx+SvQC
	KkALFMN4cWY3L2/IcrW5VVZxI2qyZ2BxT2WK3oBqKmCg6yXUprAbwiEux+HbEuOXP3jdmi1fMco
	Pp9BCPBVgDOIEZg7jkGhM+G9J7WIpSGRtoCEJQuwoApBJXuZhUqeTsSDT/tCUpfYik5zyKZCjpg
	2kMB/XaKP9T6oGHI+dYynMWUDsNEaKJFFd6GRAYFus61zURtW5FUwvqGQm42hByb4PiXwgoMfe/
	ncNXupyJFJGG6QSBQXyyZWZ43EttStjZAanA+TJ4E9aa3RHYIT8ErpKZLUyPRSh5vY3ohxPccW8
	A==
X-Received: by 2002:a05:600c:34c6:b0:4bd:99cb:5dbc with SMTP id
 5b1f17b1804b1-4bdb24edd78mr66632835e9.4.1797770785799; Sun, 20 Dec 2026
 04:46:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CALZNkXmnrL28p8SsTk=KXpc_GuFtAd+am=To8GbNO2H5MBJszg@mail.gmail.com>
In-Reply-To: <CALZNkXmnrL28p8SsTk=KXpc_GuFtAd+am=To8GbNO2H5MBJszg@mail.gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 20 Dec 2026 18:16:14 +0530
X-Gm-Features: Aa3M54pNHRNRjfbvz44j3hpX70syd6_pw2UAkSOWFbcd8WcG0tfZu2iCdoKo2Tk
Message-ID: <CAAhSdy0_UfMVHtOsKU20q2ncz=b4vVYpq2PbPS33x4s+NY_4Yg@mail.gmail.com>
Subject: Re: [PATCH] lib: sbi: Check DBCN buffer access permission
To: Surya <saisurya.musham11@gmail.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_044627_967921_B1CFC8D1 
X-CRM114-Status: GOOD (  17.31  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU3VuLCBOb3YgMjksIDIwMjYgYXQgMTE6MzbigK9QTSBTdXJ5YSA8c2Fpc3VyeWEubXVzaGFt
MTFAZ21haWwuY29tPiB3cm90ZToKPgo+IFRoZSBkZWJ1ZyBjb25zb2xlIHdyaXRlIG9wZXJhdGlv
biByZWFkcyBmcm9tIHRoZSBzdXBlcnZpc29yIGJ1ZmZlciwKPiB3aGVyZWFzIHRoZSBkZWJ1ZyBj
b25zb2xlIHJlYWQgb3BlcmF0aW9uIHdyaXRlcyB0byBpdC4KPgo+IFJlcXVpcmUgb25seSB0aGUg
YWNjZXNzIHBlcm1pc3Npb24gdXNlZCBieSB0aGUgcmVxdWVzdGVkIG9wZXJhdGlvbi4KPiBUaGlz
IGFsbG93cyB2YWxpZCByZWFkLW9ubHkgYnVmZmVycyBmb3IgY29uc29sZSB3cml0ZXMgYW5kIHdy
aXRlLW9ubHkKPiBidWZmZXJzIGZvciBjb25zb2xlIHJlYWRzLgo+Cj4gU2lnbmVkLW9mZi1ieTog
U3VyeWEgPHNhaXN1cnlhLm11c2hhbTExQGdtYWlsLmNvbT4KCkxHVE0uCgpSZXZpZXdlZC1ieTog
QW51cCBQYXRlbCA8YW51cEBicmFpbmZhdWx0Lm9yZz4KCkFwcGxpZWQgdGhpcyBwYXRjaCB0byB0
aGUgcmlzY3Yvb3BlbnNiaSByZXBvLgoKVGhhbmtzLApBbnVwCgo+IC0tLQo+ICBsaWIvc2JpL3Ni
aV9lY2FsbF9kYmNuLmMgfCA3ICsrKysrLS0KPiAgMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9u
cygrKSwgMiBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9saWIvc2JpL3NiaV9lY2FsbF9k
YmNuLmMgYi9saWIvc2JpL3NiaV9lY2FsbF9kYmNuLmMKPiBpbmRleCA3NjgzNzczNy4uNzYxMGI4
ZWMgMTAwNjQ0Cj4gLS0tIGEvbGliL3NiaS9zYmlfZWNhbGxfZGJjbi5jCj4gKysrIGIvbGliL3Ni
aS9zYmlfZWNhbGxfZGJjbi5jCj4gQEAgLTIyLDYgKzIyLDcgQEAgc3RhdGljIGludCBzYmlfZWNh
bGxfZGJjbl9oYW5kbGVyKHVuc2lnbmVkIGxvbmcKPiBleHRpZCwgdW5zaWduZWQgbG9uZyBmdW5j
aWQsCj4gIHsKPiAgICAgICAgIHVsb25nIHNtb2RlID0gKGNzcl9yZWFkKENTUl9NU1RBVFVTKSAm
IE1TVEFUVVNfTVBQKSA+Pgo+ICAgICAgICAgICAgICAgICAgICAgICAgIE1TVEFUVVNfTVBQX1NI
SUZUOwo+ICsgICAgICAgdW5zaWduZWQgbG9uZyBhY2Nlc3NfZmxhZ3M7Cj4KPiAgICAgICAgIHN3
aXRjaCAoZnVuY2lkKSB7Cj4gICAgICAgICBjYXNlIFNCSV9FWFRfREJDTl9DT05TT0xFX1dSSVRF
Ogo+IEBAIC00Miw5ICs0MywxMSBAQCBzdGF0aWMgaW50IHNiaV9lY2FsbF9kYmNuX2hhbmRsZXIo
dW5zaWduZWQgbG9uZwo+IGV4dGlkLCB1bnNpZ25lZCBsb25nIGZ1bmNpZCwKPiAgICAgICAgICAg
ICAgICAgaWYgKHJlZ3MtPmEyKQo+ICAgICAgICAgICAgICAgICAgICAgICAgIHJldHVybiBTQklf
RVJSX0ZBSUxFRDsKPgo+ICsgICAgICAgICAgICAgICBhY2Nlc3NfZmxhZ3MgPSAoZnVuY2lkID09
IFNCSV9FWFRfREJDTl9DT05TT0xFX1dSSVRFKSA/Cj4gKyAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBTQklfRE9NQUlOX1JFQUQgOiBTQklfRE9NQUlOX1dSSVRFOwo+ICAgICAgICAgICAg
ICAgICBpZiAoIXNiaV9kb21haW5fY2hlY2tfYWRkcl9yYW5nZShzYmlfZG9tYWluX3RoaXNoYXJ0
X3B0cigpLAo+IC0gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICByZWdzLT5h
MSwgcmVncy0+YTAsIHNtb2RlLAo+IC0gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICBTQklfRE9NQUlOX1JFQUR8U0JJX0RPTUFJTl9XUklURSkpCj4gKyAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICByZWdzLT5hMSwgcmVncy0+YTAsIHNtb2RlLAo+ICsgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgYWNjZXNzX2ZsYWdzKSkKPiAgICAgICAgICAgICAgICAgICAg
ICAgICByZXR1cm4gU0JJX0VSUl9JTlZBTElEX1BBUkFNOwo+ICAgICAgICAgICAgICAgICBzYmlf
aGFydF9wcm90ZWN0aW9uX3RlbXBfbWFwX3JhbmdlKHJlZ3MtPmExLCByZWdzLT5hMCk7Cj4gICAg
ICAgICAgICAgICAgIGlmIChmdW5jaWQgPT0gU0JJX0VYVF9EQkNOX0NPTlNPTEVfV1JJVEUpCj4g
LS0KPiAyLjM0LjEKPgo+IC0tCj4gb3BlbnNiaSBtYWlsaW5nIGxpc3QKPiBvcGVuc2JpQGxpc3Rz
LmluZnJhZGVhZC5vcmcKPiBodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL29wZW5zYmkKCi0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApvcGVuc2JpQGxpc3RzLmluZnJh
ZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVu
c2JpCg==
