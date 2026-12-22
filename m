Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932353;
	b=B1xGwHO60r17IfGn5Db6Z9yEkhoc2GC12gUGMcNmrOEtt0r2uTKz7xJ4c3mN8SFV+awc
	 Wi1K8rc3mDUMWf7kWdRxt96iV1UCc9bb4Kka9aHqk6+hHp3KEOVgRp5tdrsG/WmZnABJe
	 +Trh/EzzOhN2gQ2/CkfFdtT5K6uTzrAiRnIFD1KsfEDTx37AKSQVuDX6FbdrD6X58klsN
	 3m2CdnQ2Ns1ovFht8luQM6/ugnF1koA0IgBMiQbwrY4tt/HN0AktOQ1DDGV+/ziaXtNVP
	 dHpsfAIDPGPEmiBU0i+3o4okXjtI4LpLwhq4Eu1aEaCY2Tx3uJzVCOXhPlo7DL1FyzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932353;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=mw6oV+ftEazSWJfgGf+Y/nmYlxDyqTEGjZlDNA67yC0=;
	b=a1U2buUVZzQIIcGzhSgF8LbIFp4D62+flAKI9o6wghJ4MKZvQPF1pxlH5V5aqCXiwDs5
	 Pr+WSbFQFbdhSH1zGTcjStkGrFlJ/X5HM6+0dvONsqfQ7gIrhaD6LmW2v/KbFOCLHEgJq
	 vZtWqXfrXiDln2zsf+sJOWsJi2jaQHKK6b1I5DcvDQ4qlpGIaYEkdRcP0p9gdTOYo1oEw
	 idAULhmrIfoCuiLzakiiDeyZnhk8PbdfS08JrwSVJoEFEu7tFULcPuSYhSoAbJzKi/z3z
	 YtwO2NJkBVwF6XfbgEQyYSiwFbNhfGTZSUwwaD0oYgBqaWPES1Px0uJHdmZDnjaQSUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNtxOWQw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7530606A31A;
	Tue, 22 Dec 2026 09:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNtxOWQw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 881601F000D9;
	Tue, 22 Dec 2026 09:39:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797932353;
	bh=mw6oV+ftEazSWJfgGf+Y/nmYlxDyqTEGjZlDNA67yC0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=BNtxOWQwKRmKcaG/+zYlHlErdDf4DzLh65ZvGa1wPRLWfQhn16VIJ/kJXBF7VyQFO
	 Y1/Cg1jpUmsV00HlGx+6VFz5iGaLj10pH6WiikVL1BC8sSSlWeReYfA1i6xkqwIPmR
	 N5UhomOPMvkBgsY6aq32Z9kRtq/GJjFaVLzQ4r3RnOEkpAce1oLNTwgSZ2bRuQh9IH
	 OnqwZbxsYwNI7SWd4DCV+OCmG7PN35ePzIdvhhucZklt5Wa5K4cQoOCC0KLMzObJM1
	 ENiZV7kPmMRj330R8OJnTKvI4ezsG2/HZdZALqTQch970YkxrIkmUwg4aG/eJoJjw3
	 SR0bni7Bvgu2g==
Message-ID: <94b0581a-25b1-4d75-8a57-ada8a3ee391e@kernel.org>
Date: Tue, 22 Dec 2026 10:39:08 +0100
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
Subject: Re: [PATCH mptcp-net v2] mptcp: diag: do not dump a released subflow
 context
Content-Language: fr
To: Matthew McKeever <matthewmckeever767@gmail.com>
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, dcaratti@redhat.com, netdev@vger.kernel.org,
 mptcp@lists.linux.dev
References: <20261221210317.1610900-1-matthewmckeever767@gmail.com>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261221210317.1610900-1-matthewmckeever767@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Matthew,

On 21/12/2026 22:03, Matthew McKeever wrote:
> inet_diag holds a reference on the subflow socket and fills its reply
> outside the hash lock. tcp_diag_get_aux() samples icsk_ulp_ops, then
> calls subflow_get_info(), which looks the subflow context up through
> icsk_ulp_data under RCU.

Thank you for the v2: it looks good to me:

Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>

@Net maintainers: please apply this patch in -net directly.

> The subflow can be closed in between. tcp_cleanup_ulp() then calls
> subflow_ulp_release(), which releases the context with kfree_rcu() but
> leaves icsk_ulp_data pointing to it. If a grace period elapses before
> subflow_get_info() takes the RCU read lock, it reads the freed context
> and copies its content to the diag reply:
> 
>   BUG: KASAN: slab-use-after-free in subflow_get_info+0x5ff/0x860
>   Read of size 1 at addr ffff888003cc9864 by task poc_mptcp_diag/84
>   Call Trace:
>    subflow_get_info+0x5ff/0x860
>    tcp_diag_get_aux+0x194/0x6e0
>    inet_sk_diag_fill+0xa65/0x16c0
>    sk_diag_fill+0xb8/0xf70
>    tcp_diag_dump+0x120e/0x19b0
>    __inet_diag_dump+0x15b/0x290
>    netlink_dump+0x491/0x11a0
>   Freed by task 0:
>    rcu_free_sheaf+0x1a/0xf0
>    rcu_core+0x549/0x17d0
>   Last potentially related work creation:
>    kvfree_call_rcu+0x1dc/0x390
>    subflow_ulp_release+0x2a8/0x330
>    tcp_cleanup_ulp+0x6f/0x130
>    tcp_v4_destroy_sock+0x10b/0x440
>    inet_csk_destroy_sock+0x15c/0x320
>    __tcp_close+0x9d2/0xdc0
>    __mptcp_close_ssk+0x372/0x1540

@Matthew: Please next time decode the stacktrace using:

  ./scripts/decode_stacktrace.sh

Also, next time, please use 'net' prefix: mptcp-ne(x)t are only used
when patches are only sent to the MPTCP ML (e.g. for new features or
complex fixes), and not Netdev.

(no need to change here)

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

