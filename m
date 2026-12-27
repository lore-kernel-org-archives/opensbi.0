Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991B7606A31F
	for <opensbi@archiver.kernel.org>; Sun, 27 Dec 2026 23:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bV158Bc+;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=lliwyabj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wsgVlq4WUcYnE7WvNoXMDNXcTIcwW3L9cCuT/Wco3PQ=; b=bV158Bc+qda5+fgWbTs+TN17Th
	n5RVsdZAecLeFRnlo5hXYDWo7G1g8ljskD9aft0d33wFAtOPNK3Apg7lLM68H/yHYC5XKQ1DoHyM4
	ELzGVg8EfM8cF5EigydxAwKbIV4Rpfb12vHuqTz7aTlNL3TEwlO/lapONEU3sRNzsmKRPDXZOtrl9
	Tdoki2P5mZ0gZhwrOlhgjtnt+ZUtyxAmqJFn6VDVxQg67KZTA4AmkRqTX0jSkYl4879uN20QylMUl
	RW1ftZKGxoECyW/L8eK2RKRuZpQmn3dZmiWG/GuFnqGeBAtnIpYsQznuOsJ1VKYmUgCcq9ElCR4Ku
	Zyk3yeUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhxso-00000001NJp-2uFP;
	Sun, 27 Dec 2026 23:42:34 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhxsl-00000001NJQ-40AZ
	for opensbi@lists.infradead.org;
	Sun, 27 Dec 2026 23:42:34 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8371075eec.0
        for <opensbi@lists.infradead.org>; Sun, 27 Dec 2026 15:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798414951; x=1799019751; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wI9Bp2qUfRmY/WzA69z3pmk94SbVNWMZevBGxXdAnQ0=;
        b=lliwyabjavSE/tw7UnAJ04Cq7RUREnG/Xa4sQKL+VuPB3q2wqqxe4Jajjg0vMp4QhT
         BpqoQynaY+FteceIq2DYp9VwsVSAP+CCUVVqfc0LsfqvaXnr1xgJUbPMcEo0iyqzFdCt
         FjlyJw0oQbdk21OgfR0pgi27g90IxgBfF+ofcl9HpWMRZLTQ6WUUDRe7+7U+77Blx7fP
         Jd6pNoKMlLKoK7FOLBQCzAEdcmbYJiS08FmJ4II4a9MKX95hNxk0cBBdnWXux8Q2Q+oZ
         qnhqSgSabS0QqHzBpUrzyrR1FgtZnFgjggn4nRN715uBpntQr7hUDCbXZE4yNdhL6YLh
         fGlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414951; x=1799019751;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wI9Bp2qUfRmY/WzA69z3pmk94SbVNWMZevBGxXdAnQ0=;
        b=Ko2X1EH8b0VaHZoZa4g0q40GCNxBVfAvWj3IkQGl1sODmi7fDJKq/40dcIif9a7F4e
         5N1/9RjXNiffd2e0WGtNeYT+JHwscMxGzqWOczGnJnUus8ERA3zUP/LJ2qqmyuwf+c2W
         CCpWAkdCnWtHNeVVZ+cFFLZ7HKqZdkqCWXEc8TxTjvgj2O/FO7zf3MmBXtG0sNZcnxrd
         rdM896ED/Rind/PsvX69eGldnzYXXDnivZHomM7lkx1ZWImSefbxo7XzCDs7v8qk9v7J
         imosRN5cIEtqclum15okRDXaZue2wqpC6fOmdE13ka0OjtV/CeW3plOtd/cfBcf8iwpT
         seBw==
X-Gm-Message-State: AB4q+uGI4eZ3mjCPS5+ejJFOLJEFrSCN1q10H9939VFdBg7hEqfXjPzq
	bFDGDgSazJs3ScHXG8CIynHHgGSNzstD4TuFB67Z5aBxrlYf7YRG6RwuxtSu6Welz65FulXni3A
	qoCMrc2N4fqchkoTsWXrAWDYkA0f1VGQclKCILmI/pBk5raj61JSBb3YpMsB+OhoMNUAozrT4Q2
	tMC0tZySzukAMLlyXpWKUhY+rsBf81IjuqQILVBX36MHR3mccGF8T8N3A=
X-Gm-Gg: AZFdTZcdqMOULI1f5cxXXx1YLbPK90KFTVF5yJ/4lsGeMOvPp1RIfu0EdcOsmyBfv0v
	z8vi172QI87RFaAvL3pjZKC1vMpCejEXnDPa4S7K7YFXpWWwKULwg4EFaujZcce7lHeNvoT/p2B
	PeUQOv9OnK8fawCJmMxeU5C93ZfC573KNLHt50a6GIFKACkdP//uEYYnn0Dt/JImVbCU9ohnBOT
	VK6VlTVjYFQfZNFfxJ+qki8rempmQcunwNbXmbzy4yH70D7wQhPoP1k0+Fn9DqB0k5z/gOj0AB1
	V4Niwmhe/GG2ZFGlx3FKaPVJADqvNbIszKpYtk6jFswgAx6bEq2DdbF6DFnvC7271X1VFBloMlq
	r7wp5L2g/DfRD+7F/b7N8NMt3mYi96VzOewdjYb+V06SySn5GE1hlBeXKE3+D2wZ4WvSMKlUPH9
	K7blfdN83gnsKVfWu7LAQObK+Uof+Q/nUIwd6z2mVj5SDF3hMAFhMx1g5z71T0fVEtHWpEiqchl
	jEsK1q5kT912ji854lfp7Prj1vMiGqq14z6z/+tRumO+nd7T7xuD8dLGl3SrFuEIbUjlnIq107e
	Mg77lEgcpKPlJZuuUu9Qqs0r0eLkxmwTsUpo9MHAvQWCr1Tazn+UVY9+OURoKmjsAasnyTpx
