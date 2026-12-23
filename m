Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE49606A31A
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 07:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YaLmsgUf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3n6xfFXUaDKL5+Km9OIhnK4lMKiEiPevQ4T2F6b6SgE=; b=YaLmsgUfYYL83ZlGVDfiLrd8l0
	ys0PYTH+0uC03+rw/tQmv9iikSso+2KpG6ni5b6gsmivqaWD2dgdP1+34xY1OBY0KMt9YJHWJefCE
	Q96Be/vat3ca3pjVHvOJdQX73uiu9H6sOkAH4gWYR4bL78IgPdhzDJkd4cMMzBv/DB5V7CiAVhQdw
	dv91MZsV+Df0uJinvQd83vy+F7y3TlS3gQ194xoYYzvD2XAYue8a+G9glb+lN2EC+KanHp7Tkx+OI
	zAkaBzqoAPkzxDEXr7t2hzQNdCrIiABXKrK+j0vrkcmqRil9HPq8EiG5CWERGxDw/gVwtCD1+BTza
	1AgJh11g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGjh-0000000CguO-2cwz;
	Wed, 23 Dec 2026 07:26:09 +0000
Received: from mail-bjschn02on2071d.outbound.protection.partner.outlook.cn ([2406:e500:4440:2::71d] helo=CHN02-BJS-obe.outbound.protection.partner.outlook.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGjd-0000000CgtG-0eJM
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 07:26:07 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=lCfz1QMdmZ4ZnHb/HBQGz6YsrpxU2WoEoAezvvZY9Dlty3jwlFXZ3VeVo6WobV28AcL5VRiihZd36DC8eVyUfJlfj5EVclBOvk+pm/A6Yn6IrXX4XCIrD23C9DMo873omsQsINVqtybopqY1AERewK5Y04KGxXGBx9s2nlfkXq8IUle+q0p67mc7Kq1sBwcG+z+jWQMY6qyMIOFQjYGW/qwWjOSPUzfQXBgFl0hvIQJFV4pK6aN83fntj9lKJeulOHQRfWGDyQ9V240Zy4338KAAX2vYd/Us/ymKrWY/GiU5em8QYy3xHs73Oxkr+hyav6+DRJ06/S7e9Iji4QbK5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8c94ICbWGkVjS72h6DOuy/W+7N1yjS4eosIPF1Nh8hg=;
 b=gx0OgyndSqrqkIrGF9vQ7IU8XeDTDLLhgXBIf8/Rs+5LZUhUP7JHByQ9sZmWRCgyNxsNgi7h4HD72B+av8HSeQ/OOovFzDjceDrknnwkmCMHNeqV5Um+ZSMc/MFGMAuO3YdYso92BRArgrxqyUX/M4+7uLp/hFuH/qo9B+mw2c4oO4g4ruMskO1TZWzdZ8PsGsS72psJ2SyF1gwtjwjoRkv9/1yAjM6dGvC5diEIqvjCKF1Tupo9GSZi0S6xzCO3nqM/frjdUUa7pfxDZ+KRhyd3R/Rp2eAIgsa5mRdn9AwIO+vnPC4AjZ1MZa9AtDfUe0KMFwhcLS6Y5is8othYMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Wed, 23 Dec
 2026 07:25:42 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%6])
 with mapi id 15.21.0731.010; Wed, 23 Dec 2026 07:25:42 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org,
	Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 0/4] Add StarFive JHB100 support
