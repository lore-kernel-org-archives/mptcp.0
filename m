Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798134477;
	b=P4RJGT4b+DahaAlknEMLN+8RfqiIi40Jak9MBQCZuu01c7lMVTuvqMlYo0XI+xHR9a1w
	 TgxZlQYg+IDsFqk6F8FUcA42usa2VqCu218s1l1Hg9Ov5KUVTfPVyFa2HFhTPC3aYOtQ3
	 xMu/dDqr75FehtFDdwl4Y/2fZY9xMkI6ehjB3yPNsJ5bsjfm6oGeLyoW8xRamwnXVk9z8
	 IjrxIEn2L8a0FkAz/32OgTHUX7C7tJ0KdnbIgjSozATR6r3zEkSMoIIhVX9+s9kk7a/aL
	 M439N7D91zctm5jOQB6WRC8IYkJl/O4crAztcZqsFr9s7bnV7mxeSqC0ZOevkXxzDGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798134477;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qlG9xWWGH233xtm/ICvX7w3hii2ZktC394hGB+2DRHM=;
	b=pBNnhjSpM+f9rMMuQR5vK1YjeMagBtMNl3MNxC85uQK32N6SLk0Ysnu4nmJcZj22nOhc
	 1LaR5gaSwbX7A/fvZKtYzu9VjpFNTDos1uaL/NBR+fb4xl3fIZJPtkyoWirjr0sU4qkEf
	 07NkXSGXqT3sBU6+mWFCJ5AC9U20RtRnUNEFUdwvEO6Gaj+T0QM/aEMY3WaOKVEsWePlR
	 avdA0e1uptRjZhxDN0xy/JrpGAxrzTQ2IeW8RKY+n7FkT4lkoKOEUVsEOeixmiyLDiC/c
	 AaU6CXzrQUYJjQyVhbeny5ondGSTNhhm5k/875CjR7l98FZ7f/imkVb74bS3z4X6bfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAEzwF1M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1FA6606A31A;
	Thu, 24 Dec 2026 17:47:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAEzwF1M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D6C11F000D9;
	Thu, 24 Dec 2026 17:47:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798134477;
	bh=qlG9xWWGH233xtm/ICvX7w3hii2ZktC394hGB+2DRHM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IAEzwF1M6L6t4qjnJgSjLbpf15S214TTJWiFFLRj1yuj2xal+ppu3NkoD4pWY7Zkb
	 B7Y4YdJrLPPM2jmietYEZymyUyqHXz6j5ZK+qalBx28tPEXZRjDQGRbNF8fyTWjtj1
	 3FMxONc1+YerEmmbsmJY/Uk7pFh8JLHeYBPD++6vQ+hAr53B44pU/dPPcrD0zqMBFg
	 rgNd3uPTCZaaAMzaUKP82aR7wIy8/r/P3aGiQf9eufhGxY1aBGjzvijhdmKVjkwUsJ
	 hp0R3x4eIIDhlHaqESEPCRK9/oQjV8fdjtq4nbFldMC2/5CugKZf6duP/6szzrDR/5
	 Iyg1GP47nCETA==
Subject: Re: [PATCH net v6 1/4] mptcp: take token lookup references with
 acquire ordering
From: netdev-bot+sashiko@kernel.org
To: 2122295973@qq.com
Cc: matttbe@kernel.org, mptcp@lists.linux.dev, netdev@vger.kernel.org,
 martineau@kernel.org, kuba@kernel.org
Date: Thu, 24 Dec 2026 17:47:56 +0000
Message-ID: <179813447666.179043.10093516907669331454@kernel.org>
In-Reply-To: <tencent_B18CF480B2D00B79FB536280A75524DB2F07@qq.com>
References: <tencent_B18CF480B2D00B79FB536280A75524DB2F07@qq.com>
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

- [Low] The commit message splits its trailer block and gives misleading
  stable guidance.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but after
  refcount_inc_not_zero_acquire() succeeds in mptcp_token_iter_next()…
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_token_iter_next() (net/mptcp/token.c:365-386) never compares the…
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_token_get_sock() (net/mptcp/token.c:312-319) re-checks only the…
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_token_get_sock() (net/mptcp/token.c:308-319) accepts token 0,…

