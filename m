Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C00606A31A
	for <opensbi@archiver.kernel.org>; Sat, 12 Dec 2026 02:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ilEUhwAV;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=rX4OS1eI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Fah/s9h7FSa6gk2DZleGqEiXVvvN00OHORPnUMZffeU=; b=ilEUhwAVOavOv0e3wthz5Wexo0
	aQebeB8jWBQfnhOzit5VnM9OJMKlz1kfD37B29xynOWT/In1EpEp8rkU/LC9FhMoY2wo0VgnTBFkL
	ACRa6PnDu4M3Ik3aoWbpfqMvaLqluJrVNmGo1rFPvvi6uKlCOtUzafAkdpBjn7ZMkJI/qGEXGyot7
	OVAkOMeocFRv2yC9YeVJKTfe2L0UHZOcO5TBGXh2/rwd2VtpePn6NyVDTnBp5Ddz5fIQhN6hncVpl
	hQ+lYGKHTV/xWfpbvBe6cUwpLraTm8GC8vhI97omzdoq1bgdUr3ftr4W+bll1Q24INWjrU3s2uEvh
	W5eCFWAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcCqy-00000002Kks-3LoZ;
	Sat, 12 Dec 2026 02:28:52 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcCqw-00000002KkK-0kSi
	for opensbi@lists.infradead.org;
	Sat, 12 Dec 2026 02:28:51 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-492690dd5daso1087503f8f.1
        for <opensbi@lists.infradead.org>; Fri, 11 Dec 2026 18:28:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797042528; cv=none;
        d=google.com; s=arc-20260327;
        b=OwKFZ/H7cTC3bEgUCGCWBbQXgG1kZMnbzQQvZlkZdDdWbtauWLRdeXpDbzdJ4PTPF6
         kRXexGjGvNPXuG9LNyzoaRfSk0BvLCAvlMUOS3nW3miZt3umCg2XSQoItTk0W1lc5ZMg
         QEsYnNoCF5yyi/EMN23tR56Smu3QbIbzi/tDMdCrCzEG4tgLPRWAVWUfgL0EbVUJMlhr
         +GYVcUtq0O0edpIY7FpoPyNYlQ3sYfkRXlXB2OBUzW11xFYHRGs30JLFbN6WiCPVYQ1+
         1Y4fGgv+UbCJlXc9KTbo9tTZU9kCiE3dH9iQIGMIqzCAySY/U3ham/m3bAQSpA23lHJm
         MtOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uxNNYhrKW5V18Wd+Zc8UKCuYA4eVjtDobOpJlDgQqqg=;
        fh=CzreSZIYKyZ+3+Qr6UpkvFDFwTuL7IZLOIf66lxV6Wo=;
        b=c4FbtWUhvzWvyuZ1A0VVBoR3pxZIdGD7zIgvFFKl5nfvBU6MzLMNv640ioqvfCzmGr
         yndoIp+Ec0mLJVERtdQ65pj2MvnY0ZzjTuWT2UZvexb94SzKp+Lrnv5yqOpuN8ba5K85
         AcGkqQ2EOrwcBg1peKfZFFVisSsHmsDIDZG1F3QIZ9Gy1Uze4JdQN1Yhj+V7hzzL78Cb
         MvAuoyp8MB3WkllKWmEKDA3UuNzMzXycGEDg1SQavhnM6EAHXCyMAMBwMs7kzkqWVgXZ
         bWR8IjBhC7Ifd5opB4tTIbhSs23R2X1XK4AcgAe8AJUlpNqU2DFglvngsdFjIkUOqiVP
         kCzQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797042528; x=1797647328; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uxNNYhrKW5V18Wd+Zc8UKCuYA4eVjtDobOpJlDgQqqg=;
        b=rX4OS1eIFvBSYIgXAjp42VXgj38Sn8xt4+/VVG69AogerNzn92YqgqMCwQjdhwKh3N
         nxaMmxWH5iO6UoJ9FVE7kpKoDNNFBmgoagcM2db0Ol98kzERNCcP+67fg0K+3u2qWNDs
         /qpxTst0P2pqBuaRXAkgsUSqmFTovOVVkPI2kxqdDeJjbxuhuYu1yJ8eCtdf9oOAJiLe
         WCCJzwNvprZmV62oq7DN7ldwYZ86Tp8GgT4uIWZTjI8U3iJY15m4Ulzz9RrPjlKKYIMX
         c9WCJB309sqwyvgiOXzuThMwJ2Ye+CMqJUnQlklZKea3Ve1qAnOUZjsgBfzYLGt5goqR
         1adw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042528; x=1797647328;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uxNNYhrKW5V18Wd+Zc8UKCuYA4eVjtDobOpJlDgQqqg=;
        b=o6WxFqSS3+jJxHR5IysCQm5K3garZD3R1EsuIjT2awPzszeEWoN+orOBmYMoMO1Ucw
         dM7aJ/GkEBDY8NdOkxRyCSKZPJKkfCz8Tq1R4vZLhPxK1/D7Zy9hqweV5KyyoJaUEMLb
         d1i3K1jkz5jF5Re9lZHGvglhBpffscs/AOli7QsDx/06tuTLu4bN7Tjzm7BzG2pq1Pn9
         XpOwwLipy0ZQ6wnMNzzfsjNgiVsvvrbgMD0/deyt/CI12yFa4O3V06Hf7mBGHFkZCtpK
         v3yRzRdd2+u6Z9QX9txTzyoVkoDocIBvL8goplWsfGjCy6g2bJDpLC3mm9DeyT7lfyH7
         n6uQ==
