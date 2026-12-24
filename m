Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798134478;
	b=VeBCVv3cZyvY3GKNkbgUPVbkJWGGBLUeV8zANcu1d03tfR11kC2434QVxpcR5ElH+uJu
	 qMkmVSSVUiyJ0D9wMw7dfC5ol+LYUddiMD6eexYvrODeuniD8FEzKRXQDmYlricaZx/EN
	 bU/QeUe/li9RkbZbQLTGWqWMkSYFacmwd54q6VxBicxobKFUXSf6nWiSHca6nFFHke5sf
	 Fq9jcSUmBAN29oqqlKVTH9UitZd/CrEmkhajQ/YX36pUT4p+j+ZLUU7yd4eBHqf1Z5Znk
	 CX59On4HaHydsxxK0JT5vp3faoLsO4DhHVSjFMOr4t+MDl7GC0xpCH8kDJ62rZEQlQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798134478;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ucb8C5iY1uxxGxo64XCy61xaJKMj+VOcMbGSev7dmZg=;
	b=cvvNfkpBFfvVfBSO1AHWE51FlMY6dDdEae44bJc90LsTV7rM5KIgo4V8cE7N7SJyEI/S
	 hiD+VjhykhbOlFBRapGY2TG3bfBmf8DA8Rq0gib6IoNDSHlSGbuuQzVqcqBaucLey0zMe
	 At9dF/hiRrphQaasTrNxvzdBoSMnD2VeXtufvVnr2zTqOZGhwOBfZ6EcLgDP7ZyuPmZPA
	 FqyyqUeNs/oLfNwqFMNWfYwH6cv96516DVFeBfW5QiL+0u8hLPRkD8K2PidSKpuBNePDR
	 r6jjBY7T3AgxA1tQGfCyJhVaX2LqZL8q9D022whJqpf+ImO3BEQkDAQHqUKM9JpoZgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1pahl4s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06E7606A327;
	Thu, 24 Dec 2026 17:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1pahl4s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 006BA1F000D9;
	Thu, 24 Dec 2026 17:47:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798134478;
	bh=ucb8C5iY1uxxGxo64XCy61xaJKMj+VOcMbGSev7dmZg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=g1pahl4sueEsJvFfuxka6l151rUif2TVQCw6RzZ9aSXUgRtaHs6kuzx7v64uE9QDI
	 m0qzJ253KzG5IO09UyWo4kk49yeAZ39Budeniiva2sVSJgbuRA7CJsOnmbQV8KqI3P
	 XaBCg+1idewxR6wD5xEvaeuVsVwBkBWTqG/yB++Bsxa8exVsfcFj+OdUDxOzWjG/OQ
	 I3yGuX3UYsjlzlobxCJBY86GIL9RUQ2BiTFh3RMVajh2Z3Iqr9/dMBDkblD0vxWQ0h
	 bKxgterJqJknvDCXrgXN4gaOm5hsID0cl2fWVLMN9V8oAv7ZB9a3bx9CV2EP/GwrOb
	 LGPus956RSA/w==
Subject: Re: [PATCH net v6 2/4] mptcp: drop sockets that are not on the token
 chain after the reference
From: netdev-bot+sashiko@kernel.org
To: 2122295973@qq.com
Cc: matttbe@kernel.org, mptcp@lists.linux.dev, netdev@vger.kernel.org,
 martineau@kernel.org, kuba@kernel.org
Date: Thu, 24 Dec 2026 17:47:57 +0000
Message-ID: <179813447758.179043.8646983630699694725@kernel.org>
In-Reply-To: <tencent_CE0569FA8B2EDDA9CCF922D5FE91B8EB8905@qq.com>
References: <tencent_CE0569FA8B2EDDA9CCF922D5FE91B8EB8905@qq.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new hlist_nulls_unhashed_lockless() checks in
  mptcp_token_get_sock() (net/mptcp/token.c:315) and…
- [Medium] At this commit, mptcp_token_iter_next()
  (net/mptcp/token.c:374-381) rejects a referenced socket only if it is…
- [Low] The commit message explains the timing window but does not say
  what goes wrong for users when a half-built msk is handed out.

--

mptcp: drop sockets that are not on the token chain after the reference

This commit makes mptcp_token_get_sock() and mptcp_token_iter_next() drop a
socket after taking a reference if it is not hashed on a token chain. The aim
is to avoid returning an msk whose memory was recycled and which is still
being set up on the passive-open path.

> Reject the socket after the increment when it is not on a chain anymore,
> the way __inet_lookup_established() does, so a socket that is still being
> built is never handed out.
>
> Fixes: 2c5ebd001d4f ("mptcp: refactor token container")
> Fixes: 96d890daad05 ("mptcp: add msk interations helper")
> Signed-off-by: Hang Nan <2122295973@qq.com>

[Severity: Low]
This isn't a bug in the code, but could the commit message describe the
user-visible impact of handing out a half-built msk? It doesn't name an
affected caller or symptom, or say whether the problem was observed or found
by inspection.

