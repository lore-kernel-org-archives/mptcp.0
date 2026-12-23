Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013641;
	b=u5D3nC9l5IIPqoErrtpJV0bfqPTbKqUhG7UFvsEfQTHBCLsZiitXAtJtmoL1XUilIneH
	 Vmnh5V5CHayP7w0cD+0c4tPW6s5bBC6M/MNouwEeMnRzU9YfWWXPfeGLQi731uTb/n9IH
	 G4RHJ/+aI1Lhw39RI84QStriezpw+1LXPc+LHUk+HhZbLE314q7/CLH7yRLMParEbejSD
	 j7IWLjPC0jTGUWYtmJmu+Mh5v31KL+a44HgCGTEfm1WR/wPT2fBM2pBNK+DcvCJ4+ciG+
	 NKnosu3Xtf39ItMUgKz+ZjaaDENYCSZ3YY32tNrXO6zX77GJzJ+Zf61FUkRD4EUVZJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013641;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oOk5ljrzet8i3hwgPiNBDK+0EsczfPEDE8TYJ9aD5Lc=;
	b=089B1hsxJI5qzH+z/nFzHAMTf63Kf4doehnppGeT2txjdIs3Hp4DchF06uVpreBU9MPB
	 ZHERY/63ojA50ep486TVCjj8vlgW7Im7mwlMGHFZp7ONM2uR4nBghejz1/RwVtYOXkyHp
	 q/NhEkW3PMmprwmoRZfWw7TF/Zwragc1A7s8M5tuQFCy4COnpCP4n+oFLcCilEiDECOMc
	 CdhnN6Neolgs5yj0VtokTk/P1ghQlcqs96P+1LmF+HeCCeYXtMNRZg2bkKzs4W52pD8QB
	 9s1xfpvoYNNJrZOAPbX91ePf1owwFulrp7IhY0cc/Asb0NEeMqT3XwpzdH/iF7homVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etqWmGKl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CDE606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 08:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etqWmGKl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66E491F000DC;
	Wed, 23 Dec 2026 08:14:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013640;
	bh=oOk5ljrzet8i3hwgPiNBDK+0EsczfPEDE8TYJ9aD5Lc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=etqWmGKlByepdVY+qIZhnU4/Boghm9jakmTdXMUucVpIhf0VoGrFMFskA06wwYM4R
	 +0Qo8kUuJC0aw8A7aUV4JQ+4UYzZ08Bomk5atjca7bLdpgtE6D2QxQWcRUCsWymqOH
	 ATQuIMyH47r7O7XtrTKtE0C97qqYqefr28zzKfhzJzQJwpV4SXa/3CrNHVEZnaY2X8
	 Di/YgKriR4VgazVMMav4o59B2d+2zU23VMXRXBHw7bKZDXgvf2C++7OZH8mFVIwfgk
	 1BilyvpEAVKn5Eg764VivKHENaKuudm24b6taF0sfCCajSqis8iG9GJma8At+2zQXy
	 oUsias0RM+gnA==
Subject: Re: [PATCH mptcp-next v6 6/8] mptcp: pm: kernel: skip not fully
 established msk
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Wed, 23 Dec 2026 08:13:59 +0000
Message-ID: <179801363981.3131.4547673210648724300@kernel.org>
In-Reply-To: <20261221-mptcp-reset-mpj-early-v6-6-da404548d8e1@kernel.org>
References: <20261221-mptcp-reset-mpj-early-v6-6-da404548d8e1@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch adds a lockless `READ_ONCE(msk->fully_established)`
  check in mptcp_nl_remove_subflow_and_signal_addr()…
- [Low] mptcp: skipping fallback msk leaves ADD_ADDR timers re-arming on
  del/flush

--

mptcp: pm: kernel: skip not fully established msk

