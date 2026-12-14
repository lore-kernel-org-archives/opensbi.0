Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987D0606A327
	for <opensbi@archiver.kernel.org>; Mon, 14 Dec 2026 16:54:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UjPCYInT;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VoXhQk1n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=V8L86jgFkz8T9LFDOEIBJeWjO4k98pwOGum4C4P+iZE=; b=UjPCYInTWGbdKAF2Us65HsEQH9
	lvBH0KkVqLwXGrAo7HHQhMka4Vx2lNU6MLvl7h9ae+vz0PpaFXXp+hcD5BWtQzNqr2QX6LNZ/Nuhg
	BREQEzaHwlIrr1kA9o53fN0J+Q/N3ZiAciw/F8zgrsaY8F/jpRdW8lf57xxQ8gQ+uK2Ekd5HQtg56
	zpnG8eSNeYkU6tMVwtRdN0c66F9MG7oPtKS5ZktgUz+FMhWwbzCImWqCRHLhSisdTN7+j/HtRg9uD
	pYcu1/TVMdGyoo7evSxwvfgQq6Hd06Pzm4Xed6jvcaMXEYnDiEFAd54kIXIdLqqtovnvasqoM7qwm
	5OTAc8qw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9K8-00000008I0l-0MFO;
	Mon, 14 Dec 2026 16:54:52 +0000