Is the missing Cc: stable@vger.kernel.org tag intentional? The preceding
patch, "mptcp: take token lookup references with acquire ordering", has the
same two Fixes: tags and does Cc stable.

This message says "acquire ordering does not close it", so following the tags
literally would request a stable backport only for the part described as
insufficient.

The new check also needs to be ordered after the refcount increment, which
comes from refcount_inc_not_zero_acquire() in the preceding patch. Could that
dependency be stated here as well?

> diff --git a/net/mptcp/token.c b/net/mptcp/token.c
> index 3429b43a9f7c3..88f0833e92c0c 100644
> --- a/net/mptcp/token.c
> +++ b/net/mptcp/token.c
> @@ -312,7 +312,8 @@ struct mptcp_sock *mptcp_token_get_sock(struct net *net, u32 token)
>  		if (!refcount_inc_not_zero_acquire(&sk->sk_refcnt))
>  			goto not_found;
>  
> -		if (READ_ONCE(msk->token) != token ||
> +		if (hlist_nulls_unhashed_lockless(&sk->sk_nulls_node) ||
> +		    READ_ONCE(msk->token) != token ||
>  		    !net_eq(sock_net(sk), net)) {

[Severity: High]
Does a non-NULL pprev show that the msk is fully built on weakly ordered CPUs
such as arm64? The same question applies to the check added in
mptcp_token_iter_next() in net/mptcp/token.c.

On the passive-open path the writer does:

sk_clone()
    smp_wmb();
    refcount_set(&newsk->sk_refcnt, 2);

mptcp_sk_clone_init()
    __mptcp_init_sock(nsk);
    WRITE_ONCE(msk->token, subflow_req->token);
    ...
    mptcp_copy_inaddrs(nsk, ssk);
    ...
    mptcp_token_accept()
        hlist_nulls_add_head_rcu()
            WRITE_ONCE(n->pprev, &h->first);
            rcu_assign_pointer(hlist_nulls_first_rcu(h), n);

The pprev store comes before the release in rcu_assign_pointer(), so it is
not ordered after the earlier msk initialization.

On the reader side, refcount_inc_not_zero_acquire() pairs only with the
smp_wmb() in sk_clone(). That covers the raw copy of the listener, not the
MPTCP setup that follows it.

hlist_nulls_unhashed_lockless() is a plain READ_ONCE() of pprev. A reader
holding a stale pointer to recycled memory also has no address dependency on
the new chain head.

Can such a reader see pprev != NULL and the matching token while other msk
fields still hold the values copied from the listener?

An MP_JOIN SYN reaches this lookup without taking the msk socket lock:

subflow_token_join_request()
    mptcp_token_get_sock()

mptcp_pm_get_local_id() then reads the msk address locklessly, and
mptcp_pm_announced_has_ssk() walks msk->pm.anno_list.

The window is narrow, x86 ordering hides it, and this comes from reading the
code rather than from a reproducer. The relaxed check is still present at
both sites at the end of the series.

If this is right, the statement that a socket still being built is "never
handed out" would not hold on those architectures. Would it need a
release/acquire pair on whatever state marks the msk as fully built, or the
refcount published only after the MPTCP initialization?

>  			sock_put(sk);
>  			goto again;
> @@ -373,7 +374,8 @@ struct mptcp_sock *mptcp_token_iter_next(const struct net *net, long *s_slot,
>  			if (!refcount_inc_not_zero_acquire(&sk->sk_refcnt))
>  				continue;
>  
> -			if (!net_eq(sock_net(sk), net)) {
> +			if (hlist_nulls_unhashed_lockless(&sk->sk_nulls_node) ||
> +			    !net_eq(sock_net(sk), net)) {
>  				sock_put(sk);
>  				continue;
>  			}

[Severity: Medium]
Can mptcp_token_iter_next() in net/mptcp/token.c return a socket that is
hashed on a different bucket than the slot being walked?

hlist_nulls_unhashed_lockless() shows that the node is on some chain, but not
which one. mptcp_token_get_sock() rechecks the token after the increment,
while the iterator has no equivalent check at this commit.

For example:

mptcp_token_iter_next(), walking slot A
    loads a pointer to msk X

another CPU
    mptcp_token_destroy() unhashes X
    X is recycled (mptcp_prot is SLAB_TYPESAFE_BY_RCU), or X is
    disconnected and reconnected
    X is hashed on slot B in the same netns

mptcp_token_iter_next(), still on slot A
    refcount_inc_not_zero_acquire() succeeds
    pprev is non-NULL and the netns matches
    X is returned with the cursor for slot A

In that case callers such as mptcp_diag_dump() could see the same msk twice,
and the next call could skip a live socket on slot A. mptcp_diag_dump() also
does diag_ctx->s_num-- to retry the same socket, which would not find X on
slot A.

The later patch in this series, "mptcp: verify the token slot in
mptcp_token_iter_next()", fixes this by checking the token against the slot.
Could that check be folded into this patch?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/tencent_B18CF480B2D00B79FB536280A75524DB2F07%40qq.com
