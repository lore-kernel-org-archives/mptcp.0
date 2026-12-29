Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570710;
	b=aG4/PP5hnXAYSTrsDd8S0xsjbW81NAEA7ZyOmjLnGgIx2hZpEmQCdDiMmSIywlhg059C
	 u9OXD+3GnYjBS3GV/pCJqXNcYKJ95bStzOMs8BshQaB4LZf6dAd+TwYa2JB9RiIqgOcXP
	 aAdjCRHEpm5VGmK+z+uAhCTmwoiYmKQhdOcW2PrGVL0yV0zNefAznNNMLVhLl41Zw/WO4
	 /27cqjGmJISfHSM5o/qTCx67HA2GMTvQhG8/QUgkJLttXMmdDxSbsaIv0m/aKZTRN+x4H
	 y5HHeZDtXYxaEViYqa9xKFruIMe9WGzNFukdtISac3CrSlPMQ9wUrM4dKzPGze19WAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570710;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:References:From:Cc:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=VOkCoRL8uCs6esOsO+EKYtQYQwm/eZRy4aVqbce8oAo=;
	b=wh6x+HkHt77pr23SzNpcfcOSPjZHDIi0H7FpejozaNAnjs89rhOBzVvLg3ZL6kGFIC6E
	 pUnnQSrwt+9UqlhMTK8WbBRPdnQBmuD56kSAz0pMYutp484KgVB1L/5mx0T2zi4+7Jizy
	 YGG2CS3tnUWAfpoAv3MKcycPyMNNh4YLS0pcXCurKXML51aUx8s8C6m8Kl6S16vBttUwq
	 y0Z23cGxNTvEUraX4KySr+CeTfwnOE16eCSZmue0EKWXtQxRXP6MWiIg2Qi+4yF0krQhm
	 tcK6tarvZvTL7hHs6rMwqclOUZeMFBspk02cn1dwO0uprL+GTmZg9j89khSmHwPCmnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUKhgOI4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0686E606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 18:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUKhgOI4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C4E01F000D9;
	Tue, 29 Dec 2026 18:58:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798570709;
	bh=VOkCoRL8uCs6esOsO+EKYtQYQwm/eZRy4aVqbce8oAo=;
	h=Date:Subject:To:References:From:Cc:In-Reply-To;
	b=ZUKhgOI4vaI7qkYc57tV9vfZ8DFPqSM1mql4IhLnH13QwbHkijTWtUcRuULgFqkRz
	 gmK+GC1Wo+anb9wTLhPUzG0etwK3h45wqVsM4O/dVdrxGTrWXjSfjaVNcYziywARVy
	 wNGuYB1ewwlwHyp8Cfqs9ZYNtan2vfaKzXW7Il+SgWU/gqZvrnY9BL7QRfK0eqY5ra
	 plLttYrTDenLQJMpaLDKAal3iNJj3FwFmEEcip9mLgx+rmLIsbc1lQGvsnSEO5xTY2
	 +bNiZ01z9qywf16xT6/d6rHBaz5UOi9pQ/YP9AxeUH8c3VEsrK/FM/HCJYCrmGDROd
	 jIsMyYuCUMHrQ==
Message-ID: <3d0b3220-0627-4656-9b33-21e9be2c89e8@kernel.org>
Date: Tue, 29 Dec 2026 19:58:26 +0100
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
Subject: Re: [PATCH mptcp-net] mptcp: avoid underflow when growing subflow
 rcvbuf
Content-Language: fr
To: Lin Lei <llleigoing@gmail.com>
References: <20261129085228.2007714-1-llleigoing@gmail.com>
From: Matthieu Baerts <matttbe@kernel.org>
Cc: MPTCP Linux <mptcp@lists.linux.dev>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261129085228.2007714-1-llleigoing@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Lin Lei,