--

mptcp: take token lookup references with acquire ordering

This commit switches mptcp_token_get_sock() and mptcp_token_iter_next() from
refcount_inc_not_zero() to refcount_inc_not_zero_acquire(). The sockets come
from a SLAB_TYPESAFE_BY_RCU cache, so the checks made after taking the
reference need to be ordered after the increment.

> Fixes: 2c5ebd001d4f ("mptcp: refactor token container")
> Fixes: 96d890daad05 ("mptcp: add msk interations helper")
> refcount_inc_not_zero_acquire() was added by commit 7f8ceea0c580
> ("refcount: provide ops for cases when object's memory can be reused"),
> so stable branches that do not have it cannot take this change.
>
> Cc: stable@vger.kernel.org
> Signed-off-by: Hang Nan <2122295973@qq.com>

[Severity: Low]
This isn't a runtime bug, but can the explanation be moved above the tags?

Git only parses trailers from the last paragraph. With the prose and the blank
line after the Fixes: lines, that paragraph holds only Cc: stable and
Signed-off-by, so git interpret-trailers --parse will not report either Fixes:
tag.

Is it also accurate to say that stable branches without the helper "cannot
take this change"? The Fixes: tags point at commits from 2020 and the helper
dates from February 2025, but 7f8ceea0c580 is a prerequisite that could be
backported.

Documentation/process/stable-kernel-rules.rst describes how to list a
prerequisite on the Cc: line, for example:

Cc: <stable@vger.kernel.org> # 7f8ceea0c580: refcount: provide ops for cases when object's memory can be reused

