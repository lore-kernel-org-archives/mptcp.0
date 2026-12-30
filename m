Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798675158;
	b=AmFL4y3YeaDvlRKsrL5yp7HFItQMc19k/j3mzwYZHZomtmaoLLeRjTqRQd8DqjhqrG3p
	 Q8Lg5dHcejx+RuYvTzOwWKIOHQdQBYwhjbT5VHMIvDwV6HwsI/DqLyykOWp2vXSSrJ4xn
	 l5UUXPy/RBfh51Xse7xxNbwXaoRbT9BXud6u/9T44srxnHWcxSCM6ehdbfCzj0+nea3UB
	 EiBkW7CdsaycjG/5F9B8wy+6LFzaTIrHPgf1II6Lg2rFiVPc2bpHzMx2RXC6MYFUYywpO
	 eeMQrau8w5tt409Zt8GDCQptuAf6In/1sk2+09LSfzcAcZAAAyJs4LYa7I5QXqxs2bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798675158;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UTnSeGOfqO8bbeBeHL1WKzeWDYpgg2V4/jl/2Ua3gUI=;
	b=NirjtG5H2SlSg+f/Tmg9yvA0i2o/N2EJ/SlteQ314tnlUY4AIXXcvxJkSQpk7oEe0ZP+
	 rXRVxmxKCudh1XqNMKKqu8kDF9hVOTpTFtuh+sHsRA83j7eom2tmn7BkIiNPDR+wpWJZK
	 Z2exFeWPOSuRMtWs3Ld84qqnURKOjTyrilnLz0Ar4lI92YGp3eAMqhihrNJgfkwrSrGVh
	 2DKHduETrNSb9P/LMiT7Euoz9F6Iv2ptU5m0ViMFS9F7SRY+yMJtOgMoscB7P2R3zMjE3
	 n3Kbe5Cz1qHsfVoeaVpwXd0M/SmCbOoJQ++lfwMKd6bc35L/+3txx0nGzz9x8XTyB7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rfrfe96V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF86F606A69A;
	Wed, 30 Dec 2026 23:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rfrfe96V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D00501F000DA;
	Wed, 30 Dec 2026 23:59:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798675158;
	bh=UTnSeGOfqO8bbeBeHL1WKzeWDYpgg2V4/jl/2Ua3gUI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Rfrfe96Vs7gZ4vqxU5cRh/y0FQDEIsg2a9Z49qoDnp8HoMgsDt/nbEGzCZQz1aEGm
	 z1z4/Qzq4re7nLSlQHNdCYS7gGj1HFYYnEiZA+qe6tbDougMT+9pXd0mEcu1o+lK1l
	 Mzu760q9PaVfuBc/VmoN5EfpsfUJJqnFiDtziZK4KJcyvloe7OT09xEnTVKeW/1Qif
	 W+xqjEN1Edfkzy6OJ6mr97+npL6SWF2yCCsiWKz3ZOJCzVCkca1xsVHOXR8tdDB7H6
	 QgOFiMmt83QJJZr67kbGmqKbu+6iv5q6q3g4Q3Y/WKwemHUnykpOsUXJD++vp0p9tS
	 pDnT9HpbmsmlQ==
Subject:
 Re: [PATCH net 11/11] mptcp: pm: tolerate extra_subflows reset on disconnect
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, cuitao@kylinos.cn, netdev@vger.kernel.org,
 mptcp@lists.linux.dev, stable@vger.kernel.org
Date: Wed, 30 Dec 2026 23:59:17 +0000
Message-ID: <179867515738.2435140.12738424440338208094@kernel.org>
In-Reply-To: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-11-ab56669a26ee@kernel.org>
References: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-11-ab56669a26ee@kernel.org>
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

Unanswered issues:
- [Low] The new TCP_CLOSE test in __mptcp_pm_close_subflow()
  (net/mptcp/protocol.h:1303) does not cover an MP_JOIN that is…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_nl_subflow_create_doit() (net/mptcp/pm_userspace.c:432) still…
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_data_reset() (net/mptcp/pm.c:1200) clears extra_subflows with…
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_nl_subflow_create_doit() resolves the token, checks that the…
- [Medium] This problem wasn't introduced by this patch, but when
  __mptcp_subflow_connect() fails, mptcp_pm_nl_subflow_create_doit()…