On 29/11/2026 09:52, Lin Lei wrote:
> When mptcp_rcvbuf_grow() grows the msk receive buffer,
> mptcp_rcv_space_adjust() propagates @copied to each subflow via
> tcp_rcvbuf_grow(ssk, copied). Because @copied only had to exceed
> msk->rcvq_space.space (initialized from the first subflow), it can
> still be smaller than a later MP_JOIN subflow's tp->rcvq_space.space
> (e.g. with an MTU 1500 initial subflow and an MTU 9000 MP_JOIN
> subflow).

Thank you for the patch, and for your patience (sorry, it looks like I
accidentally dropped it).

> Passing copied < tp->rcvq_space.space moves the subflow's space
> estimate backwards and, since commit aa251c84636c ("tcp: fix too slow
> tcp_rcvbuf_grow() action"), underflows the u32 (newval - oldval)
> slow-start delta in tcp_rcvbuf_grow(). Sashiko AI review flagged this
> path while reviewing a related autotuning change.
> 
> Pass max(copied, space) to tcp_rcvbuf_grow() so a subflow with a larger
> estimate keeps its space intact and sees a zero slow-start delta, while
> still accounting for its own out-of-order queue and low_rtt policy.
> 
> In a two-netns test with MTU 1500 MP_CAPABLE and MTU 9000 MP_JOIN
> subflows, a 30 KB read previously moved the join subflow's rcv_space
> backwards and inflated its sk_rcvbuf from 128 KiB to tcp_rmem[2]
> (32 MiB); with this fix, both stayed unchanged (~56 KB and 128 KiB).

I can reproduce the issue, and it fixes it, thank you! But I think the
solution to this problem needs to be slightly different.

> Fixes: aa251c84636c ("tcp: fix too slow tcp_rcvbuf_grow() action")
> Link: https://lore.kernel.org/r/179516297347.3136.13553293180683672285@kernel.org
> Signed-off-by: Lin Lei <llleigoing@gmail.com>
> ---
> Discussion: https://lore.kernel.org/r/20261129063755.1972521-1-llleigoing@gmail.com
> 
>  net/mptcp/protocol.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 550e7aed42a8..c235e714cfc5 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -2352,12 +2352,14 @@ static void mptcp_rcv_space_adjust(struct mptcp_sock *msk, int copied)
>  		mptcp_for_each_subflow(msk, subflow) {
>  			struct sock *ssk;
>  			bool slow;
> +			int space;
>  
>  			ssk = mptcp_subflow_tcp_sock(subflow);
>  			slow = lock_sock_fast(ssk);
> +			space = tcp_sk(ssk)->rcvq_space.space;
>  			/* subflows can be added before tcp_init_transfer() */
> -			if (tcp_sk(ssk)->rcvq_space.space)
> -				tcp_rcvbuf_grow(ssk, copied);
> +			if (space)
> +				tcp_rcvbuf_grow(ssk, max(copied, space));

From what I understand, each subflow still grows from its own estimate,
while 'copied' is measured at the MPTCP level. This causes two other
issues, with and without this patch:

- When a subflow joins during a transfer, even with the same MTU, its
  estimate is still the initial one, a lot lower than 'copied': its
  sk_rcvbuf can then also go directly to tcp_rmem[2].

- When 'copied' is just above the estimate of the MTU 9000 subflow, the
  buffer of the MPTCP socket grows a lot, but not the one of this
  subflow. If only this subflow is used, its window then limits the
  whole transfer.

I think it would help to use the previous estimate of the MPTCP socket
for all the subflows instead. WDYT? 'copied' is always above it here, so
no underflow is possible, and it should fix these two issues as well:

  u32 space = msk->rcvq_space.space;
  (...)
  if (mptcp_rcvbuf_grow(sk, copied)) {
  	(...)
  		/* subflows can be added before tcp_init_transfer() */
  		if (tcp_sk(ssk)->rcvq_space.space) {
  			tcp_sk(ssk)->rcvq_space.space = space;
  			tcp_rcvbuf_grow(ssk, copied);
  		}

If that looks good to you, can you send a v2, please?

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

