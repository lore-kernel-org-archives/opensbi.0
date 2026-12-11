Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A25B9606A31A
	for <opensbi@archiver.kernel.org>; Fri, 11 Dec 2026 12:08:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=En6upMKY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=tKe52ZXe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PSnhcT8kBQBFR7L9vuWMHa8Ki+ZvZA18cPd5RA99hOI=; b=En6upMKYm9Cl3sEhx86EhMDW3p
	iowsrd3psFJIjomeSY2dhYJ7OG1oPQ0fI9mYH1fZWpYjo/qSg88MrkzS88P0MbyJYdhUA0WF4e830
	wmGp+eQx+Z4AVhjqgJwOHEFrY59nOGiYFEhkaAEiINpoMoQv8I6JhKwVfn7sDGIJ6ek5G6F12AZHZ
	duWfI+/6cP0xBy2VNDH9UqCuIS/o1Hz5T2NiLKiHzHyt3PoXPiYQ/1B4eeJwMQ4kWVkeW1aAGfft+
	3CxkcNQr7yfZ70Pb88+n6Bw1ykG06cwx0edTkGKYsE5X23HBzMV1c+4LotK+Zu0Pa+zl7GwM3b7SZ
	agZt2EIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzQf-00000000ePB-36hP;
	Fri, 11 Dec 2026 12:08:49 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzQd-00000000eNn-0hPs
	for opensbi@lists.infradead.org;
	Fri, 11 Dec 2026 12:08:48 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so7217565e9.2
        for <opensbi@lists.infradead.org>; Fri, 11 Dec 2026 04:08:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796990925; cv=none;
        d=google.com; s=arc-20260327;
        b=RcUPafRBwY65WOm+blHcVT98kadqkfL/G6vozoAFLqyjcTNbnX6Coiol72HihqT6fb
         2/GZYEeZqo6IfWQ4FL1XjZQI63ruBUB2IwOcUUBOS/7xSOCGoPO/hcowDsKoT0g3lcn6
         KEFRHMYKN5ovzojefZvfCD4dTxiR6phjdimXvkq3nShCRY8inSwWwSAF/bL1r0XFbDvK
         YwQoX5d6OaApsxqKIeziuA0RQogauw6qeeW9B3AOiZZzWqrDSJoXrCKEtRsupr28chsx
         wTRgHcugBhz+nHqel5MF1dbqkVUnmEcCc/Q8WDpbC5O8pz1jQWuq6NepLmjFAtLVLakM
         JWUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vNthEuPoU/Nq6rFLS9qm/18TwNXmF5+VCo0XEuZo6iM=;
        fh=3fJcMSoVqOSMVX+vfcEcBs9GXCJjV2vt8bDSURq+IjU=;
        b=cXD0ICRL8K+2CAb6nzFoYIpZEii69yETJjoMe+6kT8Hd7GZnJWMBWcrYD4KJ7rKZ8X
         jW8+txKhdDEWVVeq5t/ElKC5wlX4kGGdF02tiXf4EkK1io+Pa4glJVcMePo/acpXXRqP
         glePGnuS64UIg8xlJ/BGMK16dyYnWldbO/tNZZsf7d+26QrxK3xRY2DKdyZOcteGBTwF
         gHQ7O90JZyDBSINwFoJehMQjXcqS6vSO08Rd1i9CDOib3/zMXLWhj2hnUqgc1l4ZIy38
         FnTCAChrqwHaWVfTz/CU08MPcOeKB/5XT8jfhF0cgC1aq5R3xPy8W3sCYNfiOMPCwjRj
         JMmg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796990925; x=1797595725; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vNthEuPoU/Nq6rFLS9qm/18TwNXmF5+VCo0XEuZo6iM=;
        b=tKe52ZXe0ExW0P18bvvTikKrDBF/JwMtnlzgbyjFw5eaJPrMi47ry58KeusaE0VMBF
         ZNXUXRmraf9EpBbrxKA/0NKlw6zcMNu9juGbU60lIPoTDqylIlvbXf4ehbgvN1P+74v8
         EgvMEyIw6565F01LXZCN797mZs1hEP/zOVKjSiWfzY9jRhUO0rwHLrmowOSwJ3undde0
         5ulj7bH90ABxsulwA99Cv7nV7Pmjg45aqFVa7Na/KkT2V+xMJ5S/UfSkPbBPEOyEbyDd
         jrWnddwokqLUb5IrTHB7G4Fo5EJOtZhVuZfDUB34Png2g4ht3QczTe3xhKvvKyLB8jji
         CN8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990925; x=1797595725;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vNthEuPoU/Nq6rFLS9qm/18TwNXmF5+VCo0XEuZo6iM=;
        b=hx0HGvzOvf9pshS8XY3N3nii8JHjhoH7Ph0wsm2/JgR7IU3krbXqcAsF8j7Syi3bo7
         UESd5BtFHKYggDzblkHZA9/iWFE04OrlZs/dFQtrjDIrJyWerikV3xPzKrYGqrMqbgNp
         BRcz7BeSrQPO+4qjuTwM2HBKAkg2b9seJXNe9q48QWUe8fPeQlzDr/XLUB6O/fAeC34V
         g1RRSWUiCjS+Go3hgi1mZYsBc4xIt8f4kHQByOAexV7kqGw2bdDcwT0z6yo0c6ai2fPX
         1rVkCkegw9DxZRKQlqMsLRyOXyKe/17C+QSJtDBKWveKVuodtp8LzvwpsK1Gt1BcRabm
         R5Yg==
