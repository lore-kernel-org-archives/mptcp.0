Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798158459;
	b=P95EySW7tuQy9pY59JWhXT/vrVUQvpDFC8efuQL047nvm7XKt1LQO7DBGFC7EZlpQldY
	 f63NeR5hp3jIRfZtAisDHn5tR34g9HPRvr6TuYryLrLn8iPCWSSSeXkiw8VZK0EKdXFFi
	 qCm8IRK0gbKrTCe6DTftmgFmXnbFGaG3khIwQUxPCR6j9FPExTKhtGv8cuUCuEZqVYUdV
	 WcRNdDlUgV95U6eT/81FjcGG33gb37P5CqGJLnpCR7qjNE0LTGFSUpAGXI9ATDht9z4CA
	 bCTJqpNwijYdtP2Y2ZPgd0Gx9QgNP/B0mG7KGobi6mYVgv90L5Yos6znQK0Z+zkifrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798158459;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=p8CTMgRLvSaO90Rzr6RsMBI94uqnjybRlD2KQxdFAG0=;
	b=QEud/fMGB53VeS1H6PyleJiHwcXKwrnSm6HMvCgyBYyLfJ7SZ8lMmVW1I4kVsz+G+28Y
	 kVS8SDwfYv/SVQOMNr6mYRBEr5B4tqGtOnOP4k0r+iYGts09j8LFj/ZuEqgfJtp9NELqo
	 buZj2bDsL1V1nuphMY13hB47pWkY9r2qi/7JXG5/lepqJqHtjn9pWxZmvXTIk3stii3N9
	 uBi6DWyEixqjNRiJv6tv9vsPQq367RbWNzRrHBch6rTxK71PF5f6IgOWJyflKSLNkchjm
	 3rgBS1w0WoLunbVVsGGiXgYSwA7xHwfiD4Rd3FjeDprTB4uAPUnFbZPwjfKWaFIsS3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CyOtykbv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C251606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 00:27:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CyOtykbv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6FE01F000DC;
	Fri, 25 Dec 2026 00:27:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798158459;
	bh=p8CTMgRLvSaO90Rzr6RsMBI94uqnjybRlD2KQxdFAG0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CyOtykbv7pRRhg1rntHGy7KWfdHu3PwTBIhbwduktpio8P2dKPRYH39Mg3p9TgdaM
	 cH/YZa/kM6npN6ZtcPP7BMg6O0c4B9csDPYLoqGhv487oPWAxunc9vo9ml+owQCH3O
	 4BktJjlhjTh/CQfV4ungm/5SniYGcctBcMu0Hmp9W0Hb6+js5bvTfZFn55C/F0tHnm
	 UyHcBnMyq6BrvDmvBt1UHcgODGjkAoBgx5GvkzU8dcSHddZHws6tp9tVh5J6c4Osw7
	 +7NTzy6ASqnwfy0A3eZEXOI7xPopeV6AAx+HfY9+jU0KRlKTkebwCMRndNWIhWQcNS
	 FxzB8eAGaqJ7w==
Subject:
 Re: [PATCH mptcp-next v7 2/9] mptcp: pm: stop ADD_ADDR rtx after a fallback
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Fri, 25 Dec 2026 00:27:38 +0000
Message-ID: <179815845831.3131.14918698529541925298@kernel.org>
In-Reply-To: <20261223-mptcp-reset-mpj-early-v7-2-b2675bf64324@kernel.org>
References: <20261223-mptcp-reset-mpj-early-v7-2-b2675bf64324@kernel.org>
X-sashiko-severity: Critical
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

Critical: 1 · High: 0 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] Use-after-free of a pending ADD_ADDR timer, caused by a race
  on entry->timer_done.

--

mptcp: pm: stop ADD_ADDR rtx after a fallback

After a fallback to TCP, a pending ADD_ADDR can no longer be sent or echoed,
but its retransmission timer kept being rearmed until the end of the
connection. This commit makes mptcp_pm_add_addr_timer() stop the timer when a
fallback has been done, as is already the case when the msk is closed.

> diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
> index ba4de4a7fd2b7..7d6e02187f988 100644
> --- a/net/mptcp/pm.c
> +++ b/net/mptcp/pm.c
> @@ -385,7 +385,9 @@ static void mptcp_pm_add_addr_timer(struct timer_list *timer)
>  	pr_debug("msk=%p\n", msk);
>  
>  	bh_lock_sock(sk);
> -	if (unlikely(inet_sk_state_load(sk) == TCP_CLOSE))
> +	/* closed, or after a fallback: the ADD_ADDR can no longer be sent */
> +	if (unlikely(inet_sk_state_load(sk) == TCP_CLOSE ||
> +		     __mptcp_check_fallback(msk)))
>  		goto out;

[Severity: Critical]
Can this new early exit in mptcp_pm_add_addr_timer() lead to a use-after-free
of the ADD_ADDR entry, by racing with a re-announce on entry->timer_done?

The fallback check jumps to out with timeout == 0 before
sock_owned_by_user() is looked at, and without taking pm.lock. The callback
can then set timer_done on a live msk that is owned by another task:

net/mptcp/pm.c:mptcp_pm_add_addr_timer() {
    ...
out:
	if (timeout)
		sk_reset_timer(sk, timer, jiffies + timeout);
	else
		/* if sock_put calls sk_free: avoid waiting for this timer */
		entry->timer_done = true;
    ...
}

With the userspace PM, mptcp_pm_nl_announce_doit() can re-announce the same
address on a msk that has fallen back, as nothing there checks for a
fallback. It reuses the existing entry and its timer:

net/mptcp/pm.c:mptcp_pm_announced_alloc() {
    ...
reset_timer:
	add_entry->retrans_times = 0;
	add_entry->timer_done = false;
	timeout = mptcp_adjust_add_addr_timeout(msk);
	if (timeout)
		sk_reset_timer(sk, &add_entry->timer, jiffies + timeout);
    ...
}

Is something preventing this sequence, once the fallback has been done?

CPU0
mptcp_pm_add_addr_timer()
   timer expired and detached, bh_lock_sock() not taken yet

CPU1
mptcp_pm_nl_announce_doit()
   lock_sock(sk)
   spin_lock_bh(&msk->pm.lock)
   mptcp_pm_announced_alloc()
      add_entry->timer_done = false
      sk_reset_timer()                  <- the timer is pending again

CPU0
   bh_lock_sock(sk)                     <- the msk is owned, slock is free
   __mptcp_check_fallback(msk) is true
   goto out
   entry->timer_done = true             <- overwrites the false from CPU1

The timer is then pending with timer_done == true. If the msk is destroyed or
disconnected before the timer fires again, e.g. close() with unread data, the
teardown skips the sync stop:

net/mptcp/pm.c:mptcp_pm_free_announced_list() {
    ...
		if (!entry->timer_done)
			sk_stop_timer_sync(sk, &entry->timer);
		kfree_rcu(entry, rcu);
    ...
}

Would the entry be freed here with its timer_list still queued in the timer
wheel?

Before this patch, a callback running on a msk that had fallen back, but was
not closed, took the sock_owned_by_user() branch. It rearmed the timer with
HZ / 20 and did not set timer_done.

Could the fallback check be moved after the sock_owned_by_user() check, to
keep this exclusion for live connections?

Always stopping the timer before freeing the entry would also avoid this. The
patch notes mention "mptcp: pm: ADD_ADDR rtx: always stop the timer before
freeing", but that change does not appear to be in this tree or in this
series. Should this patch depend on it?

>  
>  	if (sock_owned_by_user(sk)) {

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324%40kernel.org
