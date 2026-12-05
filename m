Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480201;
	b=rwqTpeUS9N9ijqB3ceUaFPoVUbLyU5lgC7gutni2p139e/NlJjQMgNTz8Kj058p1ofxN
	 O9XtxigNjq98sVtO8zEp4qtivh9W+vZfWdf7lm0v5pyJeVlBNYA4f460Mg/lDfbEbN5b5
	 o43CShenzIJhWVZdVyXaTbBC7n7HM/fuHUx5A7kEMWuNbEv1iFtybtY4m51ukU02qRAR1
	 FUvnC7PbarsKhQvhSrap0csqpQfvNyY3sHiUwGmLPu73rUEsjPDoSImN7D640KYBwzgJl
	 11QiVwfcNmqij0I+0ZnrYfyQA4Fs7pkv3p7JfEhjHZF6kEiNwaeRdPa2ZL9i9Vlxv8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480201;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:References:From:Cc:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=m6DkL3aH1TSgMxrbsIRDOlJuvuBkSnsZxew0WP4JGi4=;
	b=d6DIWGbn0bY/0oDcEf5E9ShTdiKwq9FBrA0R5VE8oJGo92KeQ2oFFDo3KhyK5I+q+w9J
	 Kckf3BifJKONY/wEdv0BafFSH1DgCg3zQ1dmmgqKP7s2fRwaXKija2bPZaOUVbbP3LiI4
	 OE9x0UsEDVNG5Mx939pH7KyGZZ0GYqGuHBr9eyHpxPx01uIIKv7lu/kBDsws6OBLzF+fw
	 dU5ptzyhr1OHv4Aid5/Y8fljh9iwDPMaAsmSmzqWW2BtexAdQU3uxWE0TujpTn7qnDrgx
	 wiN8EP3Ry8Biq0B5hqGJa/cwI0A4/NuDRkq5lZfDCms53C7eWkXBbgxi869nI6NSM3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BgkO9Kng;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F1E5606A322
	for <mptcp@lists.linux.dev>; Sat,  5 Dec 2026 14:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BgkO9Kng
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B7201F0092B;
	Sat,  5 Dec 2026 14:16:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796480201;
	bh=m6DkL3aH1TSgMxrbsIRDOlJuvuBkSnsZxew0WP4JGi4=;
	h=Date:Subject:To:References:From:Cc:In-Reply-To;
	b=BgkO9Kng/Z0VWg7o90Wox1GUUGC6JrrEV255mbnmZB/UGU7N8PHN/G+y5M7tSyweN
	 Uoz4P0GQs1UJyGu+tKU7eloPwPgF2xFL+FGHLvqQ46ShhzG+0TMHXqjgdoo00vitsG
	 t9qdc0T7zyM8lblqEuLHrS7t8DaUVgvZNcYQIxPPG9gVyBSNVrYgik0m2Vek+FOHzK
	 SJ+UTEBwjhilxdc9TdsB6bvz0Uu0EA8PvfXNEYcp1pLajnYgAOGvbGTibaV6d49cr/
	 WKFFkHHs0PtAsnYqm7G6kVgUK47Ntf+sDHYa4KRH+2hISODRUJye66wdjQiXtRMMAr
	 e5idbaFCVpgLA==
Message-ID: <6effbd75-e6c8-413b-92aa-a9f773225889@kernel.org>
Date: Sat, 5 Dec 2026 15:16:38 +0100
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
Subject: Re: [PATCH mptcp-next v12 1/4] mptcp: track app-limited state in
 mptcp_sendmsg
Content-Language: fr
To: Geliang Tang <geliang@kernel.org>
References: <cover.1796455402.git.tanggeliang@kylinos.cn>
 <605d991d94090eda7a72b085b85cacfd76ec7c26.1796455402.git.tanggeliang@kylinos.cn>
From: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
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
In-Reply-To: <605d991d94090eda7a72b085b85cacfd76ec7c26.1796455402.git.tanggeliang@kylinos.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Geliang,

On 05/12/2026 08:25, Geliang Tang wrote:
> From: Geliang Tang <tanggeliang@kylinos.cn>
> 
> MPTCP sends bypass tcp_sendmsg(), so subflows never get the
> application-limited marking that rate estimators like BBR rely on.
> 
> Add mptcp_rate_check_app_limited() to check the MPTCP-level conditions
> (write_seq == snd_nxt, no pending dfrags, no pending retransmission or
> recovery) at sendmsg entry. The decision is carried by a stack-local
> one-shot bool through struct mptcp_sendmsg_info, and each subflow's
> new check_app_limited flag records whether its transmit queue is
> drained. mptcp_sendmsg_frag() consumes both on the locked subflow,
> calls tcp_rate_check_app_limited() and clears the per-subflow flag.
> 
> The local bool is reset before waiting for memory, and every
> asynchronous push and retransmission path passes app_limited=false,
> so only a synchronous push in the same sendmsg can act on the decision.
> The per-subflow flags are fully refreshed by each successful
> mptcp_rate_check_app_limited() run, so any flag left behind by an
> unconsumed sendmsg is inert.

This looks quite complex. I'm thinking about another alternative, way
smaller. If it works, I can send it in my huge pile of fixes when I can
if that's OK for you.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

