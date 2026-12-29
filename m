Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C63606A31F
	for <opensbi@archiver.kernel.org>; Tue, 29 Dec 2026 09:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3NUzMxpJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j4+672RF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=129h3ZlgsHH5Aza93+i9nOiEHEWV9nSAAgf7aDnM0OA=; b=3NUzMxpJViIlJh3CYlDS5Graie
	tQ2T+aJX+MxhmVnk+hF3kMI3xqmkSwS2eqOQh2zXn+mC8UNtTGh3nKvIWkQPTVznzZzTRUXtMy1X/
	vS3/WbtadYWuuuqeAFaSFOtVyUylOwtKRIwlBJ3L4Y8SCw8FrlsIxcrMFrRYhUF/ncsvNeMNNTIK7
	33jWGLhoyfUvNabu5bE4R2+WZtnLQbC86HPFtmq1Y503he95zMnt8ADs3Qabkhiz2disrhROyhHYK
	SxGmyMe9JmORuVFxanlIpg6XAGFYCpigLaDYz76Uvlw68k8YJqyZ09eF1hKly8J/sgqgTD04+T5vj
	CwV6gDWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTQg-00000003iFx-0aEO;
	Tue, 29 Dec 2026 09:23:38 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTQd-00000003iFT-21n0
	for opensbi@lists.infradead.org;
	Tue, 29 Dec 2026 09:23:36 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so4782442f8f.3
        for <opensbi@lists.infradead.org>; Tue, 29 Dec 2026 01:23:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798536213; x=1799141013; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GAqVxUe2OyDUmPIKkgqbCQXg2aKkR4bdcssIbnWnQr0=;
        b=j4+672RFQ11om26ZgkGNnAuSqXbpxi9GoOYb4YI4zyrrncikmDGo9MDtHY0/Vqfg9G
         exkoJHUQlrc80Q3b1/wrnnhVWmurYo3c1oopCjrrLI4S6opuwhHPlAl24iBiFEUp9JHp
         fQY3Io++w/DZ/pFXwe7RqFC5yqXYjG9Wck4Kh/d6lBX5rsG73Whf5pshlIafUTZkfxr6
         Q6NMY8BZVEQ7Qt4zRqiezYA6EjMEpONOyM4rTv6j99FdJcfdrhLQjv196NiTTcNOju/P
         JneVrV2VDGRYcO3KK4gAMunrCrk4fKJXSuT/nP6Vu8Q+Ez6wcQg2+FMuZwGXInbWC8WT
         l9aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798536213; x=1799141013;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GAqVxUe2OyDUmPIKkgqbCQXg2aKkR4bdcssIbnWnQr0=;
        b=EdXcGJAiYPD6kC5Tv4z3hmWMrP8uukMVam0Qh+7qTHTzQWyVC5hodiIXeLuzy+WKJU
         8RP7aoOgVnTfXTnLTZsjN1BdbwAEy4811Nd3ziPI/D/apeQYQyKWq5kqqpR88nANWJmw
         9O6X4BvcD9lN9cJTS6MyKIhtBrUlxnn25yH6BvAjAeR5o5E3qNpdT9aBAR8Cid+t+3ve
         UK0y5xkq+bqhYWwaBj+A8uXefhDfuyCjzeluO/M1DQZ7eiGs7351e7/7DsLmQyoRfjbO
         nU22LjzAVgvRVDAqpi7vHUGzn7wyW7j8h/cRnUV82K+ASPnD8Qzc4B9YbqIKdprb+ViO
         4lKQ==
X-Gm-Message-State: AB4q+uFxY7XAUQjdAP7OnlcNOBgn05r7IROmbxTYmfPZnOc7xs75e/AS
	sXHPgp7kjTjhAoSOa4dkeFBMeWKNh2AXt6rOf7OECUdcVqAl+WhnmoLX4v89BWIQ
