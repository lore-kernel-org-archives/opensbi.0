Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC65606A31A
	for <opensbi@archiver.kernel.org>; Mon, 21 Dec 2026 14:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z1gpSby+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=z6gi3i4K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HmiRF7HDNAaX2s34qob0ldnsqwqcpOb3hoCbozbZdWk=; b=z1gpSby+rHmGpCiWTjoAUTWw0d
	Xq3hiA09af5zqZVkZZQirqmcsKNqAjQuxCSQfIjTCKulDVljAMpPJ9a+qNzL5OAJ6fpX9Ye7Q11M6
	b9YNnRQ0OPfMSEFLrtS4v+4p++PSmVRE9Acb/9jFiBshQFBosmwPcbP1qY9l8bSGE9N3k3IHEpvdt
	dpnSJz6SnDUhhA6xnlq5s2DllTZ6cHLQQziN28b0iZf7Y166csOFjJxmEvmmOd8VCkEhvrmspSASR
	tsA5YcE2+I/K/Y2lkowChS/fy9MFCIFancgZQ94B+b6ZbTJ5CG/15SCpRaylvjWjo8soDFPAzzj8/
	8WCLJOVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfejQ-00000008JyD-32SR;
	Mon, 21 Dec 2026 14:51:20 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfejO-00000008JxZ-0ryv
	for opensbi@lists.infradead.org;
	Mon, 21 Dec 2026 14:51:19 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id A86A2C10B72
	for <opensbi@lists.infradead.org>; Mon, 21 Dec 2026 14:51:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 51DA46088C;
	Mon, 21 Dec 2026 14:51:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E40A1103C126C;
	Mon, 21 Dec 2026 15:51:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797864669; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=IXexBeg7jox+ganzb1f1BiepHvx+xxpORJCN0/ISgjA=;
	b=z6gi3i4KKLD/EaQ0a/GuY3A/n4iowbGphFAkf41F6CTtB47y9TG0vByEZRsY551m+VXmfb
	wzbiSOyj7JRWwEWluPmA4To2ybQEZLGeEfzAx2rjLd4D1QoiV9lMBA+3HHMHU86UQgFssB
	5g5xpWQEAGkxeOUvbeKoz/KXE6H16q87XZpBRA+q/2hNCZ1WwZaRLh7WAE4MIIqGcFefpW
	cZLl3xPdSS+Kao/gewQ/2AkLAQhJn3dbhcyuPf9xUv0YIeqCJ3atUbjxzU3lEuPe7Sevhg
	ftQqyfK+3XNgMNNHSpqWgtcA/ZSEcTrBDl+jeMpdsjrOc9r9br+ARJcx5eFR/Q==
From: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Date: Mon, 21 Dec 2026 15:50:57 +0100
Subject: [PATCH] lib: utils: reset: match the metanoia,mt2824-reset node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261221-mt2824-reset-v1-1-4b5f202cb412@bootlin.com>
X-B4-Tracking: v=1; b=H4sIANA8KWsC/yXM3QpAQBBA4VfRXNsy2yZ5FblgDEb5aWdJybtbX
 H4X51yg7IUVyuQCz4eorEsEpgnQ2CwDG+miwWY2R8TczMEW1hnPysH0jgjJuaLNCGKyee7l/HZ
 V/Vv3dmIK7wPu+wHFQiPWcAAAAA==
X-Change-ID: 20261116-mt2824-reset-f4cc1c448b0c
To: opensbi@lists.infradead.org
Cc: Anup Patel <anup@brainfault.org>, 
 Jun Chang <jun.chang@metanoia-comm.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Randolph_Sheng-Kai_Lin=28=E6=9E=97=E8=81=96=E5=87=B1=29?= <randolph@andestech.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_065118_393510_985E6262 