X-Gm-Message-State: AB4q+uGEfV2dYDb/2dAfsYnDk14/vB/dBPIY8UW99iy5xL9f23WsnqAb
	SwxwBp4qjB740sMQqmP9Vt0R3Dyl5gIRpRbcLG8fUkgDJoZNHtBK/v0LYYl7RCt4Y578iVmKD2U
	3d107JdCdY/j5/u3R8gRUbSgXRYg3BdzJObVNhVyidA==
X-Gm-Gg: AZFdTZfFCErDFx4BDBuUBuuJHFt8ZFC9KwuBIFfx0KYigO9nyNFFPfrw4cjh36HNHxv
	YGL0AXcDkHbJED/tCf14jew2bT3ceZ/ag6IswEZYlQyFeKnRs5BN3z6fF+qpeBXGdKIVH74RotL
	pT3hqpDIf9nX9/GTOXrQOatgcwTg4+a1bo5jm8tviWKzaHGnygHJqj/EyK5i72ZtZ8Zz9MIIEQw
	psl5uhPS+ZdrCVvyVTtfokYr6deVOvNuanHGxItjpBChWGY7s8ajw9ga7duNF2PeHjvKYed9fYc
	yq8bT/K9SccLY4zEY8S+FgDtj+oL1XzVbLSZ+Bn7Cb7fz54eNshlPGDE0aWZfLRjrqEZ2a3oKCW
	X/xNKlDCKs2CBbqwwNpIunIgc1EDskwMtFpE+vvbuz7FBKzhg3b/Kw9T2AKjLIvg75eF3ab65nq
	AnDqVwOV+enrC6owP/ewJ1dGzujtKsPSUx8lfjb4YZyJDrKgWfVB+4v0Ft
X-Received: by 2002:a05:6000:4513:b0:492:ac00:b3b7 with SMTP id
 ffacd0b85a97d-4e33e88039fmr5879274f8f.27.1797042528197; Fri, 11 Dec 2026
 18:28:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261030030503.334740-1-3499129952@qq.com> <tencent_0AEA017ACBF88617D801E8E95B3D04AC000A@qq.com>
In-Reply-To: <tencent_0AEA017ACBF88617D801E8E95B3D04AC000A@qq.com>
From: Anup Patel <anup@brainfault.org>
Date: Sat, 12 Dec 2026 07:58:29 +0530
X-Gm-Features: Aa3M54qpOYnwiTCJjHHmIX5AedKfvoGtKOkQ__b2W_D-SYCGkC6IFkDZOunxL2Y
Message-ID: <CAAhSdy13QcOG08xXg8A1Aq8XpvQvq7eNaVky+=KHyD+3RhDRFg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] lib: sbi_ecall_hsm: Reject oversized hart IDs
To: Shibo Zhu <3499129952@qq.com>
Cc: opensbi@lists.infradead.org, atish.patra@linux.dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_182850_262961_EB364E53 
X-CRM114-Status: GOOD (  15.26  )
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

