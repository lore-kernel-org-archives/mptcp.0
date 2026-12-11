Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022612;
	b=AKJU7lG1n1XHmd9hpaCpdqksE/P2NO31DprN9ZixdyYEtlQlyDgiA62EFoFgG6PO5HNT
	 /xB9tTwplYqZrfOuiCOO9Kwgl5mDffsnWvbrOHSstzzpoVdHpQDziRsa7dG1vU6RSVWlQ
	 r1UHDWzdTrpuwl5fDeRH8MGg9SBor0hfw2q2rWZPufw367TK4S+KxxeHe6LK0GcBr4UO2
	 e7VJJccmZaRwimrNsrn+Q68kmqnoUSdSOWoWTHx/oh2rgSBik1XMniQBT5XTWwM4rtQzg
	 znxSCBWIk/uPJFwwRl481hCxc5/9/+g5pkrRB5ImFW0n8D2Ld5pBgDPE83B2SHiI5Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022612;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qisEjKlCiOlQ2y9CHgYAAVW5uIpYSU9HQD0KhjNot1A=;
	b=qdIgk6LlX6bv51AfvI4I5g3/Y+T9OWaiYtyugDMEr2Jsx1ntNr30yFRNr/D9ACajmVpS
	 6kJhZzQyEinXfQoADj2sXY9E6TuZoF+NLRlTNSF2B7gNRyuLKCNuORf53n6OlIgs16k0d
	 gnnfW3vHlXVgVBHNyABmIrLQIXaXKK9070AtCfOuoFl1utY8rB3TPtEQlm0aWYqRuHhBw
	 cAfYvBJU9N3alDn/RCwESkoBYbU28713zlEHIo13GPnTidLmvUpEOEkl3WQEk8EL6BC07
	 YzHj0OcTSQx5zsIbwgDmION1yfDM/+oZ7Ln5/6FW8Bkc8YWgeE4flFHpXU+H66U0sDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8wbUQ+y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE04606A31D
	for <mptcp@lists.linux.dev>; Fri, 11 Dec 2026 20:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8wbUQ+y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF33A1F0156A;
	Fri, 11 Dec 2026 20:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797022611;
	bh=qisEjKlCiOlQ2y9CHgYAAVW5uIpYSU9HQD0KhjNot1A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=h8wbUQ+yGdZxBT+EwcT0Wy5kKF4uC+P4z1JwZUAhzx0aN3CYXkVAaMGEtWeV32wci
	 gi5lrzU2DX7b/AXW3W8rmWwJC+ulsVLQQOvr2zEDyRCwJAPu7kxSasj4nfqZlA2ULU
	 tWSaNxTw0Cqur6EbL6MuWtCTjRK8fVHVQVDRQoHolxfzA50675UQrSHu8yndUn+VCZ
	 X2DCebdC6i+SBoNTSEuKqbAEZcQtajQAYLXyYZtXXt5oH1i+xiOulVIi3V1a8c6e0k
	 +vrmEWxprfI0oTJ/IgYLrBDOsO7t2wz1n/TDFavmpD8bAprywBqjXI+CIijhFL0vFe
	 +reQG6sGxr8aw==
Subject: Re: [PATCH mptcp-next v16 08/12] mptcp: fix RECVERR disable racing
 with errqueue splice
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 11 Dec 2026 20:56:51 +0000
Message-ID: <179702261126.3145.9009785117299301622@kernel.org>
In-Reply-To: <11cd29508c03901e4d0bc68f2467a1db0e944ab5.1796884991.git.tanggeliang@kylinos.cn>
References: <11cd29508c03901e4d0bc68f2467a1db0e944ab5.1796884991.git.tanggeliang@kylinos.cn>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The race this commit message describes cannot happen at this
  commit or at the commit named in its Fixes: tag (4166a0722a9a).

--

mptcp: fix RECVERR disable racing with errqueue splice

This patch adds a second purge of the msk error queue in
mptcp_setsockopt_recverr(). The purge runs under lock_sock(), after the
subflow RECVERR bits have been cleared. It is meant to close a window in
which a softirq splice could leave a stale error on the msk after
IP_RECVERR/IPV6_RECVERR is disabled.

> mptcp_setsockopt_recverr() purges the msk error queue before taking
> lock_sock(), but the subflow RECVERR bits are cleared later. In
> between, a softirq error report can still splice an error skb to the
> msk, leaving a stale error after IP_RECVERR/IPV6_RECVERR is disabled.

[ ... ]

> Fixes: 4166a0722a9a ("mptcp: propagate RECVERR sockopts to subflows")

> diff --git a/net/mptcp/sockopt.c b/net/mptcp/sockopt.c
> index 641d0e789796b..22a00eb003afd 100644
> --- a/net/mptcp/sockopt.c
> +++ b/net/mptcp/sockopt.c
> @@ -506,6 +506,8 @@ static int mptcp_setsockopt_recverr(struct mptcp_sock *msk, int level,
>  
>  	ret = mptcp_setsockopt_all_sf(msk, level, optname,
>  				      KERNEL_SOCKPTR(&val), sizeof(val));
> +	if (!val && (optname == IP_RECVERR || optname == IPV6_RECVERR))
> +		skb_errqueue_purge(&sk->sk_error_queue);

[Severity: Low]
Can the race in the commit message actually happen at this commit, or at
4166a0722a9a?

At this point in the tree, __mptcp_subflow_splice_errqueue() is the only
code that moves subflow errors onto the msk. It forwards only the skbs that
pass this filter:

net/mptcp/protocol.c:mptcp_errqueue_skb_forwardable() {
	/* Subflow-level ICMP errors are dropped: the legacy RECVERR ABI
	 * cannot convey their per-subflow peer identity.
	 */
	return SKB_EXT_ERR(skb)->ee.ee_origin == SO_EE_ORIGIN_TIMESTAMPING;
}

ICMP, ICMP6 and LOCAL errors are freed with kfree_skb() instead. The only
other thing that queues to the msk errqueue is MSG_ZEROCOPY completion.
msg_zerocopy_realloc() is called on the msk, so those entries carry
SO_EE_ORIGIN_ZEROCOPY.

skb_errqueue_purge() skips both of those origins:

	if (SKB_EXT_ERR(skb)->ee.ee_origin == SO_EE_ORIGIN_ZEROCOPY ||
	    SKB_EXT_ERR(skb)->ee.ee_origin == SO_EE_ORIGIN_TIMESTAMPING)
		continue;

So it looks like the new skb_errqueue_purge() call never finds anything to
remove here. The same goes for the first purge in do_ip_setsockopt(), and
the gap between the two purges cannot leave a stale error.

The window seems to open only with the later patch "mptcp: forward ICMP
errors to the msk error queue". That patch makes
mptcp_errqueue_skb_forwardable() also forward SO_EE_ORIGIN_ICMP/ICMP6 skbs
from msk->first when the subflow RECVERR bit is set. With that patch
applied, an ICMP skb can be spliced after ip_setsockopt() purges the msk
queue but before mptcp_setsockopt_all_sf() clears the subflow bits. At that
point the added purge does real work.

With the full series applied, the code itself looks correct. Should this
change be folded into, or placed after, "mptcp: forward ICMP errors to the
msk error queue", with the Fixes: tag dropped? As written, the tag marks a
no-op as a net/stable candidate for a race that 4166a0722a9a does not have.

>  	release_sock(sk);
>  	return ret;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796884991.git.tanggeliang%40kylinos.cn
