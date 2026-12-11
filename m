Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6947B606A31A
	for <opensbi@archiver.kernel.org>; Fri, 11 Dec 2026 11:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HMEZ3s/U;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=LaN46rQc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dkFPS1MdID4+6W3V14vBc6w+prxU8/+9bB8Wn2SXvMw=; b=HMEZ3s/U4njPq+DAQC0jClOTmV
	gFcy0UX1UXgFm7r+AO3+2hlzJY47mxo9kMCh1FRg8YKDLbFZhL3a1Df84roXp83cFJq2ynBXgeozm
	bSsh2F318X+RPHi4DO0fMlP3clqk+TjGyfFo5goQwYqZzHboUOEsyaokElGLsl9wFeDpamMnZOWgW
	Dg0nO+XaGFexKdKrW91lC1ZocZEmHSRw4AGQwBch9h2FZH+Dl2jftzZQX96Uy7RJDDVipRMY6P6+0
	uWJbjBA1DJSlXRY3UsssQIasDmqcOfojTko30+1LUYv8Jspb1n8ZWrEBJ4g86++ka9sssdf1bDqev
	19c70ZQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzCy-00000000c0H-3nM3;
	Fri, 11 Dec 2026 11:54:40 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzCw-00000000bzw-45sV
	for opensbi@lists.infradead.org;
	Fri, 11 Dec 2026 11:54:40 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-48e47347279so474793f8f.1
        for <opensbi@lists.infradead.org>; Fri, 11 Dec 2026 03:54:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796990077; cv=none;
        d=google.com; s=arc-20260327;
        b=KwAYaS6a5Q0ZVviEhRFr7WK0CgkXo7zEXINTvLCPyMK8W13Ptj99kDl32zIe+6WVMF
         HrAQbVVro/S8/6DiTJNsSeZCHj+b33wGeVV8L/Alw3SsFfvgncjFhmTpOtT3p5Dm4EFa
         EFIZFcgI8A/6lgo992wmXe1IOWn6pXk8HXqNIf14Dzbh0kU/+U5O50lI78pGlEH7s5t7
         qv+b36ixt7M8l/ofohi9NWn/4k3zncK7MU5Ydd2tmpEm2WovdhjBvRWpX6LFQSI/HMvK
         g22tTL4+w5uncpt5q1QEjTMBUKUQHrk6hdi2NBKo9K5GO82zF3TdnCxzor74uA0W6qKy
         nlEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xq04c56cHu6uugOkQqiR6td1iv0Xp7J9YT9av69w4uc=;
        fh=tbNpGkttUtBhFoZh8Z3nqlu8Ey0feIrPHd72y6+qQUg=;
        b=Po5OpTeYrcswm2t+orK6CJ/HK5EzTNQiVW9DoP4LzXaNE17W7nO/40vYiCXSctIbQS
         3GdfbPalP6yPyqeen++0MI5Hq5FCV7Nn+qWiN0afU50omAtv/W47lgGnqPUMDHrGEM2c
         A51XP8IIx/R5T5Mg6TlS9daUrQFABu/DOsEI/VNbH+8gs9RCuN3gVKyDMHhRAjLiN/ER
         gWgd8RnVd7yLeWQ6jcjrTK4/Jx7p5Wwurr8Bqj3z5HV07IX6OyeXcIM+McM5hTb47nAh
         WF6bZhus+hTNBAJ2lsQ0S65lBNzLN9GeZLdjeyH4Vr7cMRIv8qJ6Qh+0LMrW9V6QcqNf
         kLtQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796990077; x=1797594877; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xq04c56cHu6uugOkQqiR6td1iv0Xp7J9YT9av69w4uc=;
        b=LaN46rQcM2zoOeNXOruIqVB/Ikrn2RAVdcUFiOiA+ySBJmgQPaBGpFxdsahE18c++X
         yBYg1tEOHcDh80vDVv5YjnHEPzpS0SBCKb/r3LGdk2mpsFpwoyhIiGSTYbe2xnupAgO5
         rttof6W3jarjkvvIqgYcd9SpnGVxrOh0CNpD+rnHM9COKCxR+WYJ9ztjoZ2xf2/Bq8S1
         3MOWLGJxu9ruu+LEbPK4CxdjA3ZDyAjWROPZmhZ2hSjHw5wDfXjDyGrTr/gyeQoUWiY5
         nAC2ZZ507n0PYDEBlXVZH3Ad+qtUxmXBU4ix/JdFLTeTBWeDzIE5Hcy56yc1mN7+4TkV
         Gkfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990077; x=1797594877;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xq04c56cHu6uugOkQqiR6td1iv0Xp7J9YT9av69w4uc=;
        b=i00BYx0dcn3lMecfp1zDitFUGi8vV3dFZ2BRkJjFUlTV0qe4eFI+4qbpCu12lN+yQP
         0k/fEsJ1AfOFqn+93GdXLBERP70Nw3oOXZ4I0Ifup10lYGvwhz88YrdkSimGqAzL+eoT
         hM4vh24d8sPYcxNRoIkaOzrPHcLQKk0YULAUysdCSVnpC+HJHvzxVGuKBjgrulyXTcGG
         k6HSCrLY8GGDxsPxxflK3zQ8y0hARFAmzK4oB7J834mgnhoUIpEVdN/LcGlZCKhILho+
         Ta3os37QkE/nBtGQ6D9Ex4EBDfqUzgGCXIB448IGoSWhXu+N9OOrXf3nS1DFXRPPTYLS
         l2JA==
