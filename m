Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798529078;
	b=kMx2l10/ReQCScuLpZu8sRTuZhqTIlaI7YoI+DSMd944xqCe7z7JLRGEx2QODTdRQyeq
	 OXM1vPylcbV/TZ3x6LJeEPYW4x7nfKkum1cM3lN2O/dTRfUPfsA0oPaFm+qpQvXyPwvQ4
	 EZx8oQHUxTpr45KOt1O8m/u2pADXrm82jdt7lZeLbhmtGRcUTehKFp8a0HaO2DC2sCgVK
	 vHA7l7Oz6h3mXMkQqiKOIfothDwzjlWTC6gk3/EKsT8LZ9+fxt8va7QN7RgzlRwfibogv
	 8Ku68xxciHLAPQ2etr7ZEr8hQACuZ0u5YSwQXmyAErIs8kZl9Ks37+4TO4hoMDdrA/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529078;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=sc3wULWkp7Q8CQsfluy88iYggH88S8Hoej23kXnRFsA=;
	b=35mzipzR2fPgTQx/9wnbHMjtwWlKPSJOidhGo3IAgl+H18J/EO98bu/VVXC/BKOfOr/j
	 qG4bAzb9BqxCB10aR/opeTJQYwATHUI1aip5rpU2TqlTQfRLb4Dg6kC/Ufye58Ny9lhMg
	 MNvRf4G+F3FU5Na3w2PbTC0Kuj4KUhaGxl88Zsu7Jg/vyte16l7Gpc173OecyZeJjXK5L
	 e+SFhVEZNAxeMHgI7ifpDqxIUXXpLLrHFhE57toXAR1AOHzYP1RHLM9VHgmZ1I2fhIdZR
	 MF3dHSiWloGRz5b1nytMYuU2YFiRsB4Y1m91uuxDWQs82VOb9urmb4m5haAX0Z1FpuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=UKBN10TD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.42
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012042.outbound.protection.outlook.com [52.101.43.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9166606A31F;
	Tue, 29 Dec 2026 07:24:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9166606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=UKBN10TD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AfUbukE2DM1Kklpq/7aDOluw9cOD8SdPxK/5oxJVVj2DYWY9oNqB+P7H5kvcZkPQay1gBw+Y8S3GLNqGyY3AyYBf0UOro5XgRb8oRnzXPGnGa3jQMoDgKQLHWLFEHTM0UUT6kihzNiREYIXhS6GK+nl6EreZSW+YTTEYp12L6dxWhB3BiPgQV8pyKrqYrvjaU4mONIOXVnPg+Xz/W00kaqqnCySNdiy84DjjyXvYmUt8huFuisS1Bp0XciMX+31kFeNjqqUyFNo8GcTtRjqvHuZqYViTfo0cs5MDSr9mnkppZ0kgxVReAwYyGXfsMWM8SUTlMEQzb+2vBGL7buL8NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sc3wULWkp7Q8CQsfluy88iYggH88S8Hoej23kXnRFsA=;
 b=hyRBmoQAB/KywRYs310AN3acuil7/L3Ih+O2fX7wqN+/upCvV4mXMxO8fzy2qJUYliS0pAIButnm4B4Q9l0Az3Bm0fvsmMGyJwWByonD9tGWttLZWvWV2HtfAAtuP35iKULA9P/qGg65VKeTrCEZ48xDJIlHA1RuHaSkM5j4I//waGpWeHFYf+0DJ3rT4AYNzdXRtsTHvuL9nFoHnVg7IEuXe5e1rgaLQOmXyL5JKf9+CZr/rsOL1TlL1wpoLZo3+sZGMT57lLVhf1dfE7rsuos+iq1P/6Vx5dUCelmJnWzvoEOz34e3x3XKJbyxfGO+Uys2111oiXQzuku2B5s6cg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sc3wULWkp7Q8CQsfluy88iYggH88S8Hoej23kXnRFsA=;
 b=UKBN10TD7ALg1CD+7Nu0Dw4iCE8jHzDoXBHdU9acnAu1jTBrW6EUsiQiATS5/ZBtlNtwHqE+gMa1716BOFbffYiIlocAI8iVVKTWY+VeZhvJTCQveEp8IGgD/P19mWaSVkZP8oIUccEVIjz5Qxi3t2N7joX6wMTfCb9aT/2dUKqnnyid1XsAXTqYrwqEkHhQChJaDtBeZnmhP7ST2DQpaZduBcF6WNyGUzLxKVGF0ZR5WCGp3jrVtWNri7x4Th7ZI67Qk24nu4p2tAZPvEYWJtdbfaoFkop/dHQcE8J3B44tVI3vFbt8QphyfL86AuqGK04tFk/MGsUVFx0r6BNg3g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from CO1PR03MB5937.namprd03.prod.outlook.com (2603:10b6:303:6e::18)
 by SA3PR03MB7492.namprd03.prod.outlook.com (2603:10b6:806:399::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 07:24:34 +0000
Received: from CO1PR03MB5937.namprd03.prod.outlook.com
 ([fe80::f970:684e:8c80:91c3]) by CO1PR03MB5937.namprd03.prod.outlook.com
 ([fe80::f970:684e:8c80:91c3%6]) with mapi id 15.21.0755.012; Tue, 29 Dec 2026
 07:24:34 +0000
Message-ID: <d5222415-d553-432c-a74a-961ee3def077@altera.com>
Date: Tue, 29 Dec 2026 15:24:29 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] fpga: altera-cvp: Handle truncated bitstream with
 padding buffer
To: Xu Yilun <yilun.xu@linux.intel.com>
Cc: Moritz Fischer <mdf@kernel.org>, Xu Yilun <yilun.xu@intel.com>,
 Tom Rix <trix@redhat.com>, linux-fpga@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <3c1bb384cb9cd5bb35b3c7e68a4feab95ef4ad60.1794987679.git.tze.yee.ng@altera.com>
 <awriD1uAiBgmq0Rk@yilunxu-OptiPlex-7050>
 <17e00dfd-c744-45e3-aba9-e404210bc481@altera.com>
 <axATq9NJip66ac8Y@yilunxu-OptiPlex-7050>
 <bfdd3c1a-70e4-4839-873b-ca21e488ebc7@altera.com>
 <ay3iZiJ/TviKTYGX@yilunxu-OptiPlex-7050>
 <5442c78f-a229-4374-8af1-0a60ce43f33f@altera.com>
 <azM1cNh2zulz+U1W@yilunxu-OptiPlex-7050>
Content-Language: en-US
From: "NG, TZE YEE" <tze.yee.ng@altera.com>
In-Reply-To: <azM1cNh2zulz+U1W@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY3PR03CA0003.namprd03.prod.outlook.com
 (2603:10b6:a03:39a::8) To CO1PR03MB5937.namprd03.prod.outlook.com
 (2603:10b6:303:6e::18)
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
X-MS-TrafficTypeDiagnostic: CO1PR03MB5937:EE_|SA3PR03MB7492:EE_
X-MS-Office365-Filtering-Correlation-Id: ce3846ce-f0ae-448b-de2b-08df657cc960
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|1800799024|366016|23010399003|11063799006|56012099006|4143699003|22082099003|55112099003|18002099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	smBcrRAEHbieL7Pbf/HDPI1NmUsNuKVbG17zfk25dulIbQXet8mzD4TW3WhDQ/vI+KcCft9ftYm8l2dBedy+ETrNvdXIbWDYlyNuz4trgKfs24+Frq52klDNgRIGqhgegzdpmrZrbXO1Cjue/In0mJQ4/S0flerYEruqo6mfyXT0/wvK3gLvx+hWaLqRwtHwcD8GxGHXYOgRHLYc+Sjm1GTc3uXLSDQoVtsjq/IQQ6pm3r7neIGUjIcLlgTSIGDS60ksaOND8SwJwx2IYfW+ok1g/GmS+CgS+FnwqZ0Mb13ZRgN3GqBD/xWNllWHGnIYO7rdwAcEEONDkwd0F16qHLcHXebBcRKrLB98BDSmp0BZ8uB9ZfOuOPKmrXHWwA5S1xAbQTCI93pa69//13La7EAl2FtQJgd3Wlr+0uBrJG5g1qOIAYnbzA5a7NiKeKINZPDiaAApcSJIaoW2YuF6ly5UzrIfdDoN/25zR6U9aVhW6gr5xUFqO47aN21AmIt6kEeuecjO69nZx4wme16hSKX1rWy3okYHgx49eo6GVQXbUwJxGXRDw0+BixZ34of6Ftht4xv86I3hpEDoWzUVeyRxHH8z9PSizw5soy5Y6fMEO0z9KYiha+zBnK4ZcT1oPnuMnmYG71JjK2BsULZABGeUrjw5KF7jDKmX3psFeY8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR03MB5937.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(1800799024)(366016)(23010399003)(11063799006)(56012099006)(4143699003)(22082099003)(55112099003)(18002099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Zlo1TzN1ejBGVEtBUU55eUswYkxwbEdvUHRlMGdjZzFBWDJJbFhtN0ltRXJX?=
 =?utf-8?B?OC8wNXJuM2d1QWozdjhxNGtCbFdNVFhRQWpUVGFKN0xDTE9vcEEvQjVsWDVn?=
 =?utf-8?B?WXhFOSs4RDhJN2RaYm5hcXM1bzRRME9ib2xxQkdnd1J6amxJaVZCTVdicG5k?=
 =?utf-8?B?VndiUnV6ekpNNGQzNjMrUzlNaE9LUmZ4Nnl0QzBtQnBrK3ZJL0V1NWZudnhR?=
 =?utf-8?B?dUhRc3lobkg1NXNRRG5SbFcwZ0hnR1JPVUFCVkJWNkVMMFgvVHBEVXJIVGdP?=
 =?utf-8?B?WENDWmJzOHZJUEl0RG1ES2pVVGphU3pkYnBmZ1hwYklQWjZpVVI5blMvb2RU?=
 =?utf-8?B?QlF6WXh1dlRFVXQyWk54NVZ6cUtRYVRhQWhreWgzcjlSbHdwUmFxL3ZEQmhl?=
 =?utf-8?B?OEdOUVBEbDhWSlZyMU1Tb3NCeUhxRWJSK1EyT0hhekdvZTNYcTN3amwrWTdB?=
 =?utf-8?B?YUpZakJENU96dFlGQlpkYUhsYVJjWGpCWjR0NlUyYXJSZnFESDZEMG01NDJY?=
 =?utf-8?B?MUNIRVFHaUNZRUw2VjlLWjVJdXhzSTVremdqajhEbFkwTEY2YU52NzhFL0RI?=
 =?utf-8?B?OTFpSWJBYk9HMmU3U1VjYllmMVdpVThIZDlQejF2V3BlcWZnUDNhSHdDUEdY?=
 =?utf-8?B?QTlGYmVMMG1lZjZTYll5M0FwWmpieVlOUGpiNWFnaUNlQk1NaE5lZXllZXl4?=
 =?utf-8?B?ZEhHMXFsaE51MVhjM3d3V3JaOCtJT1RQT0dwR3Mwa0xjV0ZuT2U3aHJsYmIy?=
 =?utf-8?B?b0xsajdEMkZDU0xXaTNBQTY0VmJmdS9lejNoVzVsaEkvbmlSeDh3T240NXlJ?=
 =?utf-8?B?RDFrRGtoZlRHNzg2TEg0VkVxMk5NSVIwRG0xdnNpUys1Q1FMZ0pRV1Z4Q2NY?=
 =?utf-8?B?TWFZYUpZdit6TXBEVjBmWTdVQnFGcjVLeUJ2NnlUUmJxdFpxMzl1OWNUOFVE?=
 =?utf-8?B?ZFE5MFhVUWEwVURBTXRxS2J3WG1hazBIeEU5ZDFhYUhyYVFnQmdBUldMSUh0?=
 =?utf-8?B?eHZ2SzljdlcwYVVOTEZwL01uMmwzbHQrME5YRklrT21tVURiY0taaGUzdHpC?=
 =?utf-8?B?VGRTTXFDU0l2UHlsRGtuZGZ4c0hreEpTdEg2SjY2aVlCUXVEcWYxb3QxczNO?=
 =?utf-8?B?OXM2MnoyUTQwVWsvOWpxUjFzR0ZsSm1lYnZCbE5OVE1CVnE2VzBUeUYrKzE0?=
 =?utf-8?B?dW1tQUNUbDBYL2VmYUZzSDVNRDk1amQrZ1RUbFZKeFI4RWtXd3JuaXVRcDZI?=
 =?utf-8?B?clUxV3hiam5UK0ozb3FLYXZhZk4yMVMyU0FVdnpEVWV5N2h3NTZJNkV5WjE4?=
 =?utf-8?B?eXEyYVhDS2pmK1VnK2xJYjdjcFBrb3VVSFptVWlMSzREZ1JMQWduaktaalZn?=
 =?utf-8?B?Rml6VkU0a2oxejVDd3BuZlU2SFE3TTZGMXd4OGh2ZlMyb2NsUll4d0ZzYlBF?=
 =?utf-8?B?Q2hYWlpLSnViRHVzRldUNFRlcXdMNGxsaGZwMTRNa2RRWWVDUWlXT0FScjh6?=
 =?utf-8?B?Q0tRSkxYK0NOeXNiRnY0SVNzK0hiT2dkcU8rQUJBN1I5VWM1cDUyZ2FJVUNP?=
 =?utf-8?B?RUtseUFucE15WlFPUU8xWGdWQjAzalNMVzIrZkJuWWpYZHpIbmhPcFlKeGFN?=
 =?utf-8?B?c2pyTWx4N2paUWx0dk5nYW1aZG9rcXpsYk9JdllCUUpvTk9kR2xLSmVJMzRC?=
 =?utf-8?B?Ri9JWVUzcXpiRnlCYTEwZnkxaGpRaFUxVGJoTUlKclFDK0trWkdEOWd6SHY4?=
 =?utf-8?B?djRtZm1rSkcrYm5rUHh5N2tCNjFwOFJpTHV3VkY1a0poWkVJeGR1U2I5NGh5?=
 =?utf-8?B?RkpVcGdSRUxtSlhJa0tnMjVXcTBnbEVjY00zZ2duTjQyL2NzWEtxS0dHdmZ5?=
 =?utf-8?B?d244ZG90WnYvcmRFNEN1VzBTWjlMWW9SQW9qTWRWejFVN24rYXErTkV1NitO?=
 =?utf-8?B?TnR1aUFXbFlEVituaTBGL0piZjBSQVFEeEhQTEFDMjQxcUZyYkc5Z0FKeXYz?=
 =?utf-8?B?TU41UHJVazZJZi9MRC9XUEtjUmJZdVdPS2hIL0tKOW9VaFZ5OTVxVjYwcVpE?=
 =?utf-8?B?eFoxOTFBNXpQYWtUZnE0elF1bHkxa0pNRnhBVXNUTmFUdWRFU3RsendGbzF6?=
 =?utf-8?B?Q043WFNLZTZTNHRVT29qV01CVmg1ZXBsbU9SWDQ1MlJYQnI4akVpR2VtWngv?=
 =?utf-8?B?RlVLM2ttTDYzd3RhZlFGNyttWVMrZ3JVc3M0dW9hREdrL20xZWFoVU5OV0R5?=
 =?utf-8?B?UzUwczRGQWladGsyR1JRZjVEMnNRdjkwRkFzcXpUN2hnenNOdWJWOEF1d25K?=
 =?utf-8?B?OWJjWU1PeFNTL1hNMFhxYUxQRkhXaFpDMU85Zi96RG9yNkcxaVZYQT09?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ce3846ce-f0ae-448b-de2b-08df657cc960
X-MS-Exchange-CrossTenant-AuthSource: CO1PR03MB5937.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 07:24:34.0796
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sMjIxe437zoYD0kOENjUIqfbR2sQd2pRgT1Tb8rkKySMPsnCyENyHJPomUdQ67ViqcQaYrIxj9q6R4K7LBQj7A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR03MB7492

Hi Yilun,

On 29/12/2026 12:22 pm, Xu Yilun wrote:
>> The check only applies to credit-based (V2) devices; V1 devices transfer
>> one word at a time and are not affected.
> Isn't the word unalignment for V1 also invalid?

Thanks for pointing this out. I will look into the V1 device handling
separately. For now, I prefer to focus this patch on V2 devices, where
the short block stalls the device and I could verify the fix on
Agilex 5. This patch leaves the V1 path unchanged.

Would that be OK with you?

Thanks,
Tze Yee