--

mptcp: pm: tolerate extra_subflows reset on disconnect

This commit replaces the WARN_ON_ONCE() guards on the extra_subflows
decrement with a clamp and a rate-limited message, which is skipped when the
msk is in TCP_CLOSE. It also takes the msk socket lock before accounting a
subflow created via Netlink, and reuses mptcp_pm_close_subflow() for the
userspace PM.

Link: https://github.com/multipath-tcp/mptcp_net-next/issues/629

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index fab16d953dbfe..55e431b051a17 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -426,11 +426,12 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
>  	local.flags = entry.flags;
>  	local.ifindex = entry.ifindex;
>  
> +	lock_sock(sk);
> +

[Severity: Medium]
This is a pre-existing issue, but can this command act on a different
connection from the one identified by the requested token?

mptcp_pm_nl_subflow_create_doit() does these steps before lock_sock(), and
none of them is revalidated once the lock is held:

    mptcp_userspace_pm_get_sock()
        mptcp_token_get_sock()
        mptcp_pm_is_userspace()
    mptcp_userspace_pm_append_new_local_addr()

If another thread disconnects and reconnects the msk in between, the only
later check is this one in __mptcp_subflow_connect():

    if (!mptcp_is_fully_established(sk))
        goto err_out;

It passes once the new connection is fully established, so the subflow would
be created there with addresses chosen for the previous connection.

mptcp_pm_data_reset() may also have selected the kernel PM for the new
connection. In that case, would the unconditional increment below bypass the
kernel PM's extra subflow limit?

The patch notes mention a follow-up for net-next, "mptcp: pm: userspace: no
cmd after a disconnect". Is it expected to cover the case where the PM type
changed too?

>  	spin_lock_bh(&msk->pm.lock);
>  	msk->pm.extra_subflows++;

[Severity: Medium]
This isn't a bug introduced by this patch, but can this increment in
mptcp_pm_nl_subflow_create_doit() wrap the u8 extra_subflows counter?

The MP_JOIN path in mptcp_pm_allow_new_subflow() has a limit for the same
counter, but there is no equivalent check here:

    ret = pm->extra_subflows < MPTCP_PM_MAX_EXTRA_SUBFLOWS;
    if (ret)
        pm->extra_subflows++;

With 255 accounted extra subflows on one userspace PM msk, the u8 total
computed in mptcp_diag_fill_info() truncates to 0:

    info->mptcpi_subflows_total = info->mptcpi_extra_subflows +
        __mptcp_has_initial_subflow(msk);

The next MPTCP_PM_CMD_SUBFLOW_CREATE then wraps extra_subflows itself to 0.
If that creation fails, the zero check in __mptcp_pm_close_subflow() returns
early and the previous count is not restored.

After the wrap, mptcp_pm_allow_new_subflow() accepts more MP_JOINs from the
peer despite the subflows already present. Closing the older subflows while
the msk is not in TCP_CLOSE would also print the new "extra_subflows
underflow" message, although the cause is an overflow here.

The patch notes mention that "mptcp: pm: userspace: cap extra_subflows on
Netlink subflow creation" will be sent to -net later. Would it make sense to
have it in the same series as this patch?

>  	spin_unlock_bh(&msk->pm.lock);
>  
> -	lock_sock(sk);
>  	err = __mptcp_subflow_connect(sk, &local, &addr_r);
>  	release_sock(sk);

[Severity: Medium]
This is a pre-existing issue, but does the error path right after this
release_sock() remove a local address entry that the request did not create?

When __mptcp_subflow_connect() fails, mptcp_pm_nl_subflow_create_doit()
always does:

    mptcp_userspace_pm_delete_local_addr(msk, &entry);