X-Forwarded-Encrypted: i=1; AL+hErFLTsVRvKhiHecKpFWXAivNlOHT+bnxo2jpnd1Vs+7EqRCzGq9hfa6FG1CZoJWZmvAAKL9REcir@lists.infradead.org
X-Gm-Message-State: AB4q+uExtOrMDYRn9d74O4peKVcGXApQCa/RXfgjmcq0i2zV+1wJYv9P
	QCf9rqMIAPpgWEMJ6ARpDIhDDgGwVqvhdtYMOxy6ztdKp/Y75QjQ8ttpLP3PvV7fdzBBzdsgg6u
	+x/HWIM3CNWszEEAOeALtcTi1YkdCuYXVb8LFgDlp2FbeuNjA7E4F
X-Gm-Gg: AZFdTZe4KXmtSAb/4RaLPDHiU/yohGItchAVOgYKZKJGB5k/Bg47IjXvbHDBb8a+WG8
	/6HUFBRN3YIDAyj0kXFEI+m6JWdUit7qwwkLyy8WsL/cZZj3lPVe5PgdAip72Z+9i5DFANF2cAo
	WPDFZec/1x3BXMdMfBmRN29+3u8ENK6R7+7VR5qQbLJxGDamyDvFYXhu7WmCpXzpjWaNm8CXGaw
	3REXmlnyW1pA261f+iPrwRXrdFXy8T8ojt+6sCCzGpfrl4nu9cd4n7ffrZeb1j+CnVv/DBLPIiW
	YQU/dQ1ipOeBDXx+wT8w9uvgvdUUkwIDmp38Ntt+WsWKM1cFE+1gZstMHLXCkEVSjO0Vo91TCjM
	N/hS7nvw6sgG3Rh2WYSCN5v2X2KZcRNORbLsDk7cTKiPMQrV0msv3CPwOuR3ZdklCU6q77qMzr5
	nYgsJybqKK3anGQ0ksY9MM9jM6OuD82dSUy3DK/YG35OgW69x0ZmpjqGY=
X-Received: by 2002:a5d:6603:0:b0:4a8:dbbd:69ab with SMTP id
 ffacd0b85a97d-4e33f31677emr3254914f8f.27.1796990076886; Fri, 11 Dec 2026
 03:54:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261027234615.503835-1-heinrich.schuchardt@canonical.com>