X-Gm-Gg: AZFdTZcYZdBLmcwCAFeekP84ulm+Meus6NiQeZFJWADYIvKWsHok7g0qbOGPlmwdKER
	evHZiTn9qqnXD53E+4OII0v47k7recWCRCjAI4uGolfv/gnBke5GeGXiSIvDnzxc7cCrZRM8tGk
	VqHEJJmP+6jsv86eJN3mkd9RNFBHm/ejjriJIq7qzcbGmuZgn0w0sEvpagsRYkPCD0NUYsOLq5w
	4hr5Dj0sBnQy7YnjIgJW8AYj1KCYgU5VreOMebBoB+45pUfO3amzPzIY4B+wx379VBnsLebo1/u
	7A/wmq8UAW+aTem4bU1eJdfo4UzQXecYx94z3EMJ+gZ3eYuz93g9KQ7MDEJxFLbqZZvwuhb7NSw
	UUPD54pbU0+d21jAdPXtvzMI3S9s9GHg7iTFYz0jLEaTX7/9Ko+l/qQp0wrAP4cHQqzgpDqwmh5
	TFpmi+PEGol2Hg97/FUF0oZZZLnOr4IAjbGW8AiWKQH3zhtwDFzNzLQernC3I2zBTYzTflrhxRw
	7OCdp/5X+RP9Qu6ZFXYjW5IO2jr69Q9S4Wufm0gWV59ha4/aUThHv7JeWYhYDwKMevTwLrVqizD
	KBxzNSj0RPAVLAndn3Eo3Vaf3WLhbgr6j/8V80xGFM9PGOdTfbAYgBRANdvpN7bkF1mAT9ctKR6
	nNr7/giLQk3BeCM8d9ZDIl7sDcPbMKyZYzeBAXVw+D6c3vyjB+Ig6CQ==
X-Received: by 2002:a05:600c:4f88:b0:4bf:3c2f:a18c with SMTP id 5b1f17b1804b1-4bf3c2fab1fmr53413545e9.14.1798536213132;
        Tue, 29 Dec 2026 01:23:33 -0800 (PST)
