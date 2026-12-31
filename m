Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721427;
	b=IP+MDjzO7qgi1AHMC9YfxTSV6uRvbURjq200B07QJfMpsriXddNBegmRijZp4mCB6lDL
	 2biXUWy7CS1lwPJ696dBx8KdH3GejnbvCJWGNAB8CAI7QW98R86gWWiejT5y5NIJg1lDr
	 ecdPr4orVexeg/wjlcFrIILemkE+fKn0r/VnwFNYt0MOpJARXHlvT20rStL2ndpoyxaZ2
	 3QHQHsVvCp/FVOrGnYIYC4LfLHOHFOMA8JGa1sFD7YQZyP7ziE8OL+aRLhFsWHCPupGfE
	 9bDtMN3lDCIGYz9ggGvTYOlueXGfB4PsdoF8KK1hIg8CYDsKDtGQZNVS5j8N9+ceVVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721427;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:References:From:Cc:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WiXsYnwuFuMGefs9HQouRtYMcOYBToMZFSQvkykPyrU=;
	b=44OWDHC9sDVyWdd0g2nuthEmFm+ujQXJqbNzpzzBx+NTL0w94ycplKpChDBD6BhaXjc+
	 JLg0iwjdzJKoX68vg71M/5qlII33MnJLxIyWglRtMP5gzywMzDsZrrZq8fCS1K2wjnpWY
	 QQluGSGIGbNluhL4ewJHrgEnK+42qzLyI19EUhiIowVbeWhc5jelkC7I3kv5IvCYLkX1/
	 fY3WF2nHZR8nZ1S07SrRqJ8AOu0pWacW3WMr6uDqq4AIYowOw27Fz3yZMz0cfa6ydPABL
	 mWnelUUPukQRhhqNYBIpGVMKQZPaHlHVs5sPF3yhW+vbxkAH2L/v/PsVPADOwCcxOUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+CakpwJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D9D1606A31F
	for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 12:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+CakpwJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AC931F000DA;
	Thu, 31 Dec 2026 12:50:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798721427;
	bh=WiXsYnwuFuMGefs9HQouRtYMcOYBToMZFSQvkykPyrU=;
	h=Date:Subject:To:References:From:Cc:In-Reply-To;
	b=Y+CakpwJvyexrfVLOIgDc4diVfGryyg74za9L3Y09Y1XWmUWGPMKLezDM0On9J2py
	 EOZjG5MRRDj3qgUcXwv6ue8azMpSBDWcFwaoNmpKQ862zj0mcQ6yPJ/iszHkn9GuKl
	 9PAAeaDGKokxjt7JwM3WRuCj34zcwr/Jz/oDAAXv575u18MyqdA1IE7IaKNo14L7zn
	 LmhGLmKUGli/T58uluaQf9weWidh03SmhOeMxzj+EuJtqGZzv+iSshNv5b5ExvL6wh
	 339V/CdXxOq7sFhNOqjYYcEzH3O+RLdKgIuC9vtSzaJctWlkc/g6oQTZ0BzHZnQ0Ur
	 /o5OoKUY9DX/g==
Message-ID: <005472cf-135d-442c-a3a3-e1e92a616054@kernel.org>
Date: Thu, 31 Dec 2026 13:50:24 +0100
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
Subject: Re: [PATCH mptcp-next v2] mptcp: use the MPTCP estimate for subflow
 rcvbuf growth