Date: Wed, 23 Dec 2026 15:24:59 +0800
Message-ID: <20261223072503.3004847-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
X-ClientProxiedBy: BJSPR01CA0017.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:c::29) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_
X-MS-Office365-Filtering-Correlation-Id: 44effe97-e081-4560-7b18-08df60c5f39f
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|52116014|23010399003|261009223027099003|10067099003|18002099003|261021121427099003|261102123227099003|261026121527099003|56012099006|38350700014;
X-Microsoft-Antispam-Message-Info: 1hgCahREHALwAfwOyrI90Gwymw9Gz6RtwKfdMV3MaU5rJ5otQnNfMaBizF1xj43j64PedXW7W+9TTMsgPQ5f0aOAQzVy4qQCF/FWoNVTP1Fc7Jf0/VgoSqYu/gTzRDIGWGlB1506wDZUxJyI2CAXvxhqEjn4CpLPL/bWM/FF2Rl+Ig9UDNbn3WeY52X0j/Xxs5yXjC7beMFaAnhQWKhFZuHu+26yUGnsTrWwgcABMfNXWyUYCDMsXMb02VXEdvo3hQSfvA6dzfbGmcV6Ex4MevLlaHg69bVhiIL4b6qU9YL2eBVsMzW9EjQ28vU6ACj7pcxdL0BdvKlpJnepLX2b0cGi9DVP1mZ/49B3aZV5mdENQIfF8o9YhD+3LOzLpCYV95YrHiys+Q+ljaeqEHQzYxIlBufxAlaa7f3S/Yhw6SaUbi7ARWQNCb/zFQ9E3NFuR0fxbaGEm0sWbO3DYlcw9PCo2+41XyIS5627oUXcSHCmmjlIw4lEpgI5dy1dWF0+lGwaN7HILUdSvposHyPRp7P7TXSD+a/R5t67WmOwMN94Aipvjxh7pwK3/B/OaWTR
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(52116014)(23010399003)(261009223027099003)(10067099003)(18002099003)(261021121427099003)(261102123227099003)(261026121527099003)(56012099006)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?CzhHde5w1VK+66i/TqnQ5K/1GxRGAcR4KM7eAODYh5dCAr56+ETcZtBweRmj?=
 =?us-ascii?Q?51Lm3vyixnO57ETKLHsWI26T62mdnFit+XYyAXVcntQyjaLTcTPO2MOlAW0t?=
 =?us-ascii?Q?GizTVbDfeYTNNcfkLMJjVh2n/wSDafuBl8Drk/MV05oj7gAhTeiXNuRtzo3K?=
 =?us-ascii?Q?plsdyJ+45TpuqWxWPqBmU3Alc0KVc/Q+d7hL4N1j9dUDAkL5iZaMkKnHgw5A?=
 =?us-ascii?Q?iOt+D9HPI6KV3RakLgF4seVtKvqtPbju8eK32B1VEn4E17a+EtsmUncscHMP?=
 =?us-ascii?Q?IVHvyraQfUzso+9N2+lSJ9ytk7+MykUhH6Gw9YPwIhTgGZSy1bEsa+PEV5FH?=
 =?us-ascii?Q?D5mf6QqbwssbgIEeBlxuEVkGTzWzDwaupAJDUN4BsX32n9fe5nTNy+JpwubQ?=
 =?us-ascii?Q?WwtZm8VHEgVHOTxgp1rSjZc22ATmZUcYxlh39Xxrizvu0HGxg2NFLMApmF/7?=
 =?us-ascii?Q?11v0TENfSSQwImEDpgx/Cs+7BVHUg64fd9GyzQllCJvtNjiNjg2G1I+7+gLS?=
 =?us-ascii?Q?HNfLEdmpxC69CSRzuJ1i+ushQC70Sx3xm+UqWCgyDRCSIwQ1ybHRdXYROzKe?=
 =?us-ascii?Q?b/PHgOkz8M85fIXRDMu9aITRLppjgQU/Emn0nG7g6fjv7OjRr0E9aF3T+V71?=
 =?us-ascii?Q?2S8fKWE8w00J7Xx/Jj5M1nPN2de6RjI8QFApysy65IMUeqRVDbUpQfXugzSC?=
 =?us-ascii?Q?STwk9lTVnDfgKAIqqF35oexH9u0+twIhyhPtGSlasE3Jrs8BfI3e4kHhgl5p?=
 =?us-ascii?Q?72klFaDfhmXFGZTOQICUAx5I52queSndbCCcsd9B49gfqlBXaeuYHPWgKZsz?=
 =?us-ascii?Q?02i3WUSWuTA/RurJYeqMjVG3C1QVrelV/9K1EZVR356Uc/1yM6/7o3UYFIWS?=
 =?us-ascii?Q?qIr9RZ10jmPKSPX6kMOWJcrtdbVVAdZd8yuAD5TK8vj8fcA1eh5yDDMv6YkZ?=
 =?us-ascii?Q?aRi3D6ixup6zdwW5azxDQoTgaWi+e1CcvLDiI6lwvpFU57zeiOLru/SPEECe?=
 =?us-ascii?Q?rC/vjJj7Uc7xt199rbBbGnkEso08NMHPlhwlfSTkDLvp9i/4QHrQ75nTVggY?=
 =?us-ascii?Q?WvYWNH6ndZJNHXlRNM8DmuimlngjyQU+/M9ebMcP/hMpVlWgzIwVQhbWFFxU?=
 =?us-ascii?Q?nlTAXxQdsvPURFE6Mva46shdBF0Chq3UXtu34OeRpzHc6ZxFXjC7DVslsB0l?=
 =?us-ascii?Q?N6kujHLQRlM4APNZPdJCF3D0cXcV4FUAF6TJ7pPLxar8HJRyITZeVXoksVDH?=
 =?us-ascii?Q?d3GWRB8f90zkqMTLRiqKWLeOAcTG5AkRcCkpYRydto4ZYdOLE0bfX4ly2oHE?=
 =?us-ascii?Q?nAEFu2h0yvvKED25fZg5ySw9B0N/zUY0S2pxJWWDR5tgiA8pufxPIRKu1Pbj?=
 =?us-ascii?Q?R6ZQNUFc+K2LpGDMHJuE2kXsq/IUhu63Qyj2crPxuHGG1Ddc1h2ivwwiU0xt?=
 =?us-ascii?Q?bTY/tV98YjKgxbPFn2PPEjSL798dETMOZsbfai5mBl6+eoKEhTZFm4QWIDhB?=
 =?us-ascii?Q?JMCSis2BN2wSfh/ox5SRkXzwPBh/RW//ONqVpfmXiPNJKZT1ithAjIlrfBeC?=
 =?us-ascii?Q?XNImpzeE9341GfOdi4Tkde4zvyWW7maRbciWsOcxTZ6SDdoP4KbUt7sQbve0?=
 =?us-ascii?Q?rePZvPB2VMdZjEj2d6CNbwT3+wklurcDcseGv5MCguA79Lq7XC7C4yD8FXAj?=
 =?us-ascii?Q?E1h6Gy1HWyFSY2Ib5wIHRjJUFjtfZ6ORiZkbATjiw+zoU2JbC3duxgzGBV93?=
 =?us-ascii?Q?2HdI678aiIJa5J9e1txU1w0v+l0EPII=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 44effe97-e081-4560-7b18-08df60c5f39f
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 07:25:42.4921
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UoKe7JrV8cxxclSVFiXKhboVY7niPC6x1Rs49a1yB8UTG9n20TmPvT7589LpzuZuCJAUCX0ha6WRqZMxQtDzhLtzu4xKwNP6VnCRaoyTnuc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0535
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_232605_511060_1A126E87 
X-CRM114-Status: UNSURE (   7.74  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-13.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The JHB100 is a quad-core 64-bit RISC-V BMC SoC from StarFive. A system
control processor (SCP) manages its power and resets, and OpenSBI talks
to it over RPMI.

Add the platform, protect the firmware and the secure registers, and add
drivers for HART state management and for the system reset.

Tested on the JHB100 EVB1 with U-Boot and Linux: boot, CPU hotplug and
reboot. The U-Boot support for the SoC is under review here:
https://lore.kernel.org/u-boot/20261219191158.2358549-1-joshua.yeong@starfivetech.com/

 docs/platform/generic.md                      |   2 +
 docs/platform/starfive-jhb100.md              |  47 +++++
 lib/utils/hsm/Kconfig                         |   5 +
 lib/utils/hsm/fdt_hsm_starfive_jhb100.c       | 171 ++++++++++++++++++
 lib/utils/hsm/objects.mk                      |   3 +
 lib/utils/reset/Kconfig                       |   5 +
 lib/utils/reset/fdt_reset_starfive_jhb100.c   | 122 +++++++++++++
 lib/utils/reset/objects.mk                    |   3 +
 platform/generic/Kconfig                      |   4 +
 platform/generic/configs/defconfig            |   3 +
 .../generic/include/starfive/jhb100_hsm.h     |  31 ++++
 platform/generic/starfive/jhb100.c            | 117 ++++++++++++
 platform/generic/starfive/objects.mk          |   5 +
 13 files changed, 518 insertions(+)
 create mode 100644 docs/platform/starfive-jhb100.md
 create mode 100644 lib/utils/hsm/fdt_hsm_starfive_jhb100.c
 create mode 100644 lib/utils/reset/fdt_reset_starfive_jhb100.c
 create mode 100644 platform/generic/include/starfive/jhb100_hsm.h
 create mode 100644 platform/generic/starfive/jhb100.c

-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