Received: from jp-linux.Home ([2001:8a0:f59c:a900:e459:21cc:55b5:a159])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm336729445e9.1.2026.12.29.01.23.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:23:31 -0800 (PST)
From: =?UTF-8?q?Jo=C3=A3o=20Peixoto?= <joaopeixotooficial@gmail.com>
To: opensbi@lists.infradead.org
Cc: Dave Patel <dave.patel@riscstar.com>
Subject: [PATCH] lib: sbi: Enable VS before reading vlenb in sbi_vector_context_size()
Date: Tue, 29 Dec 2026 09:23:14 +0000
Message-ID: <opensbi-vlenb-m1-0-4aa1ddbae671@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_012335_540487_3BCE80DB 
X-CRM114-Status: GOOD (  14.72  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIHZsZW5iIENTUiBjYW4gb25seSBiZSByZWFkIHdoZW4gbXN0YXR1cy5WUyBpcyBub3QgT2Zm
LgpzYmlfdmVjdG9yX3NhdmUoKSBhbmQgc2JpX3ZlY3Rvcl9yZXN0b3JlKCkgYWxyZWFkeSBlbmFi
bGUgVlMgZmlyc3QsCnNiaV92ZWN0b3JfY29udGV4dF9zaXplKCkgZG9lcyBub3QuCgpoYXJ0X2Nv
bnRleHRfaW5pdCgpIGNhbGxzIGl0IG9uIHRoZSBmaXJzdCBkb21haW4gc3dpdGNoIG9mIGEgaGFy
dCwgd2l0aAptc3RhdHVzLlZTIGFzIHRoZSBkb21haW4gbGVmdCBpdC4gSWYgdGhhdCBkb21haW4g
aGFzIHR1cm5lZCBWIG9mZiwgdGhlCnJlYWQgdHJhcHMgaW4gTS1tb2RlIGFuZCB0aGUgaGFydCBz
dG9wczoKCiAgc3lzdGVtX29wY29kZV9pbnNuOiBGYWlsZWQgdG8gYWNjZXNzIENTUiAweGMyMiBm
cm9tIE0tbW9kZQoKRW5hYmxlIFZTIGFyb3VuZCB0aGUgcmVhZCwgYXMgdGhlIHNhdmUgYW5kIHJl
c3RvcmUgZnVuY3Rpb25zIGRvLgoKU2VlbiBvbiBhIFNwYWNlbWlUIEszLCB3aXRoIE9QLVRFRSBp
biBhIHNlY29uZCBkb21haW4gdHVybmluZyBWIG9mZiBvbgppdHMgaGFydHMgYmVmb3JlIHRoZWly
IGZpcnN0IHJldHVybi4KCkZpeGVzOiAyMTQ2MTE1NmRhMmIgKCJsaWI6IHNiaTogQWRkIFJJU0Mt
ViB2ZWN0b3IgY29udGV4dCBzYXZlL3Jlc3RvcmUgc3VwcG9ydCIpClNpZ25lZC1vZmYtYnk6IEpv
w6NvIFBlaXhvdG8gPGpvYW9wZWl4b3Rvb2ZpY2lhbEBnbWFpbC5jb20+Ci0tLQpUaGlzIGlzIEdp
dEh1YiBQUiAjNDQ0IHJlYmFzZWQgb24gbWFzdGVyLCBzYW1lIGNvZGUuCgpUZXN0ZWQgd2l0aCBP
UC1URUUgT1MgbWFzdGVyIGluIGEgc2Vjb25kIGRvbWFpbiwgaXRzIHZlY3RvciBzdXBwb3J0IG9u
OgoKLSBRRU1VIHZpcnQsIDIgaGFydHMsIG9uIHRoaXMgYmFzZTogd2l0aG91dCB0aGUgcGF0Y2gg
Ym90aCBoYXJ0cyBzdG9wIGF0CiAgdGhlIHZsZW5iIHJlYWQgb24gdGhlaXIgZmlyc3QgcmV0dXJu
IGZyb20gT1AtVEVFLiBXaXRoIGl0LCBVLUJvb3QgYW5kCiAgTGludXggYm9vdCB0byB0aGUgbG9n
aW4gcHJvbXB0LiBBIGJvb3Qgd2l0aG91dCBWIGluIHRoZSBDUFUgYW5kIGluCiAgT1AtVEVFIE9T
IGlzIGZpbmUgdG9vLgotIFNwYWNlbWlUIEszIENvTTI2MCwgT1AtVEVFIE9TIG9uIDggb2YgdGhl
IDE2IGhhcnRzLCBvbiBjMWY5OTJmMmMwODg6CiAgc2FtZSBzdG9wIG9uIGFsbCA4IHdpdGhvdXQg
dGhlIHBhdGNoLCB3aXRoIGl0IG5vbmUgb2YgdGhlbSB0cmFwcyBhbmQKICBVLUJvb3Qgc3RhcnRz
LgoKQm90aCBydW5zIGhhdmUgYSBsb2NhbCBoYWNrIHNvIE9QLVRFRSBPUyBjYW4gcmV0dXJuIHRv
IHRoZSBmaXJtd2FyZSwgYW5kCnRoZSBLMyBvbmUgYWxzbyBhIGJpZ2dlciBPcGVuU0JJIGhlYXAu
IE9QLVRFRSBpcyBub3QgY2FsbGVkIGFmdGVyIGl0cwppbml0IGhlcmUsIHNvIHRoaXMgZG9uJ3Qg
dGVzdCB0aGUgc2F2ZSBhbmQgcmVzdG9yZSBvZiBhIGxpdmUgdmVjdG9yCnN0YXRlLgoKIGxpYi9z
Ymkvc2JpX3ZlY3Rvci5jIHwgOSArKysrKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCA4IGluc2VydGlv
bnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9saWIvc2JpL3NiaV92ZWN0b3IuYyBi
L2xpYi9zYmkvc2JpX3ZlY3Rvci5jCmluZGV4IDUzYzJlNWE3Li4zZDQyNTE1NyAxMDA2NDQKLS0t
IGEvbGliL3NiaS9zYmlfdmVjdG9yLmMKKysrIGIvbGliL3NiaS9zYmlfdmVjdG9yLmMKQEAgLTE2
LDcgKzE2LDE0IEBACiAKIHNpemVfdCBzYmlfdmVjdG9yX2NvbnRleHRfc2l6ZSh2b2lkKQogewot
CXJldHVybiBzaXplb2Yoc3RydWN0IHNiaV92ZWN0b3JfY29udGV4dCkgKyAoMzIgKiBjc3JfcmVh
ZChDU1JfVkxFTkIpKTsKKwl1bnNpZ25lZCBsb25nIHZsZW5iLCBtc3RhdHVzX29yaWc7CisKKwkv
KiB2bGVuYiBpcyBvbmx5IGFjY2Vzc2libGUgd2l0aCBWUyBlbmFibGVkICovCisJbXN0YXR1c19v
cmlnID0gY3NyX3JlYWRfc2V0KENTUl9NU1RBVFVTLCBNU1RBVFVTX1ZTKTsKKwl2bGVuYiA9IGNz
cl9yZWFkKENTUl9WTEVOQik7CisJY3NyX3dyaXRlKENTUl9NU1RBVFVTLCBtc3RhdHVzX29yaWcp
OworCisJcmV0dXJuIHNpemVvZihzdHJ1Y3Qgc2JpX3ZlY3Rvcl9jb250ZXh0KSArICgzMiAqIHZs
ZW5iKTsKIH0KIAogdm9pZCBzYmlfdmVjdG9yX3NhdmUoc3RydWN0IHNiaV92ZWN0b3JfY29udGV4
dCAqZHN0KQoKYmFzZS1jb21taXQ6IDM0NDBjMmQ2ZDRmOWU5N2EwYzc1NWQzOTgzOWM4OGFhNDFm
YTJmZTcKCi0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5v
cmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCg==
