Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156050;
	b=sHyR5jdKVqwKCRmuFYlNuYTko76Ov0GscAx/dcNOr/8hM+6gkeuKIuTUB1yK4B299oaB
	 zHXwY6itSeKnzdC/7DA9DY+sTWce3uaKWlEi72R6hURXcma2skutzPCb4HzSzIELFTvk0
	 lgpj1Rp18I3x6n2wVjRkh6Cjyd05jdKyLe8kv23ctX/jNT63NNup6L/RsgUzydxyR/pTR
	 GTTLJSDyOk+PfOFmdW4FxfhpnGMagKyq8XPJp+tabunOY9TJQS8AbDx8jNiEOrDXZNSSO
	 H/t58XSAOtm5/gPBN/qTSYiMAaO8Lr3naHzTdJQgld6zt5hJxYcvWEm76xSTZ42ehng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156050;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=g8cYFbDfRBHKbYFX/yZE0mueEYxCpDSqizUZUgW+h4g=;
	b=qygYogG6KbdnAf39Q675gbyEHPATg4fV1h2Y1hZgohAyoy9szbilvOdTKHw+pnruAgJa
	 efX7VMPTH8hf9ZX12YlAOMT18RkrK1b+/1JY/gvrwApZdGc4OkfHtK+IJaay3oIs/Aac1
	 wgok/ksmFlQje8aJclu8djqnL1zU7WjFbAJysEW2ek5knM3G0nwNbtPwwNaXxSNLz5f88
	 dwhh8mu8uGF0tu1TdMs+3QMvxN9igzJv/1xiBH0tzPOaqJmYDELuoKRuE1PzUk25Ef192
	 6/DTIZvHlqgRzPFGxNtwllmuKOHtJ/H9ctBuT8/EGRMcWUhCVe29w8a/6jtfyXpVLYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SiwcQXG4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E50D460A2635
	for <mptcp@lists.linux.dev>; Tue,  1 Dec 2026 20:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SiwcQXG4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60BA21F02EF7;
	Tue,  1 Dec 2026 20:14:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156049;
	bh=g8cYFbDfRBHKbYFX/yZE0mueEYxCpDSqizUZUgW+h4g=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SiwcQXG4tH5rePsf0Uy94ANW3qjBddRHspm4QlO72QgoWzXAhBOP0h6gLqntnMssX
	 TFsntcwzzYqMqrn3xxL/ZYg6Vas5Qes5CRAuZ9P3+TGGPqbXJP9rUormGf8Mck5tGz
	 d/w9dzkyk5/eXhPikmIHncFNMr3d5RymDEnkH+MrVLfV5R2cBGaqJfWqObpKOwwYRX
	 IX+T7G36coZVein4nCkni1k1Muz9PYpNMHKE8J50uGIsJtqrCfwwcfKFODp7h1l7bv
	 g5Qeu6dwQHzexwxj/a5jyqWYMV5ZdViiT+E6q5qf479/drsOAPIdnkYBxTwBXgGVLv
	 nfNpCYVsEhL1A==
Subject:
 Re: [PATCH mptcp-next v12 4/7] mptcp: handle SO_ZEROCOPY in setsockopt
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, tanggeliang@kylinos.cn, kuba@kernel.org
Date: Tue, 01 Dec 2026 20:14:08 +0000
Message-ID: <179615604892.3143.13876680126133922788@kernel.org>
In-Reply-To: <04d1dc614279f7a7003ad5470b43bffb52ec1902.1796019473.git.tanggeliang@kylinos.cn>
References: <04d1dc614279f7a7003ad5470b43bffb52ec1902.1796019473.git.tanggeliang@kylinos.cn>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch makes SO_ZEROCOPY settable on MPTCP sockets, which
  makes the MSG_ZEROCOPY transmit path from commit "mptcp: add…

--

mptcp: handle SO_ZEROCOPY in setsockopt