In-Reply-To: <20261027234615.503835-1-heinrich.schuchardt@canonical.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 11 Dec 2026 17:24:25 +0530
X-Gm-Features: Aa3M54otRxDUr66UCaAZfinqMoo4Facupuyfr4Glzphrn2P4NcDjmwHXmSUjabY
Message-ID: <CAAhSdy3VLSidecX5yuDk1tu8zAHpFwTX4EpqkyQjnFO8vH2GWg@mail.gmail.com>
Subject: Re: [PATCH 1/1] sbi_domain: correct loops in sanitize_domain()
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Atish Patra <atishp@atishpatra.org>, opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_035439_053844_4A4131AA 
X-CRM114-Status: GOOD (  17.56  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBPY3QgMjgsIDIwMjYgYXQgNToxNuKAr0FNIEhlaW5yaWNoIFNjaHVjaGFyZHQKPGhl
aW5yaWNoLnNjaHVjaGFyZHRAY2Fub25pY2FsLmNvbT4gd3JvdGU6Cj4KPiBJZiBzYmlfZG9tYWlu
X3VzZWRfbWVtcmVnaW9ucygpIHdlcmUgdG8gcmV0dXJuIDAsIChjb3VudCAtIDEpIHdvdWxkCj4g
ZXZhbHVhdGUgdG8gVUlOVF9NQVggYW5kIGEgYnVmZmVyIG92ZXJydW4gd291bGQgb2NjdXIuCj4K
PiBXZSBkb24ndCBleHBlY3QgdGhpcyB0byBoYXBwZW4uIEJ1dCB3ZSBzaG91bGQgYmUgcHJ1ZGVu
dCBpbiBvdXIgY29kZS4KPgo+IEFkZHJlc3Nlcy1Db3Zlcml0eS1JRDogMTY4MDc5NiAoIklsbGVn
YWwgYWRkcmVzcyBjb21wdXRhdGlvbiIpCj4gU2lnbmVkLW9mZi1ieTogSGVpbnJpY2ggU2NodWNo
YXJkdCA8aGVpbnJpY2guc2NodWNoYXJkdEBjYW5vbmljYWwuY29tPgoKTEdUTS4KClJldmlld2Vk
LWJ5OiBBbnVwIFBhdGVsIDxhbnVwQGJyYWluZmF1bHQub3JnPgoKQXBwbGllZCB0aGlzIHBhdGNo
IHRvIHRoZSByaXNjdi9vcGVuc2JpIHJlcG8uCgpUaGFua3MsCkFudXAKCj4gLS0tCj4gIGxpYi9z
Ymkvc2JpX2RvbWFpbi5jIHwgNCArKy0tCj4gIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMo
KyksIDIgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvbGliL3NiaS9zYmlfZG9tYWluLmMg
Yi9saWIvc2JpL3NiaV9kb21haW4uYwo+IGluZGV4IDQyZmU1NjMyLi43MzY4NmRhMyAxMDA2NDQK
PiAtLS0gYS9saWIvc2JpL3NiaV9kb21haW4uYwo+ICsrKyBiL2xpYi9zYmkvc2JpX2RvbWFpbi5j
Cj4gQEAgLTQ5Myw3ICs0OTMsNyBAQCBzdGF0aWMgaW50IHNhbml0aXplX2RvbWFpbihzdHJ1Y3Qg
c2JpX2RvbWFpbiAqZG9tKQo+ICAgICAgICAgfQo+Cj4gICAgICAgICAvKiBTb3J0IHRoZSBtZW1v
cnkgcmVnaW9ucyAqLwo+IC0gICAgICAgZm9yIChpID0gMDsgaSA8IChjb3VudCAtIDEpOyBpKysp
IHsKPiArICAgICAgIGZvciAoaSA9IDA7IGkgKyAxIDwgY291bnQ7IGkrKykgewo+ICAgICAgICAg
ICAgICAgICByZWcgPSAmZG9tLT5yZWdpb25zW2ldOwo+ICAgICAgICAgICAgICAgICBmb3IgKGog
PSBpICsgMTsgaiA8IGNvdW50OyBqKyspIHsKPiAgICAgICAgICAgICAgICAgICAgICAgICByZWcx
ID0gJmRvbS0+cmVnaW9uc1tqXTsKPiBAQCAtNTA2LDcgKzUwNiw3IEBAIHN0YXRpYyBpbnQgc2Fu
aXRpemVfZG9tYWluKHN0cnVjdCBzYmlfZG9tYWluICpkb20pCj4gICAgICAgICB9Cj4KPiAgICAg
ICAgIC8qIFJlbW92ZSBjb3ZlcmVkIHJlZ2lvbnMgKi8KPiAtICAgICAgIGZvciAoaSA9IDA7IGkg
PCAoY291bnQgLSAxKTspIHsKPiArICAgICAgIGZvciAoaSA9IDA7IGkgKyAxIDwgY291bnQ7KSB7
Cj4gICAgICAgICAgICAgICAgIGlzX2NvdmVyZWQgPSBmYWxzZTsKPiAgICAgICAgICAgICAgICAg
cmVnID0gJmRvbS0+cmVnaW9uc1tpXTsKPgo+IC0tCj4gMi41My4wCj4KCi0tIApvcGVuc2JpIG1h
aWxpbmcgbGlzdApvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCg==