Received: from out-154.mta0.migadu.com ([2001:41d0:1004:224b::9a] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9K5-00000008Hye-28Er
	for opensbi@lists.infradead.org;
	Mon, 14 Dec 2026 16:54:50 +0000
X-Envelope-To: opensbi@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=vpgRCyKHtMo4yE4NKSGlNt1bTfMNVpHyo3IT8VOdYo0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797267287; v=1; x=1797872087;
 b=VoXhQk1nLl7bwcpm2vZWZwgi9Oy4c2sEipKXrsl98ucCzvIZh9BNPrOC1yKC2XgwtSMOF8Ht
 hxi2gZHk6j8zsDVRHXi0M7MG617rg5chxEVb/3IJ92uE5ENzQEusowG9BMtsgJs6BrRuyEvlHtY
 NUp7j2zlDch5aUbOwSXD/w0Q=
X-Envelope-To: opensbi@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 6cd45ab7a188cde0;
	Mon, 14 Dec 2026 16:54:46 +0000
X-Mizu-Trace-ID: 6cd45ab7a188cde0
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: opensbi@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Anup Patel <anup@brainfault.org>
Subject: [PATCH 1/2] lib: sbi: sse: Check sbi_hart_protection_temp_map_range() return value
Date: Mon, 14 Dec 2026 17:54:30 +0100
Message-ID: <20261214165436.111932-2-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214165436.111932-1-clement.leger@linux.dev>
References: <20261214165436.111932-1-clement.leger@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_085449_783103_EC8410AF 
X-CRM114-Status: UNSURE (   9.24  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rm9yIHNvbWUgcmVhc29uLCBzYmlfaGFydF9wcm90ZWN0aW9uX3RlbXBfbWFwX3JhbmdlKCkgcmV0
dXJuIHZhbHVlIGlzbid0CmNoZWNrZWQgaW4gdGhlIFNTRSB3cml0ZS9yZWFkIGF0dHJzIGZ1bmN0
aW9ucy4gVmVyaWZ5IHRoZSByZXR1cm4gdmFsdWUKc28gdGhhdCBhbnkgaW52YWxpZCByZWFkL3dy
aXRlIGFyZWEgZ2l2ZW4gdG8gdGhlc2UgY2FsbHMgZmFpbHMgd2l0aApTQklfRUlOVkFMSURfQURE
Ui4gVGhpcyBjb3VsZCBoYXBwZW4gYnkgcGFzc2luZyBzb21lIG1lbW9yeSBhcmVhCnN0cmFkZGxp
bmcgb3ZlciBib3VuZGFyaWVzIGFuZCByZXF1ZXN0aW5nIG11bHRpcGxlIGF0dHJpYnV0ZXMgdG8g
YmUKcmVhZC93cml0dGVuLgoKU2lnbmVkLW9mZi1ieTogQ2zDqW1lbnQgTMOpZ2VyIDxjbGVtZW50
LmxlZ2VyQGxpbnV4LmRldj4KLS0tCiBsaWIvc2JpL3NiaV9zc2UuYyB8IDEyICsrKysrKysrKyst
LQogMSBmaWxlIGNoYW5nZWQsIDEwIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZm
IC0tZ2l0IGEvbGliL3NiaS9zYmlfc3NlLmMgYi9saWIvc2JpL3NiaV9zc2UuYwppbmRleCA3Njdl
YTEyOC4uMDQyMjE4YWMgMTAwNjQ0Ci0tLSBhL2xpYi9zYmkvc2JpX3NzZS5jCisrKyBiL2xpYi9z
Ymkvc2JpX3NzZS5jCkBAIC0xMDIyLDcgKzEwMjIsMTIgQEAgaW50IHNiaV9zc2VfcmVhZF9hdHRy
cyh1aW50MzJfdCBldmVudF9pZCwgdWludDMyX3QgYmFzZV9hdHRyX2lkLAogCWlmIChyZXQpCiAJ
CXJldHVybiByZXQ7CiAKLQlzYmlfaGFydF9wcm90ZWN0aW9uX3RlbXBfbWFwX3JhbmdlKG91dHB1
dF9waHlzX2xvLCBzaXplb2YodW5zaWduZWQgbG9uZykgKiBhdHRyX2NvdW50KTsKKwlyZXQgPSBz
YmlfaGFydF9wcm90ZWN0aW9uX3RlbXBfbWFwX3JhbmdlKG91dHB1dF9waHlzX2xvLAorCQkJCQkJ
c2l6ZW9mKHVuc2lnbmVkIGxvbmcpICogYXR0cl9jb3VudCk7CisJaWYgKHJldCkgeworCQlzc2Vf
ZXZlbnRfcHV0KGUpOworCQlyZXR1cm4gU0JJX0VJTlZBTElEX0FERFI7CisJfQogCiAJLyoKIAkg
KiBDb3B5IGFsbCBhdHRyaWJ1dGVzIGF0IG9uY2Ugc2luY2Ugc3RydWN0IHNzZV9ldmVudF9hdHRy
cyBpcyBtYXRjaGluZwpAQCAtMTA1MCw3ICsxMDU1LDEwIEBAIHN0YXRpYyBpbnQgc3NlX3dyaXRl
X2F0dHJzKHN0cnVjdCBzYmlfc3NlX2V2ZW50ICplLCB1aW50MzJfdCBiYXNlX2F0dHJfaWQsCiAJ
dWludDMyX3QgaWQsIGVuZF9pZCA9IGJhc2VfYXR0cl9pZCArIGF0dHJfY291bnQ7CiAJdW5zaWdu
ZWQgbG9uZyAqYXR0cnMgPSAodW5zaWduZWQgbG9uZyAqKWlucHV0X3BoeXM7CiAKLQlzYmlfaGFy
dF9wcm90ZWN0aW9uX3RlbXBfbWFwX3JhbmdlKGlucHV0X3BoeXMsIHNpemVvZih1bnNpZ25lZCBs
b25nKSAqIGF0dHJfY291bnQpOworCXJldCA9IHNiaV9oYXJ0X3Byb3RlY3Rpb25fdGVtcF9tYXBf
cmFuZ2UoaW5wdXRfcGh5cywKKwkJCQkJCXNpemVvZih1bnNpZ25lZCBsb25nKSAqIGF0dHJfY291
bnQpOworCWlmIChyZXQpCisJCXJldHVybiBTQklfRUlOVkFMSURfQUREUjsKIAogCWZvciAoaWQg
PSBiYXNlX2F0dHJfaWQ7IGlkIDwgZW5kX2lkOyBpZCsrKSB7CiAJCXZhbCA9IGF0dHJzW2F0dHIr
K107Ci0tIAoyLjU1LjAKCgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0cy5p
bmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8v
b3BlbnNiaQo=