With this patch, MPTCP's SOL_SOCKET setsockopt dispatcher accepts
SO_ZEROCOPY instead of returning -EOPNOTSUPP. A new helper sets
SOCK_ZEROCOPY on the msk and all its subflows, and
sync_socket_options() copies the flag to new subflows.

> diff --git a/net/mptcp/sockopt.c b/net/mptcp/sockopt.c
> index 922f6ae5c80cb..3391f7a9d9834 100644
> --- a/net/mptcp/sockopt.c
> +++ b/net/mptcp/sockopt.c
> @@ -184,6 +184,31 @@ static int mptcp_setsockopt_sol_socket_tstamp(struct mptcp_sock *msk, int optnam
>  	return 0;
>  }
>  
> +static int mptcp_setsockopt_sol_socket_zerocopy(struct mptcp_sock *msk, int val)
> +{
> +	struct mptcp_subflow_context *subflow;
> +	struct sock *sk = (struct sock *)msk;
> +
> +	if (val != 0 && val != 1)
> +		return -EINVAL;
> +
> +	lock_sock(sk);
> +	sock_valbool_flag(sk, SOCK_ZEROCOPY, val);

[Severity: Medium]
Once this flag is set, mptcp_sendmsg() no longer clears MSG_ZEROCOPY.
That makes the MPTCP zerocopy send path reachable from userspace for the
first time. When the subflow route lacks NETIF_F_SG, does that path
charge subflow memory that was never reserved?

In mptcp_sendmsg_frag() in net/mptcp/protocol.c, the reservation is
skipped for every zerocopy dfrag:

	if (!dfrag->ubuf) {
		/* like TCP, allow some progress up to tcp_wmem[0] */
		avail = tcp_wmem_schedule(ssk, copy);
		...
	}

The skb is only marked pure when the route has SG:

		if (dfrag->ubuf && !skb_zcopy(skb)) {
			skb_zcopy_set(skb, dfrag->ubuf, NULL);
			if (ssk->sk_route_caps & NETIF_F_SG) {
				skb_shinfo(skb)->flags |= SKBFL_PURE_ZEROCOPY;
				zc = true;
			}
		}
	...
	if (!zc)
		sk_mem_charge(ssk, copy);

Without NETIF_F_SG, zc stays false and skb_zcopy_pure(skb) is also
false. In that case sk_mem_charge() takes copy bytes out of
ssk->sk_forward_alloc, but no sk_wmem_schedule() call ever reserved them.

Can sk_forward_alloc go negative here? The proto memory_allocated and
memcg counters also look under-counted by those bytes for as long as the
skb sits in the write and retransmit queues. Those bytes would then
bypass the tcp_mem and memcg limits. The counters only balance again
when tcp_wmem_free_skb() uncharges skb->truesize.

For comparison, tcp_sendmsg_locked() only uses zerocopy when SG is
present:

		if (sk->sk_route_caps & NETIF_F_SG)
			zc = MSG_ZEROCOPY;
		else
			uarg_to_msgzc(uarg)->zerocopy = 0;

Even on its zerocopy path, TCP still calls tcp_wmem_schedule() for any
skb that is not pure zerocopy.

sk_setup_caps() does not force NETIF_F_SG for non-offloaded xfrm routes,
or when sk_gso_disabled is set. That means a subflow running over IPsec
without offload, on a device with SG turned off, looks able to reach
this path.

The commit message of "mptcp: add MSG_ZEROCOPY support" says subflow
skbs are always marked SKBFL_PURE_ZEROCOPY. That does not seem to hold
in the no-SG case.

Later patches in this series don't touch net/, so this still appears to
be present at the end of the series.

Should MPTCP fall back to copying when the subflow has no SG? Or should
it reserve memory for non-pure zerocopy skbs, the way TCP does?

> +	sockopt_seq_inc(msk);
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796019473.git.tanggeliang%40kylinos.cn