> diff --git a/net/mptcp/token.c b/net/mptcp/token.c
> index e0f2823f92efb..3429b43a9f7c3 100644
> --- a/net/mptcp/token.c
> +++ b/net/mptcp/token.c
> @@ -309,7 +309,7 @@ struct mptcp_sock *mptcp_token_get_sock(struct net *net, u32 token)
>  		    !net_eq(sock_net(sk), net))
>  			continue;
>  
> -		if (!refcount_inc_not_zero(&sk->sk_refcnt))
> +		if (!refcount_inc_not_zero_acquire(&sk->sk_refcnt))
>  			goto not_found;
>  
>  		if (READ_ONCE(msk->token) != token ||

[Severity: Medium]
This is a pre-existing issue, but can mptcp_token_get_sock() in
net/mptcp/token.c return an msk that is not on the token chain yet?

The re-check after the reference covers only the token and the netns. On the
passive open side, mptcp_sk_clone_init() in net/mptcp/protocol.c sets the
token well before the msk is hashed:

	struct sock *nsk = sk_clone_lock(sk, GFP_ATOMIC);
	...
	WRITE_ONCE(msk->token, subflow_req->token);
	...
	mptcp_copy_inaddrs(nsk, ssk);
	...
	if (!mptcp_token_accept(subflow_req, msk)) {

If a reader holds a stale pointer to memory that is recycled for a connection
with the same token, both checks pass between the token store and
mptcp_token_accept().

The acquire pairs with the smp_wmb() before refcount_set() in sk_clone(), so
it does not order these later stores.

Could subflow_token_join_request() then call mptcp_pm_get_local_id() on an msk
whose addresses have not been copied, or on one that mptcp_sk_clone_destroy()
is about to tear down?

This appears to be closed later in this series by "mptcp: drop sockets that
are not on the token chain after the reference", which adds
hlist_nulls_unhashed_lockless(&sk->sk_nulls_node) to this check.

[Severity: Medium]
This isn't a bug introduced by this patch, but should mptcp_token_get_sock()
in net/mptcp/token.c reject token 0?

__token_bucket_busy() never allows token 0 to be registered, but a freshly
allocated msk holds 0, and mptcp_token_destroy() stores 0 after unhashing:

	spin_unlock_bh(&bucket->lock);
	WRITE_ONCE(msk->token, 0);

A lookup for token 0 that is walking bucket 0 can match such a socket in both
token comparisons and return it.

Neither of these callers filters zero before the lookup:

subflow_token_join_request()
    mptcp_token_get_sock(sock_net(req_to_sk(req)), subflow_req->token)

mptcp_diag_dump_one()
    mptcp_token_get_sock(net, req->id.idiag_cookie[0])

Later in this series, "mptcp: reject token 0 in mptcp_token_get_sock()" adds
its guard to mptcp_token_exists() and leaves mptcp_token_get_sock() without a
zero check. Was the guard meant to go here instead?

The unhashed check from "mptcp: drop sockets that are not on the token chain
after the reference" covers most cases, including a fresh msk. A narrow window
remains because nothing orders the token = 0 store after the earlier
pprev = NULL store. A weakly ordered CPU could see token 0 while the socket
still looks hashed.

> @@ -370,7 +370,7 @@ struct mptcp_sock *mptcp_token_iter_next(const struct net *net, long *s_slot,
>  			if (num <= *s_num)
>  				continue;
>  
> -			if (!refcount_inc_not_zero(&sk->sk_refcnt))
> +			if (!refcount_inc_not_zero_acquire(&sk->sk_refcnt))
>  				continue;
>  
>  			if (!net_eq(sock_net(sk), net)) {

[Severity: High]
This is a pre-existing issue, but is the netns comparison enough to
re-validate the socket in mptcp_token_iter_next() in net/mptcp/token.c?

If the msk is freed and reallocated in the same netns, net_eq() is true
whatever the memory ordering. Nothing here checks that the token is non-zero,
that it maps to the current slot, or that the socket is still hashed.

Can this sequence happen?

CPU0
mptcp_token_iter_next()
    first net_eq() check passes on an msk

CPU1
    frees that msk

CPU2
inet_create()
    gets the same memory, same netns
    sock_init_data()
        refcount_set(&sk->sk_refcnt, 1);

CPU0
    refcount_inc_not_zero_acquire() succeeds
    net_eq() is true, the msk is returned

CPU2
    sk->sk_prot->init()
        __mptcp_init_sock()
            INIT_LIST_HEAD(&msk->conn_list);

If CPU0 is in mptcp_nl_remove_subflow_and_signal_addr() and gets there before
the INIT_LIST_HEAD(), it calls mptcp_pm_has_subflow_saddr():

	mptcp_for_each_subflow(msk, subflow) {
		skc = (struct sock_common *)mptcp_subflow_tcp_sock(subflow);

Would that walk a zeroed msk->conn_list and dereference a NULL-derived
pointer? The lock_sock() in the caller does not help, as inet_create() does
not hold the socket lock.

For comparison, inet_twsk_purge() also checks
hlist_nulls_unhashed_lockless(&sk->sk_nulls_node) after its acquire increment.

This appears to be closed later in this series. "mptcp: drop sockets that are
not on the token chain after the reference" adds the unhashed check, and
"mptcp: verify the token slot in mptcp_token_iter_next()" adds the non-zero
token and slot checks.

[Severity: Medium]
This isn't a bug introduced by this patch, but can mptcp_token_iter_next() in
net/mptcp/token.c silently skip sockets when the walk moves to another chain?

If the msk under the cursor is skipped with continue, then freed, reused and
hashed into a different bucket within the same RCU section, its next pointer
leads into the other bucket's chain. The walk ends on that chain's nulls
marker, and the code after the loop does not look at it:

		rcu_read_unlock();
	}

The remaining sockets of the original bucket are then never visited, so a PM
endpoint removal, flush or flag change would not be applied to them, or they
would be missing from a diag dump.

The slot check added later in this series by "mptcp: verify the token slot in
mptcp_token_iter_next()" stops wrong-bucket sockets from being returned. It
uses continue, though, so the walk stays on the wrong chain and the skipped
sockets are still missed.

Should this restart the bucket when get_nulls_value(pos) != slot, as
inet_twsk_purge() does?

		if (get_nulls_value(node) != slot)
			goto restart;

mptcp_token_get_sock() and mptcp_token_exists() have an equivalent check.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/tencent_B18CF480B2D00B79FB536280A75524DB2F07%40qq.com