T24gRnJpLCBPY3QgMzAsIDIwMjYgYXQgODozNuKAr0FNIFNoaWJvIFpodSA8MzQ5OTEyOTk1MkBx
cS5jb20+IHdyb3RlOgo+Cj4gVGhlIEhTTSBTQkkgaW50ZXJmYWNlIHBhc3NlcyBoYXJ0IElEcyBp
biBYTEVOLXdpZGUgcmVnaXN0ZXJzLCB3aGlsZQo+IE9wZW5TQkkncyBpbnRlcm5hbCBIU00gQVBJ
cyB1c2UgdTMyIGhhcnQgSURzLiBPbiBSVjY0LCB2YWx1ZXMgd2l0aCB1cHBlcgo+IDMyIGJpdHMg
c2V0IGFyZSB0cnVuY2F0ZWQgYmVmb3JlIHZhbGlkYXRpb24gYW5kIGNhbiBhbGlhcyBhIHZhbGlk
IGhhcnQuCj4KPiBSZWplY3Qgb3ZlcnNpemVkIHRhcmdldCBoYXJ0IElEcyBhdCB0aGUgZWNhbGwg
Ym91bmRhcnkgZm9yIEhBUlRfU1RBUlQgYW5kCj4gSEFSVF9HRVRfU1RBVFVTLiBSVjMyIGJlaGF2
aW9yIGlzIHVuY2hhbmdlZC4KPgo+IEZpeGVzOiBlM2Y2OWZjMWU5MzQgKCJsaWI6IEltcGxlbWVu
dCBIYXJ0IFN0YXRlIE1hbmFnZW1lbnQgKEhTTSkgU0JJIGV4dGVuc2lvbiIpCj4gU2lnbmVkLW9m
Zi1ieTogU2hpYm8gWmh1IDwzNDk5MTI5OTUyQHFxLmNvbT4KCkxHVE0uCgpSZXZpZXdlZC1ieTog
QW51cCBQYXRlbCA8YW51cEBicmFpbmZhdWx0Lm9yZz4KCkFwcGxpZWQgdGhpcyBwYXRjaCB0byB0
aGUgcmlzY3Yvb3BlbnNiaSByZXBvLgoKVGhhbmtzLApBbnVwCgoKPiAtLS0KPiAgbGliL3NiaS9z
YmlfZWNhbGxfaHNtLmMgfCA1ICsrKysrCj4gIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMo
KykKPgo+IGRpZmYgLS1naXQgYS9saWIvc2JpL3NiaV9lY2FsbF9oc20uYyBiL2xpYi9zYmkvc2Jp
X2VjYWxsX2hzbS5jCj4gaW5kZXggYTZlODNiMDUuLjQwNDU1NWVmIDEwMDY0NAo+IC0tLSBhL2xp
Yi9zYmkvc2JpX2VjYWxsX2hzbS5jCj4gKysrIGIvbGliL3NiaS9zYmlfZWNhbGxfaHNtLmMKPiBA
QCAtMjUsNiArMjUsMTEgQEAgc3RhdGljIGludCBzYmlfZWNhbGxfaHNtX2hhbmRsZXIodW5zaWdu
ZWQgbG9uZyBleHRpZCwgdW5zaWduZWQgbG9uZyBmdW5jaWQsCj4gICAgICAgICB1bG9uZyBzbW9k
ZSA9IChjc3JfcmVhZChDU1JfTVNUQVRVUykgJiBNU1RBVFVTX01QUCkgPj4KPiAgICAgICAgICAg
ICAgICAgICAgICAgICBNU1RBVFVTX01QUF9TSElGVDsKPgo+ICsgICAgICAgaWYgKChmdW5jaWQg
PT0gU0JJX0VYVF9IU01fSEFSVF9TVEFSVCB8fAo+ICsgICAgICAgICAgICBmdW5jaWQgPT0gU0JJ
X0VYVF9IU01fSEFSVF9HRVRfU1RBVFVTKSAmJgo+ICsgICAgICAgICAgICgoKHUzMiktMVUpIDwg
KCh1NjQpcmVncy0+YTApKSkKPiArICAgICAgICAgICAgICAgcmV0dXJuIFNCSV9FSU5WQUw7Cj4g
Kwo+ICAgICAgICAgc3dpdGNoIChmdW5jaWQpIHsKPiAgICAgICAgIGNhc2UgU0JJX0VYVF9IU01f
SEFSVF9TVEFSVDoKPiAgICAgICAgICAgICAgICAgcmV0ID0gc2JpX2hzbV9oYXJ0X3N0YXJ0KHNj
cmF0Y2gsIHNiaV9kb21haW5fdGhpc2hhcnRfcHRyKCksCj4gLS0KPiAyLjQzLjAKPgo+Cj4gLS0K
PiBvcGVuc2JpIG1haWxpbmcgbGlzdAo+IG9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9yZwo+IGh0
dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQoKLS0gCm9w
ZW5zYmkgbWFpbGluZyBsaXN0Cm9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlz
dHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL29wZW5zYmkK
