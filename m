Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83FAB606A31A
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 10:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fyGznC/4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ID7SwIdh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:To
	:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jVUBKzHH4t7z0atEwETU+o6bx4Ud/OiBfRuPK5D82es=; b=fyGznC/4DaGk+plc1QnjqMnLf9
	bCFwDtHCgkhqYla4gZLAwpxmZPDH9oxXo5cEvoyZ0h+feILk5bI+6LVibu9XIr7xmCQ5ju2WRhwSC
	gk5QWsXixHFYUYmQcugpxSSA6Pz38IA4G2kRingeQkQZJNdueh9XNGwMl7KLza3hkNxlZaxQxkhOD
	wfkiUVixzCwF4HKxw4cmdbxQBkVK5+azQsnVlgCz4PakQEdJYwIZK0ymeUghzORtU8K4YjfsA+HqI
	Wmw4Nh4b5HV05/HMozUxUfrY4rvwfjI2omKIqb5oXRgD4/P4I66qLcuvLJFcaO0WPTFjl7VejA0eh
	WFdAtXFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxVx-0000000ARst-2KFh;
	Tue, 22 Dec 2026 10:54:41 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxVu-0000000ARrJ-1CxI
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 10:54:39 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso606187f8f.0
        for <opensbi@lists.infradead.org>; Tue, 22 Dec 2026 02:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797936876; x=1798541676; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zq01I1AvoPW3xU9CrT/KADsRJdSPDikx2FMI2sXS9Bg=;
        b=ID7SwIdh86lhGasDKXEvHhbO+n4K6msAIeh80tyXFfQxbQ0jjACc+DjozbniCQZNH9
         oRskmltWYU4AlDPHqQ6yWjjCaLEmoy3KchoAwKvOSJbUwX6evRI8b4F8JfTFGL4LysrP
         LWSPkoBVoCiZJFo770VIhXRWQIhW+jNZLarLUuWwcnc5Zni2x2P+557inoWBTlBhcJL4
         +g6jBj0cE4UKNTk/St/SmPtBvSCJ5w3dRUWETPqk+fjAZQgrKNptSaj1+HyG3a4CzegO
         NEg2sJCcaI0jiRhPSiUEGk23yMWsZLVee6eGLXsTqzsPNoFBz9sx/YXImQNvBc/V7o5T
         oIHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797936876; x=1798541676;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zq01I1AvoPW3xU9CrT/KADsRJdSPDikx2FMI2sXS9Bg=;
        b=yCfONDiboRwJkTK0J9Q0iBbwTZzkMDi7G5iDQOxkhiO/5NW2FGcDZFWURbJ5yqaHzS
         YGUzHejfWPKp5vk/gvBoYMK6AYadMJQVUqDZBGw/iP68o9jatFJNQ1om0WM27NkQMONV
         B5SFom6yd1VYdsFigFOYuJBmMGJYrZD362hx1U280B1xxFfUDqmFxoJemtQt2I2i3AnM
         KJWiTT17S/+OvhYxhO/mBBlDnFkGQ/xrpvaXvooVi9b/EboiIovQwvdlXSBEejF/rHa3
         yRGKMQLKIgfSQckSKwM6xo/17VYWQoqX4ihPJRhHiHJnObjL+LlszCeZ6y3QQUqO/JMM
         TVFg==
X-Gm-Message-State: AB4q+uF1UqWdP4lcF+Nw7Qz/uuJgc1iEb+5BXiBh3ODSXXoYfWJe6Mw6
	rFLsfqL8Py8zxTUPyAmSl7C4yjoNjABRZBezYSCc5dP4qQfIF5IFHXXEWZauj026
X-Gm-Gg: AZFdTZcHd6VbAvEO/pqBlmVSSLU4dFyykIkAfmd3sUFuSPWDo2C7OidbdNFh3EPFETn
	On23X3toFivBJE65dwnYcv3aosC2io3wSlpKVq+Adx2CsAUEhyonCeGPHRAtP4/7d5StVQAQft8
	9qVrb8vSn8szL1NAclneZvyfwQwexKVxXRKdWzIBmPvZHMoaOI9pEWJQeUN/BJY1F0zG2YyGvcJ
	XH0GeTCUhE6zmhl0YNar9T+7xErU/gpe5WCDdJEv5ejFor7M291LAkqzhjaFBgeQhQjDSA0qmsn
	5LXrL6DIm2nSEGQd5CAtXqXWkSjN7bz33Cd/+L/kfoFPQByPWrlXwHotBQuVNzU/M5mSqgbkjA/
	cbwHKXxk0srS8WsFhIWMR2XpjAI5MFuFyPwuMwKbwzJWruS/Q5ZlYR0WpcZyhX5pYey66DP0rSK
	7w9uZFQpxzQWNY9dMQhAsQ+PFvqcmXkCGa+6gmz6Zelk1V62iK7hlErcGsZGVhKFmFH4H3ZWx0Y
	FnNjJOPfjWTbFbAGTlU9GYoIt9WRdSre2jFP9bFX2dPnDShDdGdxS3z5rHrWhTtEMqL/KKkvuQu
	By/cfDHjzipoIw7Q4ptEOavZ8fIQzQK+TfJT6d9Fj7kdgWltqIj3u2Pv+zCEhgZDS7mI7SAPBAo
	8VIt8EwQKEY/dYiH8YIcho2Indxon+wNnJgtf29a7zxD436lyLCPT94ON4BStOd8OEz08S2k=