Content-Language: fr
To: Lin Lei <llleigoing@gmail.com>
References: <20261230044731.453042-1-llleigoing@gmail.com>
From: Matthieu Baerts <matttbe@kernel.org>
Cc: MPTCP Linux <mptcp@lists.linux.dev>
Autocrypt: addr=matttbe@kernel.org; keydata=
 xsFNBFXj+ekBEADxVr99p2guPcqHFeI/JcFxls6KibzyZD5TQTyfuYlzEp7C7A9swoK5iCvf
 YBNdx5Xl74NLSgx6y/1NiMQGuKeu+2BmtnkiGxBNanfXcnl4L4Lzz+iXBvvbtCbynnnqDDqU
 c7SPFMpMesgpcu1xFt0F6bcxE+0ojRtSCZ5HDElKlHJNYtD1uwY4UYVGWUGCF/+cY1YLmtfb
 WdNb/SFo+Mp0HItfBC12qtDIXYvbfNUGVnA5jXeWMEyYhSNktLnpDL2gBUCsdbkov5VjiOX7
 CRTkX0UgNWRjyFZwThaZADEvAOo12M5uSBk7h07yJ97gqvBtcx45IsJwfUJE4hy8qZqsA62A
 nTRflBvp647IXAiCcwWsEgE5AXKwA3aL6dcpVR17JXJ6nwHHnslVi8WesiqzUI9sbO/hXeXw
 TDSB+YhErbNOxvHqCzZEnGAAFf6ges26fRVyuU119AzO40sjdLV0l6LE7GshddyazWZf0iac
 nEhX9NKxGnuhMu5SXmo2poIQttJuYAvTVUNwQVEx/0yY5xmiuyqvXa+XT7NKJkOZSiAPlNt6
 VffjgOP62S7M9wDShUghN3F7CPOrrRsOHWO/l6I/qJdUMW+MHSFYPfYiFXoLUZyPvNVCYSgs
 3oQaFhHapq1f345XBtfG3fOYp1K2wTXd4ThFraTLl8PHxCn4ywARAQABzSRNYXR0aGlldSBC
 YWVydHMgPG1hdHR0YmVAa2VybmVsLm9yZz7CwZEEEwEIADsCGwMFCwkIBwIGFQoJCAsCBBYC
 AwECHgECF4AWIQToy4X3aHcFem4n93r2t4JPQmmgcwUCZUDpDAIZAQAKCRD2t4JPQmmgcz33
 EACjROM3nj9FGclR5AlyPUbAq/txEX7E0EFQCDtdLPrjBcLAoaYJIQUV8IDCcPjZMJy2ADp7
 /zSwYba2rE2C9vRgjXZJNt21mySvKnnkPbNQGkNRl3TZAinO1Ddq3fp2c/GmYaW1NWFSfOmw
 MvB5CJaN0UK5l0/drnaA6Hxsu62V5UnpvxWgexqDuo0wfpEeP1PEqMNzyiVPvJ8bJxgM8qoC
 cpXLp1Rq/jq7pbUycY8GeYw2j+FVZJHlhL0w0Zm9CFHThHxRAm1tsIPc+oTorx7haXP+nN0J
 iqBXVAxLK2KxrHtMygim50xk2QpUotWYfZpRRv8dMygEPIB3f1Vi5JMwP4M47NZNdpqVkHrm
 jvcNuLfDgf/vqUvuXs2eA2/BkIHcOuAAbsvreX1WX1rTHmx5ud3OhsWQQRVL2rt+0p1DpROI
 3Ob8F78W5rKr4HYvjX2Inpy3WahAm7FzUY184OyfPO/2zadKCqg8n01mWA9PXxs84bFEV2mP
 VzC5j6K8U3RNA6cb9bpE5bzXut6T2gxj6j+7TsgMQFhbyH/tZgpDjWvAiPZHb3sV29t8XaOF
 BwzqiI2AEkiWMySiHwCCMsIH9WUH7r7vpwROko89Tk+InpEbiphPjd7qAkyJ+tNIEWd1+MlX
 ZPtOaFLVHhLQ3PLFLkrU3+Yi3tXqpvLE3gO3LM7BTQRV4/npARAA5+u/Sx1n9anIqcgHpA7l
 5SUCP1e/qF7n5DK8LiM10gYglgY0XHOBi0S7vHppH8hrtpizx+7t5DBdPJgVtR6SilyK0/mp
 9nWHDhc9rwU3KmHYgFFsnX58eEmZxz2qsIY8juFor5r7kpcM5dRR9aB+HjlOOJJgyDxcJTwM
 1ey4L/79P72wuXRhMibN14SX6TZzf+/XIOrM6TsULVJEIv1+NdczQbs6pBTpEK/G2apME7vf
 mjTsZU26Ezn+LDMX16lHTmIJi7Hlh7eifCGGM+g/AlDV6aWKFS+sBbwy+YoS0Zc3Yz8zrdbi
 Kzn3kbKd+99//mysSVsHaekQYyVvO0KD2KPKBs1S/ImrBb6XecqxGy/y/3HWHdngGEY2v2IP
 Qox7mAPznyKyXEfG+0rrVseZSEssKmY01IsgwwbmN9ZcqUKYNhjv67WMX7tNwiVbSrGLZoqf
 Xlgw4aAdnIMQyTW8nE6hH/Iwqay4S2str4HZtWwyWLitk7N+e+vxuK5qto4AxtB7VdimvKUs
 x6kQO5F3YWcC3vCXCgPwyV8133+fIR2L81R1L1q3swaEuh95vWj6iskxeNWSTyFAVKYYVskG
 V+OTtB71P1XCnb6AJCW9cKpC25+zxQqD2Zy0dK3u2RuKErajKBa/YWzuSaKAOkneFxG3LJIv
 Hl7iqPF+JDCjB5sAEQEAAcLBXwQYAQIACQUCVeP56QIbDAAKCRD2t4JPQmmgc5VnD/9YgbCr
 HR1FbMbm7td54UrYvZV/i7m3dIQNXK2e+Cbv5PXf19ce3XluaE+wA8D+vnIW5mbAAiojt3Mb
 6p0WJS3QzbObzHNgAp3zy/L4lXwc6WW5vnpWAzqXFHP8D9PTpqvBALbXqL06smP47JqbyQxj
 Xf7D2rrPeIqbYmVY9da1KzMOVf3gReazYa89zZSdVkMojfWsbq05zwYU+SCWS3NiyF6QghbW
 voxbFwX1i/0xRwJiX9NNbRj1huVKQuS4W7rbWA87TrVQPXUAdkyd7FRYICNW+0gddysIwPoa
 KrLfx3Ba6Rpx0JznbrVOtXlihjl4KV8mtOPjYDY9u+8x412xXnlGl6AC4HLu2F3ECkamY4G6
 UxejX+E6vW6Xe4n7H+rEX5UFgPRdYkS1TA/X3nMen9bouxNsvIJv7C6adZmMHqu/2azX7S7I
 vrxxySzOw9GxjoVTuzWMKWpDGP8n71IFeOot8JuPZtJ8omz+DZel+WCNZMVdVNLPOd5frqOv
 mpz0VhFAlNTjU1Vy0CnuxX3AM51J8dpdNyG0S8rADh6C8AKCDOfUstpq28/6oTaQv7QZdge0
 JY6dglzGKnCi/zsmp2+1w559frz4+IC7j/igvJGX4KDDKUs0mlld8J2u2sBXv7CGxdzQoHaz
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261230044731.453042-1-llleigoing@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Lin Lei,

