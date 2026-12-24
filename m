Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089156;
	b=LQN5N7QGIj9A9cA8SmN6T/UQRttDunOSfRBpt8wcfUI7CmavDfiv057FsDW9Yn8rovfj
	 at7o/JEA4DqVJ352O8LO1tROqT77fXEqaGXikMfIaSPqKcmXq8o+0EddSgYX/VAZ3OcAA
	 JuFBvCXI1xrpCjUNZCB/gue1j713UumnfbQOUPInS8UXP1Cb2dYhowRyyX7HRkh8+ZLIL
	 ddfnLPae1fxvi2ElS9jmiwwPr/gBjU1eHt5tMIYdqqMtrmXt3bgNKmPei6BE/YKPybfWx
	 Y1XrjHA/i84hkt9xt98M+gMdMPNvzco1vp9goFVDUrF3sNPzNAjEIyGocYNpo/in5rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089156;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=nURY31HJQInOk28qSEIzN4HN4G+vVPzd8oFIlOdPeWU=;
	b=VCw/NFuuiIEEbg5LnLXyOLLpG08hcRl5LKHsW06FQnACO9gHWUSAjgErZyemnX1rEb62
	 /w3TGjakScaANOX1Lz1aUISSeFC+f0i4JfwXihdbeFCPe9/o7yYQ6kLuTtnYdRsz8cU53
	 nuEjD4Aiz1ZIf0dx8yNsjbldR3M2xK41xaddhNj1laQnyaE5GbfQmZMqiiIkrt5UoKFzV
	 HFhgrJxIF/mHeA8AhLV2/F2R7SQJNi8HS9o41pO1qYH99mwOJ1sz0avPZIcZfJEzfh/9c
	 rLcCRu8v26XkM/hFOKApKEIONmWKMtgW3FBankDtw5X1ZIesyYlKkBlfvLlNpaqUEkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAdMEe5M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D650B606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 05:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAdMEe5M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D2371F000DE;
	Thu, 24 Dec 2026 05:12:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798089156;
	bh=nURY31HJQInOk28qSEIzN4HN4G+vVPzd8oFIlOdPeWU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EAdMEe5MqEOqzIEtP/ewbA1win73KpH4Jf+firt3/QCxOlgEXu/2KTDrS72dXclDS
	 TnEg+SbF1nDqqk8hzyWUJxchAuZ3PmgV3zesTY9GLVu9KsfFxaTr0eOQfWKPrSd0d6
	 FgOZGZNrqboNBLm+/WSo1TawET99CpIAE8/dIU7mzH1YEL6UafbvNXpR+mB+d18qnN
	 AWL+cJ3siYC15jkDMzB6meU8+yP5hkr8tBMuFOZli23maxQnO/H4n35sWezwuzuP4M
	 ZHkz3ZObVwMOtuEUQ5U6NcoHKAJT3IfyTK/4wq37ytqiBkuTUXqFJlAwHTqp5tC+CP
	 1ffv1SoMNIt9Q==
Subject: Re: [PATCH mptcp-net 12/13] mptcp: pm: tolerate extra_subflows reset
 on disconnect
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, quanyeyang@proton.me, cuitao@kylinos.cn,
 kuba@kernel.org
Date: Thu, 24 Dec 2026 05:12:35 +0000
Message-ID: <179808915596.3131.17033916506759279801@kernel.org>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-12-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-12-1869f51c504b@kernel.org>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says that if the socket is reconnected in
  the meantime, the message may be printed 'but the counter stays…
- [Medium] The clamp in __mptcp_pm_close_subflow()
  (net/mptcp/protocol.h:1295-1303) is only atomic against other pm->lock…

--

mptcp: pm: tolerate extra_subflows reset on disconnect

This commit replaces the WARN_ON_ONCE() guards on the extra_subflows
decrement sites with a clamp and a rate-limited pr_warn(). In
__mptcp_pm_close_subflow(), the message is skipped when the msk is already in
TCP_CLOSE, as the counters may have been reset by a disconnect.

Link: https://github.com/multipath-tcp/mptcp_net-next/issues/629

[ ... ]

> diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
> index 0c41ebb0e402a..0efc19b52da4b 100644
> --- a/net/mptcp/protocol.h
> +++ b/net/mptcp/protocol.h
> @@ -1292,8 +1292,14 @@ u8 mptcp_pm_get_limit_extra_subflows(const struct mptcp_sock *msk);
>  /* called under PM lock */
>  static inline void __mptcp_pm_close_subflow(struct mptcp_sock *msk)
>  {
> -	if (!WARN_ON_ONCE(msk->pm.extra_subflows == 0) &&
> -	    --msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk))
> +	if (unlikely(msk->pm.extra_subflows == 0)) {
> +		/* the counters might have been reset by a disconnect */
> +		if (inet_sk_state_load((struct sock *)msk) != TCP_CLOSE)
> +			pr_warn_ratelimited("extra_subflows underflow, msk=%p\n",
> +					    msk);
> +		return;
> +	}

[Severity: Medium]
Can the zero check in __mptcp_pm_close_subflow() and the decrement below it
interleave with the reset they are meant to tolerate?

They run under pm->lock, but mptcp_disconnect() calls mptcp_pm_data_reset()
with only the msk socket lock held:

net/mptcp/pm.c:mptcp_pm_data_reset() {
	...
	memset(&pm->reset, 0, sizeof(pm->reset));
	...
	mptcp_pm_ops_init(msk, pm_name);
	...
}

A refused MP_JOIN in mptcp_finish_join() calls mptcp_pm_close_subflow() after
mptcp_data_unlock(), without owning the msk socket. Nothing seems to prevent
it from overlapping with this memset().

If the counter is loaded before the memset() and stored after it, the reset is
lost. For example, with one existing extra subflow and one new join:

CPU0 (MP_JOIN refused)            CPU1 (mptcp_disconnect)
load extra_subflows (2)
                                  memset(), extra_subflows = 0
store extra_subflows (1)

No subflow owns the remaining count.

These are plain accesses, so if the compiler re-reads the counter for the
decrement after the zero check, could it also wrap from 0 to 255?

The early return also skips setting accept_subflow back to true. With the
in-kernel PM and a limit of 1, can this happen?

CPU0 (MP_JOIN)                    CPU1 (mptcp_disconnect)
mptcp_pm_allow_new_subflow()
  ++extra_subflows == limit
                                  mptcp_pm_data_reset()
                                    extra_subflows = 0
                                    mptcp_pm_kernel_init()
                                      accept_subflow = true
  accept_subflow = false
mptcp_pm_close_subflow()
  extra_subflows == 0, return

accept_subflow would then stay false with extra_subflows at 0, and a socket
reused after the disconnect would refuse incoming MP_JOINs until a counted
subflow is closed.

Would taking pm->lock around the reset of these fields close this race?

> +	if (--msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk))

[Severity: Medium]
The commit message says that if the socket is reconnected in the meantime, the
message can still be printed, "but the counter stays correct". Is this always
the case?

The clamp only helps when the counter is already 0. With the userspace PM, the
count is taken before the msk socket lock:

net/mptcp/pm_userspace.c:mptcp_pm_nl_subflow_create_doit() {
	...
	spin_lock_bh(&msk->pm.lock);
	msk->pm.extra_subflows++;
	spin_unlock_bh(&msk->pm.lock);

	lock_sock(sk);
	err = __mptcp_subflow_connect(sk, &local, &addr_r);
	...
}

What happens if the msk is disconnected and reconnected before lock_sock()
succeeds?

Netlink task                      application / new connection
extra_subflows++
                                  mptcp_disconnect()
                                    mptcp_pm_data_reset()
                                      extra_subflows = 0
                                  reconnect, fully established
                                  MP_JOIN accepted, extra_subflows = 1
lock_sock(sk)
__mptcp_subflow_connect()

__mptcp_subflow_connect() only checks mptcp_is_fully_established(sk), which is
true for the new connection, so the stale request is accepted.

If it then fails, for example in kernel_bind(), the error path calls
mptcp_pm_close_subflow(). That sees 1, skips the clamp, and drops the count
owned by the other subflow, which is still alive.

If it succeeds, the new subflow is alive but not counted. When it is closed,
mptcp_pm_subflow_check_next() in net/mptcp/pm.c either prints the underflow
message or removes another subflow's count.

In both cases, extra_subflows ends up lower than the number of live extra
subflows.

Could the Netlink subflow be accounted after lock_sock() instead, so that the
increment is serialised with the reset and stays paired with the decrement?

>  		WRITE_ONCE(msk->pm.accept_subflow, true);
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b%40kernel.org