X-CRM114-Status: GOOD (  17.96  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIGRldmljZSB0cmVlIG5vdyBoYXMgb25lIHJlc2V0LWNvbnRyb2xsZXIgbm9kZSBmb3IgdGhl
IGZ1bGwKTVQyODI0IHJlc2V0IGJsb2NrIGF0IDB4MTAwMDAwMDAuIFRoZSBtZXRhbm9pYSxtdDI4
MjQtcmVib290IG5vZGUKYW5kIGl0cyBiaW5kaW5nIGFyZSByZW1vdmVkLgoKTWF0Y2ggbWV0YW5v
aWEsbXQyODI0LXJlc2V0IGluc3RlYWQgb2YgbWV0YW5vaWEsbXQyODI0LXJlYm9vdC4gVXNlCnRo
ZSBub2RlIHJlZyBhcyB0aGUgYmxvY2sgYmFzZS4gQ2hhbmdlIHRoZSByZWdpc3RlciBvZmZzZXRz
IHRvIHRoZQpvZmZzZXRzIGluIHRoZSBibG9jazogU1dSU1RSRVFfQ1RSTCBhdCAweDA0IGFuZCBT
V1JTVFJFUSBhdCAweDA4LgpUaGUgcmVzZXQgd3JpdGVzIGdvIHRvIHRoZSBzYW1lIGFkZHJlc3Nl
cyBhcyBiZWZvcmUuCgpBbHNvIHJlbmFtZSB0aGUgc3lzdGVtIHJlc2V0IGRldmljZSB0byBtZXRh
bm9pYS1tdDI4MjQtcmVzZXQuCgpDby1kZXZlbG9wZWQtYnk6IEp1biBDaGFuZyA8anVuLmNoYW5n
QG1ldGFub2lhLWNvbW0uY29tPgpTaWduZWQtb2ZmLWJ5OiBKdW4gQ2hhbmcgPGp1bi5jaGFuZ0Bt
ZXRhbm9pYS1jb21tLmNvbT4KU2lnbmVkLW9mZi1ieTogQmVub8OudCBNb25pbiA8YmVub2l0Lm1v
bmluQGJvb3RsaW4uY29tPgotLS0KRm9sbG93aW5nIHRoZSByZXZpZXcgb2YgdGhlIHBhdGNoIHNl
cmllcyBpbnRyb2R1Y2luZyBzdXBwb3J0IGZvciB0aGUKTWV0YW5vaWEgTVQyODI0IFNvQyBvbiB0
aGUga2VybmVsIG1haWxpbmcgbGlzdCBbMV0sIHRoZSBkZWRpY2F0ZWQKIm1ldGFub2lhLG10Mjgy
NC1yZWJvb3QiIGRldmljZSB0cmVlIG5vZGUgaGFzIGJlZW4gZHJvcHBlZC4KCkEgc2VwYXJhdGUg
cGF0Y2ggc2VyaWVzIGNvdmVyaW5nIHRoZSByZXNldCBmdW5jdGlvbiBoYXMgYmVlbiBwb3N0ZWQg
WzJdLApkZXNjcmliaW5nIHRoZSBibG9jayBhcyBhIHNpbmdsZSByZXNldCBjb250cm9sbGVyIGNv
dmVyaW5nIHRoZSB3aG9sZSBSU1QKYmxvY2sgaW5zdGVhZCBvZiBzcGxpdHRpbmcgb25lIGhhcmR3
YXJlIGJsb2NrIGludG8gc2VwYXJhdGUgZGV2aWNlIHRyZWUKbm9kZXMuIFRoZSBiaW5kaW5nIHdh
cyBhY2tlZCBieSBDb25vciBEb29sZXkgYW5kIHRoZSBkcml2ZXIgcmV2aWV3ZWQgYnkKUGhpbGlw
cCBaYWJlbC4KClRoaXMgT3BlblNCSSBwYXRjaCBhZGFwdHMgdGhlIHN5c3RlbSByZXNldCBkcml2
ZXIgdG8gdGhlIG5ldyBkZXZpY2UgdHJlZQpsYXlvdXQsIG1hdGNoaW5nICJtZXRhbm9pYSxtdDI4
MjQtcmVzZXQiIGFuZCBhZGRyZXNzaW5nIHRoZSBzeXN0ZW0gcmVzZXQKcmVnaXN0ZXJzIGZyb20g
dGhlIGJhc2Ugb2YgdGhlIFJTVCBibG9jay4gVGhlIHdyaXRlcyBzdGlsbCB0YXJnZXQgdGhlCnNh
bWUgcmVnaXN0ZXJzLCBzbyB0aGUgcmVzZXQgc2VxdWVuY2UgaXMgdW5jaGFuZ2VkLgoKWzFdOiBo
dHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvMjAyNjExMDYtbXQyODI0LXYxLTAtODYwODdlYWY1
YWY0QGJvb3RsaW4uY29tLwpbMl06IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC8yMDI2MTIw
OS1tdDI4MjQtcmVzZXQtdjEtMC03Y2YxMDFjZTllMWJAYm9vdGxpbi5jb20vCi0tLQogbGliL3V0
aWxzL3Jlc2V0L2ZkdF9yZXNldF9tZXRhbm9pYS5jIHwgOCArKysrLS0tLQogMSBmaWxlIGNoYW5n
ZWQsIDQgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9saWIvdXRp
bHMvcmVzZXQvZmR0X3Jlc2V0X21ldGFub2lhLmMgYi9saWIvdXRpbHMvcmVzZXQvZmR0X3Jlc2V0
X21ldGFub2lhLmMKaW5kZXggNmY3NWE4OTMuLjI2ZjQ1NTA2IDEwMDY0NAotLS0gYS9saWIvdXRp
bHMvcmVzZXQvZmR0X3Jlc2V0X21ldGFub2lhLmMKKysrIGIvbGliL3V0aWxzL3Jlc2V0L2ZkdF9y
ZXNldF9tZXRhbm9pYS5jCkBAIC0xMSw4ICsxMSw4IEBACiAjaW5jbHVkZSA8c2JpX3V0aWxzL2Zk
dC9mZHRfaGVscGVyLmg+CiAjaW5jbHVkZSA8c2JpX3V0aWxzL2ZkdC9mZHRfZHJpdmVyLmg+CiAK
LSNkZWZpbmUgU1dSU1RSRVFfQ1RSTF9SRUdfT0ZGU0VUIDB4MDAKLSNkZWZpbmUgU1dSU1RSRVFf
UkVHX09GRlNFVCAweDA0CisjZGVmaW5lIFNXUlNUUkVRX0NUUkxfUkVHX09GRlNFVCAweDA0Cisj
ZGVmaW5lIFNXUlNUUkVRX1JFR19PRkZTRVQgMHgwOAogCiBzdHJ1Y3QgcmVzZXRfbWV0YW5vaWFf
ZGF0YSB7CiAJdTggKnJlZ19iYXNlOwpAQCAtMzksNyArMzksNyBAQCBzdGF0aWMgdm9pZCBtZXRh
bm9pYV9zeXN0ZW1fcmVzZXQodTMyIHR5cGUsIHUzMiByZWFzb24pCiB9CiAKIHN0YXRpYyBzdHJ1
Y3Qgc2JpX3N5c3RlbV9yZXNldF9kZXZpY2UgbWV0YW5vaWFfcmVzZXQgPSB7Ci0JLm5hbWUJCSAg
ICA9ICJtZXRhbm9pYS1tdDI4MjQtcmVib290IiwKKwkubmFtZQkJICAgID0gIm1ldGFub2lhLW10
MjgyNC1yZXNldCIsCiAJLnN5c3RlbV9yZXNldF9jaGVjayA9IG1ldGFub2lhX3N5c3RlbV9yZXNl
dF9jaGVjaywKIAkuc3lzdGVtX3Jlc2V0CSAgICA9IG1ldGFub2lhX3N5c3RlbV9yZXNldCwKIH07
CkBAIC02Miw3ICs2Miw3IEBAIHN0YXRpYyBpbnQgbWV0YW5vaWFfcmVzZXRfaW5pdChjb25zdCB2
b2lkICpmZHQsIGludCBub2Rlb2ZmLAogfQogCiBzdGF0aWMgY29uc3Qgc3RydWN0IGZkdF9tYXRj
aCBtZXRhbm9pYV9yZXNldF9tYXRjaFtdID0gewotCXsgLmNvbXBhdGlibGUgPSAibWV0YW5vaWEs
bXQyODI0LXJlYm9vdCIgfSwKKwl7IC5jb21wYXRpYmxlID0gIm1ldGFub2lhLG10MjgyNC1yZXNl
dCIgfSwKIAl7IC8qIHNlbnRpbmVsICovIH0KIH07CiAKCi0tLQpiYXNlLWNvbW1pdDogYzFmOTky
ZjJjMDg4YjZiYWI5ZDQ5MGEzYjQzNDc1YTliZWUyNDVhOQpjaGFuZ2UtaWQ6IDIwMjYxMTE2LW10
MjgyNC1yZXNldC1mNGNjMWM0NDhiMGMKCkJlc3QgcmVnYXJkcywKLS0gIApCZW5vw650IE1vbmlu
LCBCb290bGluCkVtYmVkZGVkIExpbnV4IGFuZCBLZXJuZWwgZW5naW5lZXJpbmcKaHR0cHM6Ly9i
b290bGluLmNvbQoKCi0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApvcGVuc2JpQGxpc3RzLmluZnJh
ZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVu
c2JpCg==