On 30/12/2026 05:47, Lin Lei wrote:
> MPTCP measures @copied across all subflows, but tcp_rcvbuf_grow()
> subtracts each subflow's own estimate to compute the slow-start delta.
> 
> As Sashiko pointed out, the delta can underflow on a subflow with a
> larger MTU. If @copied barely exceeds that subflow's estimate, its
> window may grow too little. A subflow joining mid-transfer can have
> such a low initial estimate that sk_rcvbuf jumps to tcp_rmem[2].

Thank you for the v2, it looks good to me:

Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>

Here, the consequence of the underflow is missing: sk_rcvbuf also jumps
to tcp_rmem[2]. Also, it might be clearer to use 'msk_space' instead of
'old_space'. No need to send a v3 for that: I did the minor
modifications when applying the patch.

I asked you to target mptcp-next, but at the end, I applied it for -net:
I have a series for -net [1] making this issue easier to reach, and your
patch is now required before it. Good timing :)

[1]
https://lore.kernel.org/20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269@kernel.org


New patches for t/upstream-net and t/upstream:
- e18266ed5cb4: mptcp: use the MPTCP estimate for subflow rcvbuf growth
- 6af463a7d6c8: Squash to "mptcp: use the MPTCP estimate for subflow
rcvbuf growth"
- Results: 1776b95bdeed..0275817ea36a (export-net)
- Results: 36f2d82398e9..7809ea645620 (export)

Tests are now in progress:

- export-net:
https://github.com/multipath-tcp/mptcp_net-next/commit/18833ad14ab134dc8eb9f09a16018cbe440cc4e8/checks
- export:
https://github.com/multipath-tcp/mptcp_net-next/commit/f381bffcd260f2f58c7631a7ae1f1f20e6b48f94/checks


Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