X-Forwarded-Encrypted: i=1; AL+hErGmml55Lph0SD1aeh8S/+b3R48zseH9AiN9eZIwB6uD/Wq6Jxihr5LRd1aJEODWF8WfuBtyKiU3@lists.infradead.org
X-Gm-Message-State: APuU4Z+Z2jHs6d7Q3Emue4HCC8hwRa+8+4C1qPW2t7n0VQF8UhaRXxs8
	5jvDEttij/6nY7vmWo2pEqr5Uuuh9bdDYgZih7zFcMvf0CkZgeBc0LLWd12IZz+Ml6l0yNDYCd4
	/AEupmLrrPjzsBMyROw2OSjRnFJzyL8h0k+jiak8xTogXuOedYcCO
X-Gm-Gg: AZFdTZd3aPYlb5bzUCbuXivlOKs0zupUkThdyqFUzew0CwLt1Zdw1PV9jRB7ECw57Yy
	NhpSBT2H0ieR9XgI74rzUuFnJFmb7fKKcBntcVWZzp8PYodFArgpoGjf89ZBGu10Zo7+v90w9/0
	Jaq+1j5dNOAyYFnJ/iUAIKQu+BlEUUD6Z2bJbfRravIf1Ams2JIcKpJOrqVkLBjq15oK4TocWst
	poGMMCmlSeHDYG43GiynqNFvPdM3mkCwyQOUFnoWPXZBnhyCpu337urPa+M6C5Habq9VxdaoIfc
	lojRkOKXisaqhUAnyghMJJ0VzCjP5W/Hf9gELDGNlHfLwOm6bbHpmfqbKphTg7eaFZoQcrnGe1V
	oGKlwGUAcOVr6PMKngAyf9PVLL6GOap6gB23Mfpj+WY76Q0CFLCrAcAx6QGQeZdnwsOESPnlxkB
	ZmyutrsUrwsFKVSiosL8pPeQ/eMrLE709S1Ij9ekzpNwmXsrZLgc2PSFk=
X-Received: by 2002:a05:600c:4688:b0:4bc:2f60:29e3 with SMTP id
 5b1f17b1804b1-4bc2f602a44mr7237085e9.21.1796990925243; Fri, 11 Dec 2026
 04:08:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261028002152.506228-1-heinrich.schuchardt@canonical.com> <ccc05b39-807b-4619-8819-4644133c73f4@canonical.com>