When removing endpoints, flushing them, or changing their flags, the
in-kernel PM now skips MPTCP connections that are not fully established.
It does this with a lockless READ_ONCE(msk->fully_established) check,
which is how the add-endpoint path already works. The commit message
says the lack of a memory barrier is fine in practice, because the
worker only reads the endpoints later on.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 1a323659bb8a7..2d430f89a2f71 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c
> @@ -1112,7 +1112,8 @@ static int mptcp_nl_remove_subflow_and_signal_addr(struct net *net,
>  		struct sock *sk = (struct sock *)msk;
>  		bool remove_subflow;
>  
> -		if (mptcp_pm_is_userspace(msk))
> +		if (!READ_ONCE(msk->fully_established) ||
> +		    mptcp_pm_is_userspace(msk))
>  			goto next;

[Severity: Low]
Does skipping fallen-back msks here leave their ADD_ADDR timers firing
forever, rather than only until the connection is closed?

Say a single-subflow connection announced a signal endpoint, and then
fell back to TCP before receiving the ADD_ADDR_ECHO. The
mptcp_pm_add_addr entry is still on msk->pm.anno_list, with its timer
armed and holding a sock_hold() reference. __mptcp_try_fallback()
clears msk->fully_established but leaves anno_list alone.

Before this patch, deleting or flushing the endpoint reached
mptcp_pm_announced_remove() for that msk, via
mptcp_pm_remove_announced(), mptcp_nl_remove_id_zero_address() or
mptcp_pm_flush_addrs_and_subflows(). That stopped the timer and freed
the entry. With the new fully_established filter in these three loops,
such a msk is now skipped.

After the fallback, nothing else seems to clean it up:

  - mptcp_established_options() returns early on
    __mptcp_check_fallback(), before
    mptcp_established_options_add_addr() can clear
    MPTCP_ADD_ADDR_SIGNAL,
  - mptcp_incoming_options() also returns early, so
    mptcp_pm_add_addr_echoed() is never called.

Then, once MPTCP_ADD_ADDR_SIGNAL is set, mptcp_pm_add_addr_timer()
sees mptcp_pm_should_add_signal_addr() as true on every run, jumps to
out without incrementing entry->retrans_times, and re-arms itself with
sk_reset_timer() using the RTO based timeout. ADD_ADDR_RETRANS_MAX is
then never reached.

The commit message says:

    ... but the ADD_ADDR cannot be sent anymore, and its timer stops
    when the connection is closed.

Nothing leaks, since mptcp_pm_free_announced_list() handles it at
close time. But until then, a long-lived fallen-back connection keeps
taking bh_lock_sock(), walking conn_list in
mptcp_adjust_add_addr_timeout() and re-arming this timer every RTO,
while also pinning the anno_list entry and its socket reference. And
removing the endpoint is no longer a way to stop it.

To be fair, the timer already behaves like this today when the
endpoint is not removed, so this patch only drops the one path that
used to cancel it. Would it make sense to check
__mptcp_check_fallback() in mptcp_pm_add_addr_timer(), or to stop the
anno_list timers when falling back, maybe as a follow-up? Or is there
something stopping this timer after a fallback that I missed?

[Severity: Medium]
Could a connection that becomes fully established while an endpoint is
being removed skip the cleanup completely?

Before this change, every in-kernel PM msk was visited under
lock_sock(). That lock also serialised the removal against
mptcp_worker()->mptcp_pm_worker(), which runs with the msk socket lock
held. The worker reads pernet->endp_list from mptcp_mpc_endpoint_setup()
and mptcp_pm_create_subflow_or_signal_addr().

The delete side now looks like this:

mptcp_pm_nl_del_addr_doit()
    list_del_rcu(&entry->list);
    spin_unlock_bh(&pernet->lock);         /* release only */
    mptcp_nl_remove_subflow_and_signal_addr()
        mptcp_token_iter_next()
            refcount_inc_not_zero()        /* relaxed cmpxchg */
        READ_ONCE(msk->fully_established)

On the other side, __mptcp_subflow_fully_established() does:

    WRITE_ONCE(msk->fully_established, true);

The PM work is then picked up, and the worker reads the endpoint list.

Nothing acts as a full barrier between the list_del_rcu() store and the
fully_established load. This is the store-buffering pattern, and LKMM
allows both sides to see the old values.

On arm64 or POWER, can the delete side see fully_established == false
and skip the msk, while the worker still finds the removed endpoint? In
that case the worker could:

  - set msk->mpc_endpoint_id to the removed ID and clear its id_avail
    bit,
  - announce an ADD_ADDR for a removed signal endpoint (anno entry,
    add_addr_signaled++), or
  - create a subflow from a removed subflow endpoint
    (local_addr_used++).

The only cleanup pass skipped this msk, so nothing undoes that state
until the connection is closed. If the ID is later reused by a new
endpoint, the connection could treat it as already used, or as ID 0.

The commit message says:

    That's OK in practice: a connection becoming fully
    established at the same time only looks at the endpoints later on,
    from the worker, so once they have been modified.

Is that a timing argument rather than an ordering guarantee?

The add path uses the same lockless pattern. There, a missed msk only
means one subflow is not created. Here it leaves stale state for an
endpoint that no longer exists.

The locked re-check added later in this series by "mptcp: pm: kernel: no
RM_ADDR after a disconnect" only covers msks that already passed this
lockless filter. Doesn't that mean this window is still open at the end
of the series?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221-mptcp-reset-mpj-early-v6-0-da404548d8e1%40kernel.org
