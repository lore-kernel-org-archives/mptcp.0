Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318320;
	b=g8gLaOs8LxzNeYpygPN9NQwnEZNn4BkSi4nrnmqByN95Sk4cBzJf2OHfCifqPMPl8Eh1
	 zz1fktrA6AAUU2jXhcBBbBUmitEIEDlU5Dwri3p0QG4nxB+yfOm3sy7REfb0E+uhNW9cb
	 Sp1iOoXfkKuECI+EzQiQROXMhHA+zHVkC4u9XJt8mBzLl+VFsZ/fsScs/f+Tyiqjd56wQ
	 AsesEHbDlhMOE7R+IGccRCZ77M2TIWO/gHnxi6mfEAW2vDzK1kUxf+t5fklMsLWvorc4R
	 FtYkN3vyOkLo6JSfTkPHSIztiXQm1F27U/aJeQOTWu0qp0NZ5c8mCA5WH/Gq/c9b60w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318320;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:References:From:Cc:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=HTFhm08sqYbpC5hHUCK1soqAHd5QrPuw9ria60pzQ0E=;
	b=RDVNVAgRaoaYE/k4d21NP1WINu0Lr1clLp+AT9OQIkjsn+WJHNONXJH1/9CitaLVD/2d
	 AUH1aThsCSua2/aoKP9VRUtenIPaMevEX3w9ynmNBEQBuP3jp7+Z5SV9h0GFazLlfg4l9
	 ON+slUriwAjMaFioFpsow2e09HtqdLX1VTPzkdmC51m1qvHJ6qUF2fRFR3vqVyhEz+BjJ
	 8Ki8Cm2OG/w6dd94y/5q4kz38wZxsqsNMM/G9Tn1vah1U589eWx1HTdUBXyqYAawhm5dd
	 tQZylDDWLilrGedDKLwp3xJSXGOF68bJ5tv7WKY+vwnYoMHf9y9mVdVuOUwR18akjOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YB4eWdeR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 288B7606A332
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 17:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YB4eWdeR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C520C1F00899;
	Thu,  3 Dec 2026 17:18:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796318319;
	bh=HTFhm08sqYbpC5hHUCK1soqAHd5QrPuw9ria60pzQ0E=;
	h=Date:Subject:To:References:From:Cc:In-Reply-To;
	b=YB4eWdeRM0MMjcgAMrDZraBisT3rsNNZWV5pCS0Y/xUTD6qIw/euswJA9vAAytvmA
	 srEkyDxNoUbhs2k2zRr3at+EjVCydakWDoVOWZzLB45HjWJSKbwlrycNl991FRsKeB
	 CZUARfIUcMoD22sH/OssPuboQEsuVM5ge8cZKoibH25Blvsxif43tDf0My02r4L8/j
	 heJMkO0w/5M3TmMvDNr9aHeT3uVhR4cwIWT4FNt2IjxdSsuI+9CBVq6tP1NSnsyMYB
	 4Q1DWsXBn16zIoX6ofEfJPhDKo3Os9SXUIlR++mCTeuvTQNo1+VAh5wOg6c+//1ez2
	 MWF1MQOibfyFg==
Message-ID: <300a022f-2daa-42e2-9ebc-cbcbcb1711f0@kernel.org>
Date: Thu, 3 Dec 2026 18:18:36 +0100
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: MPTCP WAN failback measurements on v6.12.51 and v7.4-rc5
Content-Language: fr
To: zibuyu <zibuyu423@gmail.com>
References: <179630947107.20.1865277057750003534@gmail.com>
From: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <179630947107.20.1865277057750003534@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 03/12/2026 15:51, zibuyu wrote:
> In issue #581 a long-lived OpenWrt connection stalls after WAN service
> returns and the remaining cellular capacity drops below the application
> rate. A fresh connection can use the restored WAN. Here are measurements
> from the corresponding topology on two upstream kernels.
> 
> The QEMU test used BBR, the default MPTCP scheduler, the in-kernel path
> manager and a 10 Mbit/s upload. It removed the WAN endpoint, brought
> the link down for 32 seconds, then restored the route and endpoint at
> the original address. Eight seconds later it took two of three cellular
> paths down and limited the remaining one to 2 Mbit/s.
> 
> Aggregate acknowledged throughput in Mbit/s with high-resolution timers:
> 
>     Kernel        Existing connection    Fresh connection
>     v6.12.51                     9.99               10.00
>     v7.4-rc5 based              10.00                9.97
> 
> The existing-connection rates cover seconds 100-180 of the upload. The
> fresh connection was measured over seconds 5-15 under the same final
> link settings. MPTCP_FULL_INFO showed that the original WAN subflow
> (ID 1) stopped acknowledging data during the outage. The new same-IP
> WAN subflow (ID 5) had already acknowledged data in the first sample
> one second after restoration on both kernels.
> 
> A separate carrier-only experiment kept the original TCP subflow alive.
> It took about 24 seconds after link-up for WAN ACKs to advance. The TCP
> backoff was 7 and the retransmission timer was about 27 seconds at
> link-up. This offers one way to distinguish the two cases in a trace.
> 
> The sustained stall from the OpenWrt report did not reproduce here.
> A subflow ID, bytes_acked, RTO and backoff sampled before and after
> failback on the affected router would help identify which case it hits.
> 
> Codex prepared the test harness and ran the emulated experiments.
> https://github.com/multipath-tcp/mptcp_net-next/issues/581

If that's not an issue for you to comment on GitHub, please continue the
discussion there instead of splitting it here.

So from what I understand, this issue is still visible on v7.4-rc5.
Thank you for having reproduce it. Feel free to share the reproducer on
GitHub.

BTW, did you try our 'export' branch? Also, I'm working on additional
improvements around the scheduler, it might be worth to wait for the v3
to be sent before working on a fix:


https://lore.kernel.org/20261031-mptcp-sched-opp-retrans-v2-0-e9c4a30f6841@kernel.org

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