X-Received: by 2002:a05:600c:8b74:b0:4bd:c248:797a with SMTP id 5b1f17b1804b1-4bdcf88f629mr28986275e9.5.1797936876227;
        Tue, 22 Dec 2026 02:54:36 -0800 (PST)
Received: from jp-linux.tailbfef0e.ts.net ([2001:8a0:f59c:a900:e358:a605:e8a2:230d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm290814435e9.5.2026.12.22.02.54.35
        for <opensbi@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:54:35 -0800 (PST)
From: =?UTF-8?q?Jo=C3=A3o=20Peixoto?= <joaopeixotooficial@gmail.com>
To: opensbi@lists.infradead.org
Subject: [PATCH 1/2] lib: utils/mpxy: Report RPMI v1.0 versions from the RPMI bridge
Date: Tue, 22 Dec 2026 10:54:12 +0000
Message-ID: <opensbi-bridge-m1-0-30071c04ed76@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_025438_362696_0202BCAF 
X-CRM114-Status: GOOD (  12.90  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIFJQTUkgYnJpZGdlIGFuc3dlcnMgUlBNSV9DSEFOTkVMX0FUVFJfUFJPVE9DT0xfVkVSU0lP
TiB3aXRoIDEgYW5kCmhhcyBubyBjYXNlIGZvciBSUE1JX0NIQU5ORUxfQVRUUl9TRVJWSUNFR1JP
VVBfVkVSU0lPTiwgc28gaXRzIE1QWFkKY2hhbm5lbHMgcmVwb3J0IHByb3RvY29sIHZlcnNpb24g
MSBhbmQgc2VydmljZSBncm91cCB2ZXJzaW9uIDAuCgpSUE1JIHYxLjAgKDQuMS42LCA0LjEuOCkg
YW5kIHRoZSBTQkkgdjMuMCBNUFhZIE1TR19QUk9UX1ZFUlNJT04gZW5jb2RlIGEKdmVyc2lvbiBh
cyBtYWpvciBpbiBiaXRzIFszMToxNl0gYW5kIG1pbm9yIGluIFsxNTowXSwgc28gMSByZWFkcyBh
cyAwLjEuCkEgY2xpZW50IHRoYXQgY2hlY2tzIGZvciBSUE1JIHYxLjAgcmVmdXNlcyB0aGVzZSBj
aGFubmVsczogdGhlClJFUVVFU1RfRk9SV0FSRCBkcml2ZXIgcHJvcG9zZWQgZm9yIE9QLVRFRSBP
UyBmYWlscyB0byBwcm9iZSBvbiB0aGVtLgoKUmVwb3J0IFJQTUlfVkVSU0lPTigxLCAwKSBmb3Ig
Ym90aC4gUlBNSSB2MS4wIGxpc3RzIGV2ZXJ5IHN0YW5kYXJkCnNlcnZpY2UgZ3JvdXAgYXQgdmVy
c2lvbiAxLjAsIFJFUVVFU1RfRk9SV0FSRCBhbmQgTUFOQUdFTUVOVF9NT0RFCmluY2x1ZGVkLCB3
aGljaCBhcmUgdGhlIHR3byB0aGUgYnJpZGdlIHNlcnZlcy4KCkZpeGVzOiBhZjQzMjE3MzMyNzkg
KCJzYmlfdXRpbHM6IG1weHk6IEFkZCBGRFQtYmFzZWQgTVBYWSBSUE1JIGJyaWRnZSBkcml2ZXIi
KQpTaWduZWQtb2ZmLWJ5OiBKb8OjbyBQZWl4b3RvIDxqb2FvcGVpeG90b29maWNpYWxAZ21haWwu
Y29tPgotLS0KVGVzdGVkIG9uIFFFTVUgdmlydCwgMiBoYXJ0cywgd2l0aCBhIFJFUVVFU1RfRk9S
V0FSRCBicmlkZ2UgZnJvbSB0aGUKdHJ1c3RlZCBkb21haW4gKE9QLVRFRSBPUykgdG8gb25lIE1N
IHNvdXJjZSBvbiB0aGUgdW50cnVzdGVkIGRvbWFpbiwgb24KdG9wIG9mIFJ1aSBMaXUncyB2MiAi
bGliOiB1dGlscy9tcHh5OiBGaXggUlBNSSBicmlkZ2Ugc291cmNlIGRyaXZlcgptYXRjaGluZyIs
IGEgbG9jYWwgaGFjayBzbyBPUC1URUUgT1MgY2FuIHJldHVybiB0byB0aGUgZmlybXdhcmUgYW5k
IGEKYmlnZ2VyIGhlYXAuIFRoZSBSRVFVRVNUX0ZPUldBUkQgZHJpdmVyIHByb3Bvc2VkIGZvciBP
UC1URUUgT1MgKG9wdGVlX29zClBSIDgzNjgpIGZhaWxzIHRvIHByb2JlIHdpdGhvdXQgdGhpcyBw
YXRjaCwgYW5kIHByb2JlcyB3aXRoIGl0LiBPbmx5IHRoZQpwcm9iZSByYW4sIG5vIG1lc3NhZ2Ug
d2FzIGZvcndhcmRlZCB0aHJvdWdoIHRoZSBicmlkZ2UuCgpUaGUgYnJpZGdlIGFsc28gcmVwb3J0
cyBJTVBMRU1FTlRBVElPTl9JRCAwLCB3aGljaCBSUE1JIFRhYmxlIDExIGdpdmVzIHRvCmxpYlJQ
TUkuIEkgbGVmdCBpdCBhbG9uZSBoZXJlLCBub3RoaW5nIEkga25vdyBvZiBjaGVja3MgaXQuCgog
bGliL3V0aWxzL21weHkvZmR0X21weHlfcnBtaV9icmlkZ2UuYyB8IDUgKysrKy0KIDEgZmlsZSBj
aGFuZ2VkLCA0IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9saWIv
dXRpbHMvbXB4eS9mZHRfbXB4eV9ycG1pX2JyaWRnZS5jIGIvbGliL3V0aWxzL21weHkvZmR0X21w
eHlfcnBtaV9icmlkZ2UuYwppbmRleCA3MTdiYzA4Mi4uOWNjNTAyMTkgMTAwNjQ0Ci0tLSBhL2xp
Yi91dGlscy9tcHh5L2ZkdF9tcHh5X3JwbWlfYnJpZGdlLmMKKysrIGIvbGliL3V0aWxzL21weHkv
ZmR0X21weHlfcnBtaV9icmlkZ2UuYwpAQCAtNDAyLDcgKzQwMiw3IEBAIHN0YXRpYyBpbnQgYnJp
ZGdlX3JwbWlfZ2V0X2F0dHJpYnV0ZV9ncm91cCh2b2lkICpjb250ZXh0LAogCiAJc3dpdGNoIChh
dHRyX2lkKSB7CiAJCWNhc2UgUlBNSV9DSEFOTkVMX0FUVFJfUFJPVE9DT0xfVkVSU0lPTjoKLQkJ
CSooKHUzMiAqKW91dF92YWx1ZSkgPSAxOworCQkJKigodTMyICopb3V0X3ZhbHVlKSA9IFJQTUlf
VkVSU0lPTigxLCAwKTsKIAkJCWJyZWFrOwogCQljYXNlIFJQTUlfQ0hBTk5FTF9BVFRSX01BWF9E
QVRBX0xFTjoKIAkJCSooKHUzMiAqKW91dF92YWx1ZSkgPSBTQklfTVBYWV9CUklER0VfREVGQVVM
VF9NU0dfREFUQV9NQVhMRU47CkBAIC00MTYsNiArNDE2LDkgQEAgc3RhdGljIGludCBicmlkZ2Vf
cnBtaV9nZXRfYXR0cmlidXRlX2dyb3VwKHZvaWQgKmNvbnRleHQsCiAJCWNhc2UgUlBNSV9DSEFO
TkVMX0FUVFJfU0VSVklDRUdST1VQX0lEOgogCQkJKigodTMyICopb3V0X3ZhbHVlKSA9IGVwLT5y
cG1pX2RhdGEuc2VydmljZWdycF9pZDsKIAkJCWJyZWFrOworCQljYXNlIFJQTUlfQ0hBTk5FTF9B
VFRSX1NFUlZJQ0VHUk9VUF9WRVJTSU9OOgorCQkJKigodTMyICopb3V0X3ZhbHVlKSA9IFJQTUlf
VkVSU0lPTigxLCAwKTsKKwkJCWJyZWFrOwogCQlkZWZhdWx0OgogCQkJKigodTMyICopb3V0X3Zh
bHVlKSA9IDA7CiAJCQlicmVhazsKCmJhc2UtY29tbWl0OiBjY2E2ZWU0NGRmMGY0MTI0OWZkNjZk
Yjg1ZGUyN2NmNTA5YWViOTVlCgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0
cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vb3BlbnNiaQo=
