Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.166.238
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796061912;
	b=1wPbNfhTgEHYlHi3nWTYPokZ8OumfJ3a5zhNts4cOYnUdT6DYATywY97cX+Q3wQ0V+Kb
	 3XMAiO5CZWg04+ANPeDSXz51BWGO8htXW3tHi8anTDXtfuMMnAzX0ZUBp117fdF1/nApr
	 RPsUpwJxcFL6Trhy/LbkTzWHQf4cQyzkn8kJfHuQ45Ea23aHbCFqm4Y5jL7O8k6rTnX+1
	 g/yrHKUedFNT5RLS9NxEP+Tgh35M+fJ9hmIc29c8iFe0vCiN0A70ZHQJO2UZ4YWHqvVKi
	 GbpBmueAnbDlUpOQ8eSFHVYBkiSHm+Mbl+GBFC3uc4IA3hB0//k2l3iMeaMAAqckbow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061912;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6Z4nLBAwFnoGMollSDy5nxjdqAEDy+BgGpZ4gkquhUw=;
	b=PBnk9UW6pjq/VqPgNzvQtsjQ/obebvz3hS9tEiAu3vTI0pYKGoxDYnhIVDQ0lraVpSMi
	 FKIcN80i5AXpuIH24eBHQs6XdPGuqxIaLEQa6Fh+zg8DHtkxX5r65RqQsPjoYQegqIdd1
	 kwDCT33WeRw99LOYF3mizpIlwW7D9JS0jC6hadZLk4vISV2QtMw2RGtP5rXdTwbvbl/WM
	 3pHqRSAQmMHRDAcAucXUOYa3PpLnLHCa+bDn8YftOZv2a7s2peEL2PDT5767BcWUMzye0
	 6QZA7W7iH93NR4AZ2z4zatYv9ORhah1pLblygq8FJ8e87Rqtup8UdtOAqfUZBmilWeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=windriver.com;
	spf=pass smtp.mailfrom=windriver.com;
	dkim=pass header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=eX89FO8W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.166.238
Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBFD3606A325;
	Mon, 30 Nov 2026 18:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBFD3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=windriver.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=windriver.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=eX89FO8W
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUHli3x317485;
	Mon, 30 Nov 2026 10:04:47 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=6Z4nLBAwFnoGMollSDy5nxjdqAEDy+BgGpZ4gkquhUw=; b=
	eX89FO8WoHwY6cTpp50/K79iMSf6rDNvSZvD90MVQTTgjkJQRy8mFOTwzUhiYvCL
	EPy4TDeRDQQIi1jSGqn7xS/q9HQmROSebvYGbr9wUl/HwW3RSWbV4mZjp0R7QZEz
	mfRdUmLvXCJjWi+1c2h6YYUl3J2yLVeFpHovaOTrdhp6B3iIcQdPiZdMGNztBYLc
	5xjCDRZujljx4qCH0tf4ntKhAPodYK4A8gId+97OdPyrX9jFDzckxCCztcoONpIq
	kAQa+5pBTa7JbA3jcQSF/4Oroq+7G/1H3Bg8yoLg5KLI2s3W1XXUigOLPNlp6YrY
	hntVlZzZiaVSvFAslaf/VQ==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11021108.outbound.protection.outlook.com [40.93.194.108])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7u452wgj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 10:04:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ioYPnmmXeOAsbkw7EXRiFSZ0kIn107njWGjtkagsUmfWIPRgagx2ZLtFUCAK0QYw6iG5DiFFFLILy/q3aKGSZTysKsl9Ge+o9UPijyDzGeY684QWRZ3j76IRhATcLwxpTYaSkkCb1VQjW31Wn8JgpxGbTNcC0Rq8j/XeTYQ2lcYj02r/B3t+VDPfNImgW3LForHDxSETE32LjY0wvm5HoqcHwKBkFM0G6Y+qbdkJS1Z9F8PiTDcuD8IZ0CxIUnFkPuHv/p7653PmqmWUjOcw9kDzE029hTTv8YTis+ehsRJ9WEnvSUO+vcZsbMcL7uTZlAPUZctjzutfT20dAbGfZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6Z4nLBAwFnoGMollSDy5nxjdqAEDy+BgGpZ4gkquhUw=;
 b=j1QPpiIrtxEycXH1CRBzNSg08lFZxlTqB1A/38VPZ1IP1FmOToAuNMGr7/XOLBLiowytZtvzacM+4vkl9t1wkvIkMfyaR5s5XBNcmFb2wt77B6kyahw2qyC++eDsrSVhGEcKf6yFQlTH6o71E8OmgbRyTjMujILhBdHyyWASYLmmvSlmj4BhPBTrbFAQGXw0ixcR8H4Brf6CQTl9u/0R3JbxreENzaUXbxin8TV0Ov7ugl3PeO/Yql5YPbySDnQv8QtriqVofAzCvL6yCdKFgiLE9Hmy9atXnkXtdY1NzffrO3r2hcsocHLpQ4DXfYb1LOFZtmrhTSVQviocBPfxVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SJ2PR11MB7546.namprd11.prod.outlook.com (2603:10b6:a03:4cc::8)
 by BL4PR11MB8845.namprd11.prod.outlook.com (2603:10b6:208:5aa::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 18:04:41 +0000
Received: from SJ2PR11MB7546.namprd11.prod.outlook.com
 ([fe80::ca9b:dcf:8881:bced]) by SJ2PR11MB7546.namprd11.prod.outlook.com
 ([fe80::ca9b:dcf:8881:bced%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 18:04:41 +0000
From: "Ionut Nechita (Wind River)" <ionut.nechita@windriver.com>
To: Xu Yilun <yilun.xu@linux.intel.com>
Cc: Xu Yilun <yilun.xu@intel.com>, Moritz Fischer <mdf@kernel.org>,
        Tom Rix <trix@redhat.com>, linux-fpga@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] fpga: dfl: release irq triggers when a feature device is removed
Date: Mon, 30 Nov 2026 20:04:23 +0200
Message-ID: <20261130180423.55358-1-ionut.nechita@windriver.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <awsRlTtDlPoQijA7@yilunxu-OptiPlex-7050>
References: <20261124145734.38683-1-ionut.nechita@windriver.com> <awsRlTtDlPoQijA7@yilunxu-OptiPlex-7050>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: VI1PR04CA0047.eurprd04.prod.outlook.com
 (2603:10a6:802:2::18) To SJ2PR11MB7546.namprd11.prod.outlook.com
 (2603:10b6:a03:4cc::8)
X-Mailing-List: linux-fpga@vger.kernel.org
List-Id: <linux-fpga.vger.kernel.org>
List-Post: <mailto:linux-fpga@vger.kernel.org>
List-Help: <mailto:linux-fpga+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fpga+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fpga+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fpga+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB7546:EE_|BL4PR11MB8845:EE_
X-MS-Office365-Filtering-Correlation-Id: 3b985d82-54cf-4282-405f-08df4f0c67d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|52116014|1800799024|10070799003|366016|23010399003|11063799006|5023799004|4143699003|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261021121427099003|261028144727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	ph9LwlhytfZCk3Ikakd4MPe565BJqOVIGCF6EvZY0GHhBRI6t6lcnL97B6V8eaGzm4aJMYkzqsmBTfO9zH1AXR7B/wz/YfYcq2QIhxcvNai4sKhJ6GCEGEt8NnI9PA4SHPgR/RMOjR6qfuRDX2w+kymPY1j/VbYS0s6Q+Q1eJEPgRNsOAKqwpGplct8ClM2XoI3L+9bDWi2tv/MM7LUyA68H85MfkPbfzIr68NOtJ61IKl6velItCGP0z6YrMpgi4vyKxrZySgyJX+WkC5TnkZS/zOmkMqHhuYvL8ukKvWAydJHFkkl+O3vypp78+ekY9awLTNalJIDEdAaJ5klDkN6wOxAd1sMVowUr4tv9XMk8bpqk+IIdsDWcvG1Afe3rgZcLjeH/jvyQtPHudKPtFFUAJi3s9UDHdb1HBBq4Qix61HSMO2jPxEzUxo2sXy3zcsQmLQNy4PTN42XZrWvD0lJbVTtkEkHw/u2owN9F3w1iomDLIxlenkHM7SPrAwCn4j69OYUcQQBW0mwRoaqFZowy+e5nH7AeNKS22aBZkHvFASJzflyulZJtoGeMwrTcWUNclkKPVq1UBeaNaiyXf0Buh0bZ+8rLfy20sQ+/QAfqj5vwciIBJAS6oO73eCAB600Z8ozumJcuP+N5NTWURw/3m7YRmprk2NGkYVJ+doU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB7546.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(1800799024)(10070799003)(366016)(23010399003)(11063799006)(5023799004)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261028144727099003)(261022105027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mO13wfyklFLihmnWhje1qHJWk4c6lNv5SS1f6ZToZNnKF6ceYXxNvM9YOUVR?=
 =?us-ascii?Q?7qC7AniaVMKvZ+8Y4NCBSDEM4QphpUFZ8t2IwiiOlISLbd4VkWG6+GHu+ANZ?=
 =?us-ascii?Q?+Nqk//MAHeSaZZSrans0CWi+64UbkoS7TDecC2tHhJTNniqSxTkls4EjChRa?=
 =?us-ascii?Q?bbnAU6nsAAcS23oXoh8hwfpP6sk1Wf5ue+eyZ5hc5jkhUYCBG82uT6jhsBql?=
 =?us-ascii?Q?3sAozggSLM67F/GARZLOLZwOHuAuGrfZEI7JH3go0pB8OtL9dikYHiFPg+S5?=
 =?us-ascii?Q?gC4ar7d/N7voQR7kn56dzUHMPTtY7gT8DLuG58tIcUtk+7+VnjzzHf/3WltY?=
 =?us-ascii?Q?fQANghywIFAGv4quWAO1hdGeFuC+8A/1sai4j2LxKFj0k6TyusG3+PcQX7lP?=
 =?us-ascii?Q?kCTnnaTsUgt5akSy5vioyik5IN4qeSbusKxjJePXAw3E7/mcp0JxfiwR/DH0?=
 =?us-ascii?Q?AhsNQL1z6BJHOsgjTiMce+q311L++KURNtXj/ynWw94lYuYED5MKPP1jxhZ8?=
 =?us-ascii?Q?XgrVuA5FM/7lqp3qCv/un7GiXcOn8omWQ2S2L+YgSq6kTq12/pkG82VgbftW?=
 =?us-ascii?Q?nGriZd4UX6D8ULPQysTwMLrppGYRXmCL2SEp2JpUNbeELDntnxjjzsupoOaC?=
 =?us-ascii?Q?dT8f5DXO28F3Bm3GQDzfYUY05Bl4fUfB4eVhRfVFTo6BIY+Rvxdw5SxfHCta?=
 =?us-ascii?Q?5BYyMixETt/2e/ZoSGdXQMyZrRukL7yVbBO+ZjiW7WEc3MYrt5GZIj/luql0?=
 =?us-ascii?Q?Un2sqkrQfaw75kjwH8fD152gKTa5QIlauY1+Z9gVZu8kKgdJ/EFc13ghvngb?=
 =?us-ascii?Q?vXJEgJjUZmPog3GbPcWzhiQYPfQpVsIcDmwp6NCwwBuLDZ0vGTb6JvNP8cIY?=
 =?us-ascii?Q?wINg/XsMlgGx4MfbAlOimEQSZMQZCY7icLzJzMFm25oU8w+Fl8YQ9Pc3bkuY?=
 =?us-ascii?Q?xvSqwDZsPdi04nJmaYwg/H8XjNufXjYppAah04LgmNiVSMoIvAHJg7WEzPaK?=
 =?us-ascii?Q?TR5fc890kJFz7OHaP5PundoZeO+ZAM9MzKfW+O+ph9Oud+DRZajACkEElfBo?=
 =?us-ascii?Q?wGSp1bss0+mjf74rw4YnhmvK1q0jZIzuuQCLWcoS2KFBUYvRWXJRHMNTIbq2?=
 =?us-ascii?Q?LJIOB55zcTNLy4btLDRS2tYu26BSM1XW3ATbBqIRXji8IgYviTrFISb7/Udj?=
 =?us-ascii?Q?v2ANGNFjd+9dyygZYq+7h4Vo1vy8nJwsPo8JrIjyWFwh+jacvms5CAo+jzaw?=
 =?us-ascii?Q?4PM2WUI6N8WfiDYkXETpjrwK48gJGQGBw6JEPxUr/2VcqiG5TvZ02e92s5gB?=
 =?us-ascii?Q?aTS5HMUsvIQsg6NyH7KNPYyt2AA7Hnjsb40SXV65xLj46qBAYod7i/yV9v4N?=
 =?us-ascii?Q?4g91j8RzFKblvFp6Fsoqe5ypCkYuCoKr7A4DlcO2DK2Q5x5/FmqQGzHHquwA?=
 =?us-ascii?Q?fs164/iR964xZEBabZqRoo0OH4EioLg4Or8HHrx37oBkxEqD6oAbmoOHH4m1?=
 =?us-ascii?Q?uh+GAz05mO0ZsDyduJam/mQ7EMESE94PgmNSmTzMWapULAzJQm31ZPM8L0n7?=
 =?us-ascii?Q?fSgJPewKMf0mwUgGL/u5WgSebYZFPa2pYKS6aG4+xHZDmbVfzaqoBjFo+7MY?=
 =?us-ascii?Q?s5DobF+mAZGFbsypLsFM/mrbNtryftX6t5YVQfCS8krdQ8UXuqPyyv65e+cD?=
 =?us-ascii?Q?rsvFa0fgXHMRloZ0IQ5Ku1WysJxXjgHj0cVSSWhrq+T9+L0uniKU5Qp6UjhF?=
 =?us-ascii?Q?+qIpQMvRSh8WUoWcb2vY8B3RicDLEJG7oHmx4ImcqzX/KGm6CDN65AkaCDfs?=
X-MS-Exchange-AntiSpam-MessageData-1: FoUb4BpNNxOTJs3O+X6+z+FoSoE7LoPRzjI=
X-Exchange-RoutingPolicyChecked:
	me5W/93JFO3QpYytO3EZ8Bj5quiC2pq4uTGIZYTduriV+HWyLHRa/jaszYLe9cinArnccxVoklc7r4UqhU1B29aHkO8yUPT2W79MbNKKSjsrihEcSBedWGUpqmpBbomdujqb8F3EPnx8nQ0ScKreM44aCpPjqbcQ4G+B1YUoU4smgmVcr4+t9CUl7okhjJkEvTcU3QgKfU0g0AwljuOKvWKNK2F//SigVITy2h0LKnKTS6GULq5472KhYUMAaV29NsCRXuPrEjJ6ietGiucok4cNSXqCroIuGEbMIimloqKPDvCpWX9I4brueQbqjdSpikrm5fvzbJEg1XlNcCcHvw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b985d82-54cf-4282-405f-08df4f0c67d6
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB7546.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 18:04:41.4234
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7A2l33vWjpuR4R0Ll/pWU5wM6FAxR7l4cGNE29gM/LI+QUkHhGjB9N1/wegbdLLG4UK3YgbuZNavx7hVjVOdyQ5CPj3RR+VDaEzCJX6qeQw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR11MB8845
X-Proofpoint-GUID: 3B44BGNj1k9ULTNjANZIeugeCyoAYMKX
X-Proofpoint-ORIG-GUID: 3B44BGNj1k9ULTNjANZIeugeCyoAYMKX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MSBTYWx0ZWRfX1jfevmPbxkWh
 IFfz8X7a6n0tr+eL8/4g6dfWlk0XKojUqx6zYY6mCU1Lv4yR6hlIUtVk2y7tjsiAsqlOaQ07iuV
 qeuZ71afWomIX45z6LnQ1A/3qmqTsaoDoQU0eAeUZoTavrlJlF66
X-Authority-Analysis: v=2.4 cv=NqBE4MdJ c=1 sm=1 tr=0 ts=6b0dbabf cx=c_pps
 a=YgMYVnznz+BeudKn4NjRPA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=G1jJg3NQk2HQBT4skKkA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MSBTYWx0ZWRfX/lkQPEf7KcQQ
 ap74+rHkxF0O8Z6RXAFT6lShn0vPWETNg+UsaeFe8DLcgr+U/ppmEmwYm/96CSwMQvdTuGRrvCQ
 IJ1xOWP3r3RbCvpg4Cqpe+vmfwSt/5o+4IuPBneMNFJ+mBsKNSvDr2sG3Krwm0k2xhlNqbl4/yG
 MsqPq5Wje0pEUIbGLRkFPYHjVbc580m+eJ7rZfwnGbnLXzaFnzJnzRsLuBMFn5WowiKZBe3Cnph
 PGLurVw4FKtWiA9SYbxNowVtpizPK4U8FC2OuQ3GHaomZ43L3Is+mtYOoLmwaeMHS5N1AOTGCz3
 kOpUn+OFc7fXi8/SO6euTlDzMrzyYlUn+rCKaVsGyO8QBLXO6G1TVEQn7OnKW4EXowfOTJHYS1g
 uLDnXdPU52pkU0LxpzJVan4Od0bLvOp7p5Njk0wTRkpPkrvH1NK/FcMuP3FehiZhGmVwRk4MLaA
 Pkx/ircZECs2hvhLL2A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1011 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300071

On Sun, Nov 29, 2026 at 01:38:29AM +0800, Xu Yilun wrote:
> On Tue, Nov 24, 2026 at 04:57:34PM +0200, Ionut Nechita (Wind River) wrote:
> > Release all triggers in dfl_fpga_dev_feature_uinit(), which runs on the
> > remove path of both the FME and the port device before the parent
> > frees the irq vectors. Do it after the sub-feature ops have been
> > cleared, so that the ioctls no longer reach the sub-features. The
>
> Why? I don't see dfl_fpga_dev_feature_uinit() sync with any ioctl.

You're right. fme_ioctl() and afu_ioctl() read f->ops without a lock,
so clearing it orders nothing. A DFL_FPGA_*_SET_IRQ ioctl that is
already past the check can take fdata->lock after my loop and bind a
trigger again, on an irq that is about to be freed. That sentence in
the changelog is wrong.

> > release() handler then finds no triggers left to free.
>
> I don't think this method makes things clear. Now the problem is that
> cdev operations don't sync with pci driver remove, so make them synced?

Agreed, and it is worse than the irq leak. Since commit 39ea74e33edc
("fpga: dfl: factor out feature device data from platform device
data"), the feature device data is allocated with devm on the PCI
device. Once dfl-pci is unbound, a release(), ioctl() or mmap() on a
device file that is still open uses freed memory, including the
release() that v1 relies on.

Please drop v1. For v2 I am splitting the fix in two:

 1. Sync the file operations with the removal: a rw_semaphore in the
    feature platform data, which the open cdev keeps alive, held for
    read around open/release/ioctl/mmap and for write in
    dfl_fpga_dev_ops_unregister(). That marks the ops as unregistered,
    so later calls fail with -ENODEV and release() no longer touches
    the feature device data.

 2. Release the irq triggers in dfl_fpga_dev_ops_unregister(), under
    the write lock, once no ioctl can bind them again.

It builds, but I want to test it on an N3000 first: removing the card
with the FME and port files held open and irqs bound, with SET_IRQ
racing the removal. I expect to send v2 in the next few days. If you
would prefer the sync done differently, let me know and I will follow
that.

Thanks for the review,
Ionut