X-Received: by 2002:a05:7301:1484:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38b278cb80amr27344250eec.19.1798414950418;
        Sun, 27 Dec 2026 15:42:30 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm81756005eec.4.2026.12.27.15.42.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:42:30 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>,
	E Shattow <e@freeshell.de>
Subject: [PATCH RESEND] Makefile: Separate libsbi objects for each platform
Date: Sun, 27 Dec 2026 15:42:02 -0800
Message-ID: <20261227234229.502985-1-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_154232_038026_E3FE9D30 
X-CRM114-Status: GOOD (  14.22  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "opensbi" <opensbi-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 22f38ee6c658 ("lib: sbi_ecall: Add Kconfig option for each
extension"), the libsbi object file contents depend on the Kconfig
configuration, so these files may be different across platforms. As a
result, each platform should get a separate copy of these object files,
corresponding to that platform's configuration.

This change also allows building for multiple platforms in parallel.

Fixes: 22f38ee6c658 ("lib: sbi_ecall: Add Kconfig option for each extension")
Tested-by: E Shattow <e@freeshell.de>
Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---
I originally sent this patch in 2024 with the below note[1]. Given the
lack of related patch submissions in the last two years, I suggest we
drop support for the generic library after the (next?) release. In the
meantime, this patch fixes a confusing problem with the build system.

Note that Kconfig is not used for the generic (no PLATFORM set) libsbi
build. But this is actually equivalent to all Kconfig options being
disabled. As a result, since the referenced commit, the generic libsbi
only supports the base SBI extension and none of the others. I don't
know how we want to fix this -- does anyone even use libsbi anymore?

[1]: https://lore.kernel.org/opensbi/20240903205345.2088737-1-samuel.holland@sifive.com/

 Makefile | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/Makefile b/Makefile
index 242b516c..1aae3f73 100644
--- a/Makefile
+++ b/Makefile
@@ -289,11 +289,13 @@ include $(libsbiutils-object-mks)
 include $(firmware-object-mks)
 
 # Setup list of objects
-libsbi-objs-path-y=$(foreach obj,$(libsbi-objs-y),$(build_dir)/lib/sbi/$(obj))
 ifdef PLATFORM
+libsbi-objs-path-y=$(foreach obj,$(libsbi-objs-y),$(platform_build_dir)/lib/sbi/$(obj))
 libsbiutils-objs-path-y=$(foreach obj,$(libsbiutils-objs-y),$(platform_build_dir)/lib/utils/$(obj))
 platform-objs-path-y=$(foreach obj,$(platform-objs-y),$(platform_build_dir)/$(obj))
 firmware-bins-path-y=$(foreach bin,$(firmware-bins-y),$(platform_build_dir)/firmware/$(bin))
+else
+libsbi-objs-path-y=$(foreach obj,$(libsbi-objs-y),$(build_dir)/lib/sbi/$(obj))
 endif
 firmware-elfs-path-y=$(firmware-bins-path-y:.bin=.elf)
 firmware-objs-path-y=$(firmware-bins-path-y:.bin=.o)
@@ -574,9 +576,10 @@ compile_gen_dep = $(CMD_PREFIX)mkdir -p `dirname $(1)`; \
 	     $(pretty_echo) " GEN-DEP   $(subst $(build_dir)/,,$(1))"; \
 	     echo "$(1:.dep=$(2)): $(3)" >> $(1)
 
-targets-y  = $(build_dir)/lib/libsbi.a
 ifdef PLATFORM
 targets-y += $(platform_build_dir)/lib/libplatsbi.a
+else
+targets-y  = $(build_dir)/lib/libsbi.a
 endif
 targets-y += $(firmware-bins-path-y)
 
@@ -635,6 +638,11 @@ $(platform_build_dir)/%.dep: $(platform_src_dir)/%.c $(KCONFIG_AUTOHEADER)
 $(platform_build_dir)/%.o: $(platform_src_dir)/%.c $(KCONFIG_AUTOHEADER)
 	$(call compile_cc,$@,$<)
 
+ifeq ($(BUILD_INFO),y)
+$(platform_build_dir)/lib/sbi/sbi_init.o: $(libsbi_dir)/sbi_init.c FORCE
+	$(call compile_cc,$@,$<)
+endif
+
 $(platform_build_dir)/%.dep: $(platform_src_dir)/%.S
 	$(call compile_as_dep,$@,$<)
 
-- 
2.56.1

base-commit: a5b651fa4a100a3c4504668d69a671d447b41e80
branch: up/fix-libsbi

-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
