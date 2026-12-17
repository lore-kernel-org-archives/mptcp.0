Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507844;
	b=ULc6QG+aNkDPNOc3HVBax/O20DaH/+A5z24v3JTeMCrkmIpaKpmxA60KfF0VDVsXSGMH
	 dp/GNmWM8+NF+uDSwrHv+k5ZTuxY6L2/tCu/OHojomRfWaj9EBe5cGuF6X6aTDy0KRipc
	 z/6CLly82ApGsHBgHQCH1+LFDVumD29llGaedSPER4s8FJTpibqp+Lcph5Xp4jnCTu0si
	 myrzt2/gchpqXJXqKxciLc0lM5NukqD0idX4wOh2MXk6YXoXlUavPgle7Iwl6TVOAkwgJ
	 HVIjkvTxKDLYYiXPGR/2ww2us3kTz07T6CuBSKbPsI/hVTxxfAY3/Q3p6h91I+zub8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507844;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=9LDvFJb/hMoUHiPh1I1yLvRcuLJhLu64wdyfRUt00IE=;
	b=ShtcZdbKxitC50kMmPcLVfw30jnH5pFWVXPA8oddRbMPtKCAULTKugYI+AneQulWnnI5
	 WUo1h/wujv4gORB9cIY1qj0i8ri5GNyErfnZr7YZWUVosiZeuVPO24n6+zGPZwh9VsX5e
	 6PxAbX6qFIiDekDj5Iv09HFiN/SlxC2Wm+ilXuoHvx0aTAjbtlH1INsFna/p83jVQjM6w
	 8qJZK5QegNWUi1ogcBEgOO/o9p6kOUpSTk6RqhQvq6G6VU7J+TUeekc8PYZSHifZHyjTs
	 sM5eAgydQw2tmRu2b42RiNIXCTV/WvXhlWopiVVx58dFv4Cg/5vOuk04kYQSX79OlEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9JT6T6B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B3C606A31D;
	Thu, 17 Dec 2026 11:44:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9JT6T6B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50CE71F00936;
	Thu, 17 Dec 2026 11:44:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507844;
	bh=9LDvFJb/hMoUHiPh1I1yLvRcuLJhLu64wdyfRUt00IE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=l9JT6T6BODFsdMqlJCAfzjqAsR9xa+KwWFh+uSnQENXjVjguCh2IzSCtNtwv1eqwU
	 fHkjPEkZUJackJ62yWZ/uYqhkq/I1wIphwXHSAJ5dfJ02z9HifsHpv/kHjYJ3F+l5v
	 wUjoqLwmahx2sZYyWC0xaQje4QUuxiM3jKFOZbTnL/JFN2QAtlKSh35rXTP20ZG5bD
	 DeT7MN1WIznnVVbGFXwRoUw2MjAykoVQp1W2FpNZ58C38uuFFlIvo+/KB5QuiXNiuc
	 AFmqNt4m11LnTaRyKWkaR8B8A5CDj/PJn6fKZjZPSMzFA370MJ3JqiFegLadvBBRLd
	 o5kDzEr0LqUMA==
Message-ID: <559b12e6-5c3a-421b-8c04-4aefacf03c53@kernel.org>
Date: Thu, 17 Dec 2026 12:43:57 +0100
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
Subject: Re: [PATCH mptcp-next] selftests: mptcp: sockopt: mask ECN bits when
 comparing IP_TOS
Content-Language: fr
To: Yuanhe Shu <xiangzao@linux.alibaba.com>
Cc: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Shuah Khan <shuah@kernel.org>, Florian Westphal <fw@strlen.de>,
 netdev@vger.kernel.org, mptcp@lists.linux.dev,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209075124.1872326-1-xiangzao@linux.alibaba.com>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261209075124.1872326-1-xiangzao@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Yuanhe Shu,

On 09/12/2026 08:51, Yuanhe Shu wrote:
> test_ip_tos_sockopt() sets a random DSCP value (rand() & 0xfc) with
> setsockopt(IP_TOS) and expects getsockopt(IP_TOS) to return the same
> byte. For SOCK_STREAM sockets __ip_sock_set_tos() preserves the ECN
> bits already held by the socket.
> 
> mptcp_init_sock() marks the meta socket ECT through mptcp_ca_reset()
> -> tcp_assign_congestion_control() whenever the default congestion
> control sets TCP_CONG_NEEDS_ECN. That path does not consult
> net.ipv4.tcp_ecn. The returned TOS then carries ECN bits that were not
> part of the input, and the full-byte comparison fails:
> 
>   tos 5c != 5e socklen_t 1
> 
> Compare only the DSCP bits. Mask tos_out with 0xfc, the mask already
> applied to tos_in at generation time.
> 
> Fixes: edb596e80cee ("selftests: mptcp: check IP_TOS in/out are the same")
> Signed-off-by: Yuanhe Shu <xiangzao@linux.alibaba.com>
> ---
> 
> Reproduced on 7.4.0-rc6 with net.ipv4.tcp_ecn left at its default
> value of 2, by making DCTCP the default congestion control (needs
> CONFIG_MPTCP and CONFIG_TCP_CONG_DCTCP):

Thank you for this fix, it looks good to me:

Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>


@net maintainers: if it is not too late, please apply this in net-next
directly (non-urgent fix).


@Yuanhe Shu: please next time use the 'net-next' (or 'net') prefix with
the same people in cc. Or ;for more complex fixes or new features, keep
the 'mptcp-*' prefix, but only send the patch to the MPTCP ML, without
netdev@ and net maintainers in cc.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