In-Reply-To: <ccc05b39-807b-4619-8819-4644133c73f4@canonical.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 11 Dec 2026 17:38:33 +0530
X-Gm-Features: Aa3M54oa0Dm6lpzuLMuYsgMRSIpHvh9QnqIKTJMrjc4agtrvVbVzXz4zaOeIB5A
Message-ID: <CAAhSdy2m6wrYXobNzeCVCfn5SkigrDLmYKGfegAuJ2TvajNrzw@mail.gmail.com>
Subject: Re: [PATCH 1/1] libfdt: error handling fdt_open_into()
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Atish Patra <atishp@atishpatra.org>, opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_040847_224512_E4D7FB79 
X-CRM114-Status: UNSURE (   9.11  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "opensbi" <opensbi-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSGVpbnJpY2gsCgpPbiBXZWQsIE9jdCAyOCwgMjAyNiBhdCA2OjMz4oCvUE0gSGVpbnJpY2gg
U2NodWNoYXJkdAo8aGVpbnJpY2guc2NodWNoYXJkdEBjYW5vbmljYWwuY29tPiB3cm90ZToKPgo+
IE9uIDEwLzI4LzI2IDAxOjIxLCBIZWlucmljaCBTY2h1Y2hhcmR0IHdyb3RlOgo+ID4gZmR0X251
bV9tZW1fcnN2KCkgbWF5IHJldHVybiAtRkRUX0VSUl9UUlVOQ0FURUQuCj4gPgo+ID4gZmR0X29w
ZW5faW50bygpIHNob3VsZCBoYW5kbGUgdGhpcyBlcnJvciBjb25kaXRpb24gaW5zdGVhZCBvZiBi
bGluZGx5Cj4gPiBjb250aW51aW5nLgo+ID4KPiA+IEFkZHJlc3Nlcy1Db3Zlcml0eS1JRDogKCIx
NTk1MDk3IE92ZXJmbG93ZWQgaW50ZWdlciBhcmd1bWVudCIpCj4gPiBGaXhlczogZTJjZTE1Y2Iz
YmU5ICgicGxhdGZvcm06IEFkZCBsaWJmZHQgc3VwcG9ydC4iKQo+ID4gU2lnbmVkLW9mZi1ieTog
SGVpbnJpY2ggU2NodWNoYXJkdCA8aGVpbnJpY2guc2NodWNoYXJkdEBjYW5vbmljYWwuY29tPgo+
Cj4gV2Ugc2hvdWxkIGJldHRlciBhcHBseSB0aGUgdXBzdHJlYW0gZml4IHdoaWNoIGNvcnJlY3Rz
IG1vcmUgaXNzdWVzOgo+Cj4gNDdkN2MwMWJhOGExICgibGliZmR0OiBGaXggYnVncyB3aXRoIHVu
Y2hlY2tlZCB1c2FnZSBvZiBmZHRfbnVtX21lbV9yc3YoKSIpCj4KPiBPciBzaG91bGQgd2UgdXBn
cmFkZSB0aGUgd2hvbGUgb2YgbGliZmR0IHRvIHYxLjguMT8KClllcywgcGxlYXNlIHNlbmQgcGF0
Y2ggdG8gdXBncmFkZSB0aGUgd2hvbGUgb2YgbGliZmR0IHRvIHYxLjguMQoKV2UgYXJlIGNsb3Nl
IHRvIE9wZW5TQkkgdjEuMTAgcmVsZWFzZSBzbyBJIHdvdWxkIGxpa2UgdG8gdGFrZQppdCBhcyBw
YXJ0IG9mIHRoaXMgdXBjb21pbmcgcmVsZWFzZS4KCkFwb2xvZ2llcyBmb3IgdGhlIGRlbGF5ZWQg
cmVzcG9uc2UuCgpSZWdhcmRzLApBbnVwCgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNi
aUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vb3BlbnNiaQo=