mptcp_userspace_pm_append_new_local_addr() returns a non-negative ID both for
a newly allocated entry and for an existing one:

    } else if (addr_match && id_match) {
        ret = entry->addr.id;
    }

The caller cannot tell the two cases apart. If a second creation from a known
local address fails, for example towards an unreachable remote, the entry
added by an earlier announce or subflow is freed and local_addr_used is
decremented.

The cleanup also runs after release_sock(). If the msk is disconnected and
reused in between, could it remove a matching entry added for the next
connection?

The patch notes mention a follow-up for net-next, "mptcp: pm: userspace: keep
known addr on connect error". Will it also cover the cleanup being done
outside the socket lock?

> diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
> index d2af8dd0b723d..40158d14f8c94 100644
> --- a/net/mptcp/protocol.h
> +++ b/net/mptcp/protocol.h
> @@ -1298,8 +1298,14 @@ u8 mptcp_pm_get_limit_extra_subflows(const struct mptcp_sock *msk);
>  /* called under PM lock */
>  static inline void __mptcp_pm_close_subflow(struct mptcp_sock *msk)
>  {
> -	if (!WARN_ON_ONCE(msk->pm.extra_subflows == 0) &&
> -	    --msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk) &&
> +	if (unlikely(msk->pm.extra_subflows == 0)) {
> +		/* the counters might have been reset by a disconnect */
> +		if (inet_sk_state_load((struct sock *)msk) != TCP_CLOSE)
> +			pr_warn_ratelimited("extra_subflows underflow, msk=%p\n",
> +					    msk);

[Severity: Low]
Is the TCP_CLOSE test in __mptcp_pm_close_subflow() enough if the msk has
already started a new connect() when the MP_JOIN is refused?

In mptcp_finish_join(), the increment and the matching decrement are in
separate pm->lock sections, with no socket lock held across them:

CPU0 (softirq)                      CPU1
mptcp_finish_join()
  mptcp_pm_allow_new_subflow()
    extra_subflows++
                                    mptcp_disconnect()
                                      mptcp_set_state(sk, TCP_CLOSE)
                                      mptcp_pm_data_reset()
                                    mptcp_connect()
                                      mptcp_set_state(sk, TCP_SYN_SENT)
  join refused, the state is not
  TCP_ESTABLISHED
  mptcp_pm_close_subflow()
    extra_subflows == 0
    state != TCP_CLOSE
    pr_warn_ratelimited()

If the new connection has already accounted a subflow, its count is
decremented instead, and a later legitimate close can print the message.

The commit message says the message is kept "to leave a trace of any imbalance
we would still not know about". The patch notes mention that the counter can
be wrong by one after a disconnect and a reconnection, but not that this
known case can also print the message.

Could the commit message or the comment above mention it?

> +		return;
> +	}
> +	if (--msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk) &&

[Severity: Medium]
This isn't a bug introduced by this patch, but can the zero check and this
decrement in __mptcp_pm_close_subflow() race with the reset done by
mptcp_disconnect()?

mptcp_pm_data_reset() clears the counter without taking pm->lock:

    memset(&pm->reset, 0, sizeof(pm->reset));

An MP_JOIN handled in softirq by mptcp_finish_join() only holds pm->lock when
updating extra_subflows, while mptcp_disconnect() only holds the msk socket
lock when resetting it.

If the old value N is loaded before the memset() and written back after it, a
stale N-1 survives the reset. The increment in mptcp_pm_allow_new_subflow()
can leave N+1 in the same way.

If the compiler reloads the field after the zero check, could the decrement
also turn 0 into 255?

If the socket is then reused, a counter at or above the limit makes the PM
refuse all extra subflows for the new connection, and no message is printed.

The patch notes say that "mptcp: pm: take pm->lock in mptcp_pm_data_reset()"
will be sent to net-next later, and that the counter can still be wrong by
one. Since the error can be larger than one here, would it be worth having
that change together with this fix?

>  	    mptcp_pm_is_kernel(msk))
>  		WRITE_ONCE(msk->pm.accept_subflow, true);
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee%40kernel.org
